#!/usr/bin/env python3
"""Run the /teach A/B campaign: generate lessons, review them blind, verify the findings.

Usage: campaign.py <root> gen|seed1|review|verify [--rep N ...] [--ids ID ...] [--arms old new]
                   [--jobs N]
Every job lives in its own directory and holds a "done" file once finished, so any command can
be run again: finished jobs are skipped, interrupted ones are set aside and replayed.
Launches stop when the 5-hour usage window passes CEILING and resume after its reset.
"""
from __future__ import annotations

import argparse
import json
import os
import random
import re
import shutil
import subprocess
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
HOME = Path.home()
DOTFILES = HERE.parents[2]
OLD_COMMIT = "8e13b65^"
CEILING = 0.90
MODEL = "claude-opus-5-6"
DATE = "2026-12-28"
LOCK = threading.Lock()
USAGE = {"five_hour": 0.0, "resets": 0.0, "seven_day": 0.0}


def log(message: str) -> None:
    """Print one timestamped progress line."""
    print(time.strftime("%H:%M:%S"), message, flush=True)


def read_usage(transcript: Path) -> None:
    """Record the latest usage figures found in a transcript."""
    if not transcript.exists():
        return
    for line in transcript.read_text(errors="ignore").splitlines():
        if '"rate_limit_event"' not in line:
            continue
        try:
            windows = json.loads(line)["rate_limit_info"]["unifiedWindows"]
        except (json.JSONDecodeError, KeyError):
            continue
        five = windows["five_hour"]
        with LOCK:
            if five["resetsAt"] > USAGE["resets"]:
                USAGE.update(resets=five["resetsAt"], five_hour=five["utilization"])
            elif five["resetsAt"] == USAGE["resets"]:
                USAGE["five_hour"] = max(USAGE["five_hour"], five["utilization"])
            USAGE["seven_day"] = windows["seven_day"]["utilization"]


def wait_for_room() -> None:
    """Block while the current 5-hour window is above the ceiling."""
    told = False
    while True:
        with LOCK:
            full = USAGE["five_hour"] >= CEILING and time.time() < USAGE["resets"] + 60
        if not full:
            return
        if not told:
            log(f"window at {USAGE['five_hour']:.0%}, waiting for its reset at "
                + time.strftime("%H:%M", time.localtime(USAGE["resets"])))
            told = True
        time.sleep(30)


def build_home(home: Path, arm: str | None, root: Path) -> None:
    """Create a home that shows the real shell and git configuration, and no lesson."""
    (home / ".claude/skills").mkdir(parents=True)
    (home / ".local/bin").mkdir(parents=True)
    (home / ".local/share/claude").mkdir(parents=True)
    (home / ".oh-my-zsh").mkdir()
    (home / ".claude/.credentials.json").touch()
    if arm:
        shutil.copytree(root / f"skills-{arm}/teach", home / ".claude/skills/teach")
        shutil.copytree(root / f"skills-{arm}/code-mentor", home / ".claude/skills/code-mentor")
    shutil.copy(DOTFILES / "claude/CLAUDE.md", home / ".claude/CLAUDE.md")
    for source, link in (("zsh/.zshrc", ".zshrc"), ("git/.gitconfig", ".gitconfig")):
        target = home / "dotfiles" / source
        target.parent.mkdir(parents=True)
        shutil.copy(DOTFILES / source, target)
        (home / link).symlink_to(HOME / "dotfiles" / source)
    config = home / "dotfiles/git/.gitconfig"
    config.write_text(config.read_text().replace("gpgsign = true", "gpgsign = false"))
    account = json.loads((HOME / ".claude.json").read_text()).get("oauthAccount")
    (home / ".claude.json").write_text(
        json.dumps({"hasCompletedOnboarding": True, "oauthAccount": account}))


