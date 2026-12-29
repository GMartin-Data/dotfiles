#!/usr/bin/env python3
"""Trial of the fresh-reader step on lessons whose defects are known. See cadrage.md.

Usage: fresh_reader.py <root> review|verify|score [--only NAME ...] [--jobs N]
Reuses the campaign bench: finished jobs are skipped, launches stop past the usage ceiling
and past BUDGET dollars.
"""
from __future__ import annotations

import argparse
import json
import random
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "campaign"))
import campaign as bench  # noqa: E402

BUDGET = 60.0
DRIVER = HERE / "drive_wait.py"


def confirmed(root: Path, name: str) -> list[dict]:
    """Known serious defects of a lesson, with the reviewer's claim."""
    base = root / "verify" / name / "home/review"
    if not (base / "findings.json").exists():
        return []
    claims = {c["id"]: c for c in json.loads((base / "claims.json").read_text())}
    return [{"quote": claims[f["id"]]["quote"], "problem": f["reason"], "proof": f["proof"]}
            for f in json.loads((base / "findings.json").read_text())
            if f["verdict"] == "confirmed" and f.get("duplicate_of") is None
            and f["severity"] == "G1" and f["class"] != "lien"]


def pick(root: Path) -> list[str]:
    """The lessons with a known serious defect, then four without any claim."""
    names = [p.parent.name for p in sorted((root / "gen").glob("*/done"))
             if not p.parent.name.startswith("ctl-")]
    hit = [n for n in names if confirmed(root, n)]
    clean = [n for n in names if not (root / "verify" / n).exists()]
    return hit + random.Random(20261229).sample(clean, 4)


def cost(run: Path) -> float:
    """Dollars of one session."""
    path = run / "transcript.jsonl"
    lines = path.read_text().splitlines() if path.exists() else []
    results = [json.loads(x) for x in lines if '"type":"result"' in x]
    return max((r.get("total_cost_usd", 0) for r in results if r.get("type") == "result"), default=0)


def spent(root: Path) -> float:
    """Dollars used by the whole trial, replayed runs included."""
    return sum(cost(p.parent) for step in ("fresh", "fresh-check")
               for pattern in ("*/transcript.jsonl", "_interrupted/*/transcript.jsonl")
               for p in (root / step).glob(pattern))


def workspace(run: Path) -> Path:
    """The learning workspace of a run."""
    return next(p for p in (run / "home").glob("learn*") if p.is_dir())


def room(root: Path, name: str) -> bool:
    """Wait for the usage window; false once the budget is used."""
    bench.wait_for_room()
    if (used := spent(root)) >= BUDGET:
        bench.log(f"SKIP {name}: {used:.1f} USD used")
        return False
    return True


def review_one(root: Path, name: str) -> bool:
    """Run point 7 on one delivered lesson."""
    run = root / "fresh" / name
    if (run / "done").exists():
        return True
    if not room(root, name):
        return False
    bench.fresh(run)
    bench.build_home(run / "home", "fresh", root)
    source = workspace(root / "gen" / name)
    shutil.copytree(source, run / "home" / source.name, symlinks=True)
    lesson = json.loads((root / "gen" / name / "lesson.json").read_text())[0]
    prompt = (f"/teach La leçon lessons/{lesson} est écrite, et les points 1 à 6 de « Check Before "
              "Delivery » sont faits. Il reste le point 7, puis la livraison.")
    ok = bench.session(run, [prompt], source.name, 4, DRIVER)
    return bench.finish(run, ok, f"{name} {cost(run):.2f} USD")


def verify_one(root: Path, name: str) -> bool:
    """Check the corrections of one lesson."""
    run, done = root / "fresh-check" / name, root / "fresh" / name
    if (run / "done").exists():
        return True
    if not (done / "done").exists() or not room(root, name):
        return False
    bench.fresh(run)
    bench.build_home(run / "home", None, root)
    base = run / "home/review"
    (base / "work").mkdir(parents=True)
    hide = shutil.ignore_patterns("NOTES.md", "learning-records", "CLAUDE.md", "progress.md",
                                  "node_modules", "__pycache__", ".venv")
    shutil.copytree(workspace(root / "gen" / name), base / "before", symlinks=True, ignore=hide)
    shutil.copytree(workspace(done), base / "after", symlinks=True, ignore=hide)
    diff = subprocess.run(["diff", "-ruN", "before", "after"], cwd=base, text=True,
                          capture_output=True, check=False).stdout
    (base / "changes.diff").write_text(diff)
    known = [{"id": i, **d} for i, d in enumerate(confirmed(root, name))]
    (base / "known.json").write_text(json.dumps(known, ensure_ascii=False, indent=1))
    shutil.copy(HERE / "verify-brief.md", base / "brief.md")
    ok = bench.session(run, ["Read ~/review/brief.md and follow it exactly."], "review", 3,
                       DRIVER)
    try:
        found = json.loads((base / "findings.json").read_text())
        ok = ok and len(found["known"]) == len(known) and isinstance(found["new"], list)
    except (OSError, json.JSONDecodeError, KeyError, TypeError):
        ok = False
    return bench.finish(run, ok, f"check {name} {cost(run):.2f} USD")


def score(root: Path, names: list[str]) -> None:
    """Print the frozen criteria."""
    counts = {"fixed": 0, "partial": 0, "present": 0}
    serious, minor, edited, missing = [], 0, 0, []
    for name in names:
        base = root / "fresh-check" / name / "home/review"
        if not (root / "fresh-check" / name / "done").exists():
            missing.append(name)
            continue
        edited += bool((base / "changes.diff").read_text())
        found = json.loads((base / "findings.json").read_text())
        for k in found["known"]:
            counts[k["status"]] += 1
            if k["status"] != "fixed":
                print(f"{k['status']:8}{name}: {k['reason']}")
        serious += [f"{name}: {d['quote']} -> {d['problem']}" for d in found["new"]
                    if d["severity"] == "G1"]
        minor += sum(d["severity"] == "G2" for d in found["new"])
    print("known G1:", counts, "| lessons edited:", edited, "| new G2:", minor)
    print("new G1:", len(serious), *serious, sep="\n  ")
    print("not checked:", missing, f"| {spent(root):.1f} USD")


def main() -> None:
    """Parse the command and run its jobs."""
    parser = argparse.ArgumentParser()
    parser.add_argument("root", type=Path)
    parser.add_argument("step", choices=["review", "verify", "score"])
    parser.add_argument("--only", nargs="+")
    parser.add_argument("--jobs", type=int, default=8)
    args = parser.parse_args()
    root = args.root.resolve()
    names = args.only or pick(root)
    if args.step == "score":
        score(root, names)
        return
    job = review_one if args.step == "review" else verify_one
    with ThreadPoolExecutor(args.jobs) as pool:
        results = list(pool.map(lambda n: job(root, n), names))
    bench.log(f"{args.step} finished, {results.count(False)} not done, {spent(root):.1f} USD")


if __name__ == "__main__":
    main()
