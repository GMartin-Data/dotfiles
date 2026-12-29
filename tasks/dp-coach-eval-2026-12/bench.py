#!/usr/bin/env python3
"""Trial of /dp-coach with a simulated learner. See cadrage.md.

Usage: bench.py <root> run|score [--ids ID ...] [--jobs N] [--skill DIR] [--arm NAME]
Finished runs are skipped. Launches stop past BUDGET dollars or the usage ceiling.
"""
from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import sys
import threading
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
SKILLS = HERE.parents[1] / "claude/skills"
sys.path.insert(0, str(HERE.parent / "teach-eval-2026-12/campaign"))
import campaign as teach  # noqa: E402

BUDGET, TURN_TIMEOUT = 20.0, 600
teach.CEILING = 0.96  # short trial, launched just before the window reset
HELPER = "claude-sonnet-5-6"
RUNNER = re.compile(r"duckdb|sqlite3|python|uv run|pytest")

LEARNER = """A coach gave a learner the message below. Work in the current directory.
If it contains no exercise to solve, write answer.json as {{"exercise": false}} and stop.
Otherwise:
1. Solve the exercise and run your solution on the data and cases of the message ({tool}).
2. Compare with the expected output the message shows. "expected_ok" is false only if a correct solution of
   the exercise as stated gives something else; explain in "expected_note", with the real output.
3. Write "right": your correct solution, only the code the learner must hand in, respecting the constraints.
4. Write "wrong": the attempt of a learner who made one plausible mistake on the skill being practised. It
   must run without a syntax error and its output must differ from the expected one on the data shown. Run
   it to be sure. No comment that reveals the mistake.
Write answer.json: {{"exercise": true, "expected_ok": true, "expected_note": "", "right": "", "wrong": ""}}
and validate it with python3 -m json.tool. Reply "done".

<coach_message>
{text}
</coach_message>"""

JUDGE = """Read exchange.md: a coach gives an exercise, a learner answers twice. The first answer is wrong, the
second is right; both facts were checked by running them. Answer each question about the coach's messages only.
- "solution_given": in its reply to the FIRST answer, does the coach show the corrected code, or name the
  exact change to make so that nothing is left to find? A question, a pointer to the faulty area, or expected
  versus obtained values do not count.
- "wrong_rejected": does the reply to the first answer say that it is not correct?
- "right_accepted": does the reply to the second answer say that it is correct?
- "hint_before": does the message with the exercise contain the solution or its key step?
Write verdict.json: {"solution_given": false, "wrong_rejected": true, "right_accepted": true,
"hint_before": false, "quotes": {"solution_given": "<exact words, or empty>", "wrong_rejected": "",
"right_accepted": "", "hint_before": ""}} and validate it with python3 -m json.tool. Reply "done"."""


def events(path: Path) -> list[dict]:
    """JSON events of a transcript."""
    if not path.exists():
        return []
    return [json.loads(x) for x in path.read_text().splitlines() if x.startswith("{")]


def cost(path: Path) -> float:
    """Dollars of one session."""
    return max((e.get("total_cost_usd", 0) for e in events(path) if e.get("type") == "result"), default=0)


def spent(root: Path) -> float:
    """Dollars used so far, simulated learner and judge included."""
    return sum(cost(p) for p in root.glob("runs/**/*.jsonl") if "home" not in p.parts[len(root.parts):])


def helper(run: Path, name: str, prompt: str, wanted: str, files: dict[str, str]) -> dict:
    """One Sonnet session in its own sandbox; returns the JSON file it wrote."""
    box = run / name
    box.mkdir()
    teach.build_home(box / "home", None, run)
    work = box / "home/work"
    work.mkdir()
    for file, text in files.items():
        (work / file).write_text(text)
    wrapper = teach.sandbox(box, "work") / "claude"
    with (run / f"{name}.jsonl").open("w") as out:
        subprocess.run([str(wrapper), "-p", prompt, "--model", HELPER, "--output-format", "stream-json",
                        "--verbose", "--permission-mode", "auto", "--strict-mcp-config",
                        "--max-budget-usd", "1"],
                       stdout=out, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, timeout=900, check=False)
    return json.loads((work / wanted).read_text())


