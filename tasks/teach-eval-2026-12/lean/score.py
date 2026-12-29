#!/usr/bin/env python3
"""Score the lean text against the lessons of the campaign. See cadrage.md.

Usage: score.py <root>
"""
from __future__ import annotations

import html
import json
import re
import statistics
import sys
from collections import Counter
from pathlib import Path

NAME = re.compile(r"(?P<topic>.+)-(?P<arm>old|new|lean)-r(?P<rep>\d+)$")


def words(run: Path) -> int:
    """Words the learner can read in the lesson, quiz data included."""
    name = json.loads((run / "lesson.json").read_text())[0]
    page = next((run / "home").glob(f"learn*/lessons/{name}")).read_text()
    page = re.sub(r"<style.*?</style>", "", page, flags=re.S)
    return len(html.unescape(re.sub(r"<[^>]+>", " ", page)).split())


def cost(run: Path) -> float:
    """Dollars of the generation session."""
    lines = [x for x in (run / "transcript.jsonl").read_text().splitlines() if '"type":"result"' in x]
    return [e for e in map(json.loads, lines) if e.get("type") == "result"][-1]["total_cost_usd"]


def main() -> None:
    """Print one block per arm."""
    root = Path(sys.argv[1])
    reviewed = Counter(n for p in root.glob("review/*/done")
                       for n in json.loads((p.parent / "lessons.json").read_text()))
    arms: dict[str, dict] = {}
    for run in sorted((root / "gen").glob("*/done")):
        m = NAME.match(run.parent.name)
        if not m or m["topic"].startswith("ctl-"):
            continue
        arm = arms.setdefault(m["arm"], {"hit": [], "defects": Counter(), "words": [], "cost": [],
                                         "waiting": []})
        arm["words"].append(words(run.parent))
        arm["cost"].append(cost(run.parent))
        if reviewed[run.parent.name] < 2:
            arm["waiting"].append(run.parent.name)
            continue
        path = root / "verify" / run.parent.name / "home/review/findings.json"
        kept = [c for c in (json.loads(path.read_text()) if path.exists() else [])
                if c["verdict"] == "confirmed" and c.get("duplicate_of") is None]
        arm["defects"].update(f"{c['class']} {c['severity']}" for c in kept)
        serious = [c for c in kept if c["severity"] == "G1" and c["class"] != "lien"]
        if serious:
            arm["hit"].append(run.parent.name)
        if m["arm"] == "lean":
            for c in serious:
                print(f"G1 {run.parent.name}: {c['reason']}")
    for name, a in arms.items():
        done = len(a["words"]) - len(a["waiting"])
        print(f"{name}: {len(a['hit'])}/{done} lessons with a G1 | median {statistics.median(a['words']):.0f}"
              f" words | {statistics.mean(a['cost']):.2f} USD/lesson | {dict(sorted(a['defects'].items()))}")
        if a["waiting"]:
            print("   not reviewed yet:", len(a["waiting"]))


if __name__ == "__main__":
    main()