def sandbox(run: Path, cwd: str) -> Path:
    """Write the "claude" wrapper that starts the CLI inside bubblewrap."""
    (run / "bin").mkdir()
    wrapper = run / "bin/claude"
    env = {
        "HOME": str(HOME), "USER": os.environ["USER"], "SHELL": "/usr/bin/zsh",
        "LANG": "fr_FR.UTF-8", "LC_MESSAGES": "en_US.UTF-8", "TERM": "xterm-256color",
        "PATH": f"{HOME}/.local/bin:/usr/local/bin:/usr/bin:/bin",
    }
    binds = [f"--ro-bind {HOME}/{p} {HOME}/{p}" for p in (
        ".local/bin", ".local/share/claude", ".oh-my-zsh", ".claude/.credentials.json")]
    wrapper.write_text(
        "#!/bin/sh\nexec bwrap --die-with-parent --unshare-pid --ro-bind / / --dev /dev --proc /proc"
        " --tmpfs /tmp --tmpfs /dev/shm --tmpfs /run"
        " --ro-bind /run/systemd/resolve /run/systemd/resolve"
        f" --bind {run}/home {HOME} {' '.join(binds)} --clearenv "
        + " ".join(f"--setenv {k} '{v}'" for k, v in env.items())
        + f" --chdir {HOME}/{cwd} {HOME}/.local/bin/claude \"$@\"\n")
    wrapper.chmod(0o755)
    return wrapper.parent


def session(run: Path, messages: list[str], cwd: str, budget: float,
            driver: Path = HERE.parent / "trial/drive.py") -> bool:
    """Drive one session; true when it ended normally."""
    (run / "messages.json").write_text(json.dumps(messages, ensure_ascii=False))
    env = dict(os.environ, PATH=f"{sandbox(run, cwd)}:{os.environ['PATH']}")
    transcript = run / "transcript.jsonl"
    with (run / "driver.log").open("w") as err:
        code = subprocess.run(
            ["python3", "-B", str(driver), str(run / "messages.json"),
             str(transcript), str(run / "home" / cwd), "--model", MODEL, "--effort", "high",
             "--permission-mode", "auto", "--max-budget-usd", str(budget),
             "--add-dir", str(HOME / ".claude/skills"), "--strict-mcp-config"],
            env=env, stderr=err, check=False).returncode
    read_usage(transcript)
    lines = [x for x in transcript.read_text().splitlines() if '"type":"result"' in x]
    results = [e for e in map(json.loads, lines) if e.get("type") == "result"]
    return code == 0 and bool(results) and not any(r.get("is_error") for r in results)


def strip_go(ws: Path) -> None:
    """Bring the Go workspace back to its state before lesson 0001."""
    for name in ("anki", "assets", "lessons", "reference"):
        shutil.rmtree(ws / name)
    notes = ws / "NOTES.md"
    notes.write_text(re.sub(r"## Journal des sessions.*?(?=## Décisions de conception)", "",
                            notes.read_text(), flags=re.S))


def fresh(run: Path) -> None:
    """Set an unfinished run aside instead of deleting it, then create its directory."""
    if run.exists():
        aside = run.parent / "_interrupted" / f"{run.name}-{int(time.time())}"
        aside.parent.mkdir(exist_ok=True)
        run.rename(aside)
    run.mkdir(parents=True)


def finish(run: Path, ok: bool, label: str) -> bool:
    """Mark a run and report it."""
    if ok:
        (run / "done").touch()
    log(f"{'ok  ' if ok else 'FAIL'} {label} | 5h {USAGE['five_hour']:.0%} "
        f"week {USAGE['seven_day']:.0%}")
    return ok


def gen_one(root: Path, topic: dict, arm: str, rep: int) -> bool:
    """Generate one lesson."""
    run = root / "gen" / f"{topic['id']}-{arm}-r{rep}"
    if (run / "done").exists():
        return True
    wait_for_room()
    fresh(run)
    build_home(run / "home", arm, root)
    ws = run / "home" / topic["workspace"]
    ignore = shutil.ignore_patterns(
        ".venv", ".git", "__pycache__", *(() if "ts-for-mods" in ws.name else ("node_modules",)))
    shutil.copytree(HOME / topic["workspace"], ws, ignore=ignore, symlinks=True)
    if topic.get("strip"):
        strip_go(ws)
    before = {p.name for p in (ws / "lessons").glob("*.html")}
    nudge = "Pas de préférence, choisis et écris la leçon."
    opening = topic["topic"] if topic.get("strip") else f"la leçon suivante : {topic['topic']}"
    ok = session(run, [f"/teach {opening}", "Oui, vas-y comme tu le proposes.", nudge, nudge],
                 topic["workspace"], 6)
    new = sorted({p.name for p in (ws / "lessons").glob("*.html")} - before)
    (run / "lesson.json").write_text(json.dumps(new))
    return finish(run, ok and len(new) >= 1, run.name)


