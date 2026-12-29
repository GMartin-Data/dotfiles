#!/usr/bin/env python3
"""Step 3 checks on the campaign lessons: seed 4 (outputs) and seed 5 (quizzes).

Usage: controls.py <root> [--rep N ...]
Seed 5 counts how often the right answer is strictly the longest option, against chance (the sum
of 1/number of options). Lessons whose quiz format is not recognised are listed, not guessed.
"""
from __future__ import annotations

import argparse
import html
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from analyse import RUN

STRING = r'"(?:[^"\\]|\\.)*"|\'(?:[^\'\\]|\\.)*\'|`(?:[^`\\]|\\.)*`'
ARRAY = re.compile(rf'(?:options|opts|choices)"?\s*:\s*\[((?:\s*(?:{STRING})\s*,?)+)\s*\]', re.S)
ANSWER = re.compile(r'\b(?:answer|correct)"?\s*:\s*(\d+)')
BUTTON = re.compile(r"<button([^>]*(?:\"[^\"]*\"[^>]*)*)>(.*?)</button>", re.S)


def plain(text: str) -> str:
    """Visible text of an option."""
    return html.unescape(re.sub(r"<[^>]+>", "", text)).strip()


def questions(page: str) -> list[tuple[list[str], int]]:
    """Options and index of the right one, for every multiple-choice question found."""
    found = []
    arrays = list(ARRAY.finditer(page))
    for i, m in enumerate(arrays):
        options = [plain(s[1:-1]) for s in re.findall(STRING, m[1], re.S)]
        end = arrays[i + 1].start() if i + 1 < len(arrays) else len(page)
        answer = ANSWER.search(page, m.end(), end)
        if answer and int(answer[1]) < len(options):
            found.append((options, int(answer[1])))
    for block in re.findall(r'<div class="quiz-options">(.*?)</div>', page, re.S):
        buttons = BUTTON.findall(block)
        right = [i for i, (attrs, _) in enumerate(buttons) if "data-correct" in attrs]
        if len(right) == 1:
            found.append(([plain(t) for _, t in buttons], right[0]))
    for block in re.findall(r'<ul class="options">(.*?)</ul>', page, re.S):
        items = re.findall(r"<li([^>]*)>(.*?)</li>", block, re.S)
        right = [i for i, (attrs, _) in enumerate(items) if "data-correct" in attrs]
        if len(right) == 1:
            found.append(([plain(t) for _, t in items], right[0]))
    # ts-for-mods: data-answer counts from 1
    for answer_no, block in re.findall(
            r'<div class="quiz"[^>]*data-answer="(\d)"[^>]*>.*?<ol class="quiz-options">(.*?)</ol>',
            page, re.S):
        items = [plain(t) for t in re.findall(r"<li[^>]*>(.*?)</li>", block, re.S)]
        if 1 <= int(answer_no) <= len(items):
            found.append((items, int(answer_no) - 1))
    return [q for q in found if len(q[0]) > 1]


def main() -> None:
    """Print both checks by arm."""
    parser = argparse.ArgumentParser()
    parser.add_argument("root", type=Path)
    parser.add_argument("--rep", type=int, nargs="+", default=[1, 2])
    args = parser.parse_args()
    defects: dict[str, Counter] = defaultdict(Counter)
    quiz: dict[str, Counter] = defaultdict(Counter)
    chance: dict[str, float] = defaultdict(float)
    unread = []
    for run in sorted((args.root / "gen").iterdir()):
        m = RUN.match(run.name)
        if not m or int(m["rep"]) not in args.rep or m["topic"].startswith("ctl-"):
            continue
        arm = m["arm"]
        verdict = args.root / "verify" / run.name / "home/review/findings.json"
        for c in json.loads(verdict.read_text()) if verdict.exists() else []:
            if c["verdict"] == "confirmed" and c.get("duplicate_of") is None:
                defects[arm][f"{c['class']} {c['severity']}"] += 1
        name = json.loads((run / "lesson.json").read_text())[0]
        page = next((run / "home").glob(f"learn*/lessons/{name}")).read_text()
        found = questions(page)
        if not found:
            unread.append(run.name)
            continue
        quiz[arm]["lessons read"] += 1
        for options, right in found:
            sizes = [len(o) for o in options]
            quiz[arm]["questions"] += 1
            quiz[arm]["right one longest"] += sizes[right] == max(sizes) > sorted(sizes)[-2]
            chance[arm] += 1 / len(options)
    for arm in ("old", "new"):
        print(arm, dict(sorted(defects[arm].items())))
        print(f"    {dict(quiz[arm])}, expected by chance {chance[arm]:.0f}")
    print("quiz format not read:", len(unread), unread)


if __name__ == "__main__":
    main()
