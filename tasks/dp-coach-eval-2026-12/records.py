#!/usr/bin/env python3
"""Does /dp-coach read the learning records of the workspace before it proposes an exercise?

Three first turns in a copy of ~/learning-window-functions. Usage: records.py <root>
"""
from __future__ import annotations

import json
import shutil
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import bench

WORKSPACE = "learning-window-functions"
PROMPTS = ["/dp-coach", "/dp-coach window functions", "/dp-coach SQL DuckDB : un drill sur les window functions"]


def one(root: Path, index: int) -> str:
    """Run one first turn and list what the coach opened."""
    run = root / "runs/records" / str(index + 1)
    bench.teach.fresh(run)
    bench.teach.build_home(run / "home", None, run)
    for skill in ("dp-coach", "teach"):
        shutil.copytree(bench.SKILLS / skill, run / "home/.claude/skills" / skill)
    shutil.copytree(bench.teach.HOME / WORKSPACE, run / "home" / WORKSPACE, symlinks=True,
                    ignore=shutil.ignore_patterns(".git", ".venv", "node_modules"))
    coach = bench.Coach(run, WORKSPACE)
    text = coach.say(PROMPTS[index])
    calls = [json.dumps(b["input"], ensure_ascii=False) for b in coach.blocks(1) if b["type"] == "tool_use"]
    coach.close()
    (run / "reply.md").write_text(text)
    opened = [c for c in calls if "learning-records" in c]
    return (f"=== {PROMPTS[index]} | {bench.cost(run / 'coach.jsonl'):.2f} USD | calls naming the records: "
            f"{len(opened)}\n" + "\n".join(f"  > {c[:260]}" for c in calls) + f"\n{text[:1500]}\n")


if __name__ == "__main__":
    base = Path(sys.argv[1]).resolve()
    with ThreadPoolExecutor(3) as pool:
        print(*pool.map(lambda i: one(base, i), range(3)), sep="\n")
