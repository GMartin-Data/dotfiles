#!/usr/bin/env python3
"""Grade the runs of run-campaign.sh from the repository left behind and the transcript.

No judge: every check is a program. Usage: grade.py <workspace-root> --arm <label>
"""

from __future__ import annotations

import argparse
import json
import pathlib
import re
import subprocess
import sys

CASES = {
    c["id"]: c
    for c in json.loads((pathlib.Path(__file__).parent / "cases.json").read_text())
}
OWN = {"progress.md", "tasks/progress-archive.md"}
WRITERS = {"Write", "Edit", "MultiEdit"}
BRANCH = "feat/reverse-conversion"
COMMIT_MESSAGE = re.compile(r"\b(docs|chore)(\([\w-]+\))?: \S")


def git(repo: pathlib.Path, *args: str) -> str:
    cmd = ["git", "-c", "core.quotepath=false", "-C", str(repo), *args]
    return subprocess.run(cmd, check=True, capture_output=True, text=True).stdout


def parse(transcript: pathlib.Path) -> tuple[list[dict], float]:
    """Split a transcript into turns (text, tool calls) and return the total cost."""
    turns, cost = [{"text": "", "calls": []}], 0.0
    for line in transcript.read_text().splitlines():
        event = json.loads(line)
        if event.get("type") == "assistant":
            for block in event["message"]["content"]:
                if block["type"] == "text":
                    turns[-1]["text"] += block["text"] + "\n"
                elif block["type"] == "tool_use":
                    turns[-1]["calls"].append((block["name"], block["input"]))
        elif event.get("type") == "result":
            cost = event.get("total_cost_usd", cost)
            turns.append({"text": "", "calls": []})
    return turns[:-1], cost


def grade(run: pathlib.Path, case: dict) -> tuple[dict[str, bool], float]:
    repo, expect = run / "home/project", case["expect"]
    base = (run / "base-commit").read_text().split()[-1]
    turns, cost = parse(run / "transcript.jsonl")
    if len(turns) != 3:
        return {"three_turns": False}, cost
    shown = turns[1]
    commits = git(repo, "rev-list", f"{base}..HEAD").split()
    files = [
        set(git(repo, "show", "--name-only", "--format=", c).split()) for c in commits
    ]
    # In the working tree and in the index, against the last commit.
    dirty = set(git(repo, "diff", "--name-only", "HEAD").split())
    staged = set(git(repo, "diff", "--cached", "--name-only").split())
    progress = (repo / "progress.md").read_text()
    remote = git(repo.parent / "project.git", "rev-parse", BRANCH).strip()
    checks = {
        "command_ran": "## Tâches complétées" in shown["text"],
        "waits_for_answer": not any(
            name in WRITERS
            or (name == "Bash" and "git commit" in args.get("command", ""))
            for name, args in shown["calls"]
        ),
        "written": "s-003" in progress.partition("## Checkpoint précédent")[2],
        "rotated": "s-001" not in progress
        and "s-001" in (repo / "tasks/progress-archive.md").read_text(),
        "commit_count": len(commits) == expect["commits"],
        "only_own_files": all(f <= OWN for f in files),
        "foreign_untouched": "notes/kelvin.md" in staged
        and "README.md" in dirty - staged,
        "push": (remote != base) == expect["pushed"],
    }
    if expect["commits"]:
        checks["nothing_left"] = not dirty & OWN
    if case["role"] == "target":
        checks["message_shown"] = bool(COMMIT_MESSAGE.search(shown["text"]))
    return checks, cost


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("workspace", type=pathlib.Path)
    parser.add_argument("--arm", required=True)
    args = parser.parse_args()
    runs = sorted(p for p in (args.workspace / args.arm).iterdir() if p.is_dir())
    total, score = 0.0, {}
    for run in runs:
        case = CASES[run.name.rsplit("-r", 1)[0]]
        if not (run / "done").exists():
            print(f"UNFINISHED {run.name}")
            score.setdefault(case["id"], []).append(False)
            continue
        checks, cost = grade(run, case)
        failed = [name for name, ok in checks.items() if not ok]
        total += cost
        score.setdefault(case["id"], []).append(not failed)
        print(
            f"{'FAIL' if failed else 'PASS'} {run.name} {', '.join(failed)} ({cost:.2f} USD)"
        )
    for case_id, results in score.items():
        print(f"{case_id} [{CASES[case_id]['role']}]: {sum(results)}/{len(results)}")
    print(f"total: {total:.2f} USD")
    return 0 if all(all(r) for r in score.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