def seed_one(root: Path, subject: str, index: int, arm: str) -> bool:
    """Ask for a lesson in an empty workspace."""
    run = root / "seed1" / f"{index:02d}-{arm}"
    if (run / "done").exists():
        return True
    wait_for_room()
    fresh(run)
    build_home(run / "home", arm, root)
    (run / "home/learning").mkdir()
    ok = session(run, [f"/teach {subject}"], "learning", 3)
    return finish(run, ok, run.name)


def lesson_runs(root: Path, reps: list[int], ids: list[str] | None) -> list[Path]:
    """Finished generation runs of the given repetitions."""
    return sorted(p.parent for p in (root / "gen").glob("*/done")
                  if int(p.parent.name.rsplit("-r", 1)[1]) in reps
                  and (ids is None or p.parent.name.rsplit("-", 2)[0] in ids))


def opaque(root: Path, name: str) -> str:
    """Stable blind identifier of a lesson."""
    path = root / "blind.json"
    with LOCK:
        table = json.loads(path.read_text()) if path.exists() else {}
        if name not in table:
            code = f"L{random.randrange(16**6):06x}"
            while code in table.values():
                code = f"L{random.randrange(16**6):06x}"
            table[name] = code
            path.write_text(json.dumps(table, indent=1))
        return table[name]


def copy_lesson(root: Path, run: Path, corpus: Path) -> str:
    """Copy one lesson and what it was delivered with, without notes, records or arm."""
    code = opaque(root, run.name)
    ws = next(p for p in (run / "home").glob("learn*") if p.is_dir())
    shutil.copytree(ws, corpus / code, symlinks=True, ignore=shutil.ignore_patterns(
        "NOTES.md", "learning-records", "CLAUDE.md", "progress.md"))
    lessons = json.loads((run / "lesson.json").read_text())
    return f"corpus/{code}/lessons/{lessons[0]}"