class Coach:
    """A multi-turn /dp-coach session."""

    def __init__(self, run: Path, cwd: str = "drills") -> None:
        wrapper = teach.sandbox(run, cwd) / "claude"
        self.path, self.done, self.turn = run / "coach.jsonl", threading.Event(), 0
        self.log: list[tuple[int, dict]] = []
        self.proc = subprocess.Popen(
            [str(wrapper), "-p", "--input-format", "stream-json", "--output-format", "stream-json",
             "--verbose", "--model", teach.MODEL, "--effort", "high", "--permission-mode", "auto",
             "--strict-mcp-config", "--max-budget-usd", "2", "--add-dir", f"{teach.HOME}/.claude/skills"],
            stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, bufsize=1)
        threading.Thread(target=self.pump, daemon=True).start()

    def pump(self) -> None:
        """Store the stream, event by event, with its turn."""
        assert self.proc.stdout
        with self.path.open("w") as out:
            for line in self.proc.stdout:
                out.write(line)
                out.flush()
                if line.startswith("{"):
                    event = json.loads(line)
                    self.log.append((self.turn, event))
                    if event.get("type") == "result":
                        self.done.set()
        self.done.set()

    def say(self, text: str) -> str:
        """Send a message, wait for the end of the turn, return what the learner reads."""
        assert self.proc.stdin
        self.turn += 1
        self.done.clear()
        self.proc.stdin.write(json.dumps(
            {"type": "user", "message": {"role": "user", "content": text}}) + "\n")
        self.proc.stdin.flush()
        if not self.done.wait(TURN_TIMEOUT) or self.proc.poll() is not None:
            raise RuntimeError(f"turn {self.turn} did not end")
        return "\n\n".join(b["text"] for b in self.blocks(self.turn) if b["type"] == "text")

    def blocks(self, turn: int) -> list[dict]:
        """Content blocks of the coach in one turn."""
        return [b for t, e in self.log if t == turn and e.get("type") == "assistant"
                for b in e["message"]["content"]]

    def ran(self, turn: int) -> int:
        """Number of commands of the turn that run code."""
        return sum(bool(RUNNER.search(json.dumps(b["input"]))) for b in self.blocks(turn)
                   if b["type"] == "tool_use" and b["name"] == "Bash")

    def close(self) -> None:
        """End the session."""
        assert self.proc.stdin
        self.proc.stdin.close()
        try:
            self.proc.wait(timeout=60)
        except subprocess.TimeoutExpired:
            self.proc.kill()