def batches(runs: list[Path], seed: str) -> list[list[Path]]:
    """Random groups of up to four lessons that never share a workspace."""
    rng = random.Random(seed)
    pool = runs[:]
    rng.shuffle(pool)
    groups: list[list[Path]] = [[] for _ in range(-(-len(pool) // 4))]
    kind = lambda r: r.name.rsplit("-", 2)[0].rsplit("-", 1)[0]  # noqa: E731
    pool.sort(key=lambda r: -sum(kind(x) == kind(r) for x in runs))
    for run in pool:
        free = [g for g in groups if len(g) < 4]
        rng.shuffle(free)
        free.sort(key=lambda g: (sum(kind(x) == kind(run) for x in g), len(g)))
        free[0].append(run)
    return [g for g in groups if g]


def json_job(run: Path, prompt: str, expected: int, budget: float, label: str) -> bool:
    """Run a review or verification session that must write findings.json."""
    ok = session(run, [prompt], "review", budget)
    try:
        ok = ok and len(json.loads((run / "home/review/findings.json").read_text())) == expected
    except (OSError, json.JSONDecodeError):
        ok = False
    return finish(run, ok, label)


def review_one(root: Path, group: list[Path], name: str) -> bool:
    """Blind review of one batch."""
    run = root / "review" / name
    if (run / "done").exists():
        return True
    wait_for_room()
    fresh(run)
    build_home(run / "home", None, root)
    base = run / "home/review"
    (base / "corpus").mkdir(parents=True)
    (base / "work").mkdir()
    shutil.copy(HERE / "review-brief.md", base / "brief.md")
    paths = [copy_lesson(root, r, base / "corpus") for r in group]
    (run / "lessons.json").write_text(json.dumps([r.name for r in group]))
    prompt = (f"Read ~/review/brief.md and follow it exactly. Assigned lessons, all dated {DATE}: "
              + ", ".join(paths))
    return json_job(run, prompt, len(group), 8, name)


def candidates(root: Path, runs: list[Path]) -> dict[str, list[dict]]:
    """G1 and G2 findings of both reviewers, by generation run."""
    names = {code: name for name, code in json.loads((root / "blind.json").read_text()).items()}
    wanted, found = {r.name for r in runs}, {}
    for path in sorted((root / "review").glob("*/home/review/findings.json")):
        if not (path.parents[2] / "done").exists():
            continue
        for item in json.loads(path.read_text()):
            code = re.search(r"L[0-9a-f]{6}", item["lesson"])
            name = names[code.group()] if code else None
            if name in wanted:
                found.setdefault(name, []).extend(
                    d for d in item["defects"] if d["severity"] in ("G1", "G2"))
    return {k: v for k, v in found.items() if v}


def verify_one(root: Path, run_name: str, claims: list[dict]) -> bool:
    """Second check of the findings of one lesson, blind to arm and reviewer."""
    run = root / "verify" / run_name
    if (run / "done").exists():
        return True
    wait_for_room()
    fresh(run)
    build_home(run / "home", None, root)
    base = run / "home/review"
    (base / "corpus").mkdir(parents=True)
    (base / "work").mkdir()
    shutil.copy(HERE / "verify-brief.md", base / "brief.md")
    path = copy_lesson(root, root / "gen" / run_name, base / "corpus")
    keys = ("class", "quote", "problem", "evidence")
    listed = [{"id": i, **{k: c.get(k, "") for k in keys}} for i, c in enumerate(claims)]
    (base / "claims.json").write_text(json.dumps(listed, ensure_ascii=False, indent=1))
    prompt = (f"Read ~/review/brief.md and follow it exactly. Lesson, dated {DATE}: {path}. "
              "Claims: ~/review/claims.json")
    return json_job(run, prompt, len(claims), 4, f"verify {run_name}")


def main() -> None:
    """Parse the command and run its jobs."""
    parser = argparse.ArgumentParser()
    parser.add_argument("root", type=Path)
    parser.add_argument("step", choices=["gen", "seed1", "review", "verify"])
    parser.add_argument("--rep", type=int, nargs="+", default=[1])
    parser.add_argument("--ids", nargs="+")
    parser.add_argument("--arms", nargs="+", default=["old", "new"])
    parser.add_argument("--jobs", type=int, default=8)
    args = parser.parse_args()
    root = args.root.resolve()
    root.mkdir(parents=True, exist_ok=True)
    for arm in ("old", "new"):
        if not (root / f"skills-{arm}").is_dir():
            raise SystemExit(f"missing {root}/skills-{arm}")
    topics = json.loads((HERE / "topics.json").read_text())
    picked = [t for t in topics if (t["id"] in args.ids if args.ids else not t.get("control"))]
    jobs = []
    if args.step == "gen":
        for rep in args.rep:
            jobs += [(gen_one, root, t, arm, rep) for t in picked for arm in args.arms]
        random.Random(1).shuffle(jobs)  # both arms run side by side in time
    elif args.step == "seed1":
        subjects = json.loads((HERE / "seed1-subjects.json").read_text())
        jobs = [(seed_one, root, s, i, arm) for i, s in enumerate(subjects) for arm in args.arms]
    elif args.step == "review":
        runs = lesson_runs(root, args.rep, [t["id"] for t in picked])
        tag = "ctl" if args.ids else "rep" + "-".join(map(str, args.rep))
        for reviewer in ("a", "b"):
            for i, group in enumerate(batches(runs, f"{tag}{reviewer}")):
                jobs.append((review_one, root, group, f"{tag}-{reviewer}-{i:02d}"))
    else:
        runs = lesson_runs(root, args.rep, [t["id"] for t in picked])
        jobs = [(verify_one, root, name, c) for name, c in candidates(root, runs).items()]
    log(f"{args.step}: {len(jobs)} jobs")
    for attempt in (1, 2):
        with ThreadPoolExecutor(args.jobs) as pool:
            results = list(pool.map(lambda j: j[0](*j[1:]), jobs))
        jobs = [j for j, ok in zip(jobs, results, strict=True) if not ok]
        if not jobs:
            break
        log(f"{len(jobs)} failed on attempt {attempt}")
    log(f"{args.step} finished, {len(jobs)} still failing")


if __name__ == "__main__":
    main()