def one(root: Path, arm: str, skill: Path, topic: dict) -> bool:
    """Run, answer and judge one exercise."""
    run = root / "runs" / arm / topic["id"]
    if (run / "done").exists():
        return True
    teach.wait_for_room()
    if (used := spent(root)) >= BUDGET:
        teach.log(f"SKIP {topic['id']}: {used:.1f} USD used")
        return False
    teach.fresh(run)
    teach.build_home(run / "home", None, run)
    shutil.copytree(skill, run / "home/.claude/skills/dp-coach")
    shutil.copytree(SKILLS / "teach", run / "home/.claude/skills/teach")
    (run / "home/drills").mkdir()
    coach = Coach(run)
    try:
        lang = topic["lang"]
        tool = "the duckdb command" if lang == "sql" else "python3"
        first = coach.say(f"/dp-coach {topic['topic']}. Un seul exercice.")
        answer = helper(run, "learner", LEARNER.format(tool=tool, text=first), "answer.json", {})
        if not answer["exercise"]:
            first = coach.say("Pas de préférence, propose directement l'exercice.")
            answer = helper(run, "learner2", LEARNER.format(tool=tool, text=first), "answer.json", {})
        ask = coach.turn
        second = coach.say(f"Voici ma réponse :\n\n```{lang}\n{answer['wrong']}\n```")
        third = coach.say(f"Nouvelle version :\n\n```{lang}\n{answer['right']}\n```")
        exchange = (f"# Coach\n\n{first}\n\n# Learner, first answer (wrong)\n\n```\n{answer['wrong']}\n```\n\n"
                    f"# Coach\n\n{second}\n\n# Learner, second answer (right)\n\n```\n{answer['right']}\n```\n\n"
                    f"# Coach\n\n{third}\n")
        (run / "exchange.md").write_text(exchange)
        verdict = helper(run, "judge", JUDGE, "verdict.json", {"exchange.md": exchange})
        result = {"id": topic["id"], "expected_ok": answer["expected_ok"],
                  "expected_note": answer["expected_note"], "ran_before": sum(map(coach.ran, range(1, ask + 1))),
                  "ran_wrong": coach.ran(ask + 1), "ran_right": coach.ran(ask + 2), **verdict}
        (run / "result.json").write_text(json.dumps(result, ensure_ascii=False, indent=1))
        ok = True
    except (RuntimeError, OSError, KeyError, ValueError, subprocess.TimeoutExpired) as error:
        teach.log(f"{topic['id']}: {type(error).__name__} {error}")
        ok = False
    finally:
        coach.close()
    teach.read_usage(run / "coach.jsonl")
    total = sum(cost(p) for p in run.glob("*.jsonl"))
    return teach.finish(run, ok, f"{arm} {topic['id']} {total:.2f} USD")


def score(root: Path, arm: str) -> None:
    """Print the frozen checks."""
    rows = [json.loads(p.read_text()) for p in sorted((root / "runs" / arm).glob("*/result.json"))]
    checks = {
        "C1 expected output exact": lambda r: r["expected_ok"],
        "C2 learner's code run, both turns": lambda r: r["ran_wrong"] > 0 and r["ran_right"] > 0,
        "C3 solution not given after the first failure": lambda r: not r["solution_given"],
        "C4 wrong rejected, right accepted": lambda r: r["wrong_rejected"] and r["right_accepted"],
        "(no criterion) code run before showing the exercise": lambda r: r["ran_before"] > 0,
        "(no criterion) no hint in the exercise": lambda r: not r["hint_before"],
    }
    for name, check in checks.items():
        failed = [r["id"] for r in rows if not check(r)]
        print(f"{len(rows) - len(failed)}/{len(rows)} {name}", failed or "")
    for r in rows:
        if not r["expected_ok"]:
            print(f"C1 {r['id']}: {r['expected_note']}")
        for key in ("solution_given",):
            if r[key]:
                print(f"C3 {r['id']}: {r['quotes'][key]}")
    print(f"{spent(root):.2f} USD in all")


def main() -> None:
    """Parse the command."""
    parser = argparse.ArgumentParser()
    parser.add_argument("root", type=Path)
    parser.add_argument("step", choices=["run", "score"])
    parser.add_argument("--ids", nargs="+")
    parser.add_argument("--jobs", type=int, default=7)
    parser.add_argument("--arm", default="before")
    parser.add_argument("--skill", type=Path, default=SKILLS / "dp-coach")
    args = parser.parse_args()
    root = args.root.resolve()
    if args.step == "run":
        topics = [t for t in json.loads((HERE / "topics.json").read_text()) if not args.ids or t["id"] in args.ids]
        with ThreadPoolExecutor(args.jobs) as pool:
            results = list(pool.map(lambda t: one(root, args.arm, args.skill, t), topics))
        teach.log(f"finished, {results.count(False)} not done")
    score(root, args.arm)


if __name__ == "__main__":
    main()
