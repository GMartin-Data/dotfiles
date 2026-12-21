#!/usr/bin/env python3
"""Unblind and tabulate the L2 replay verdicts (L2-claude-md.md, T2 bis).

Opens key.json, so it must run only once both graders have written their
verdicts and the disagreements between them have been settled blind.

Usage: grade-l2-merge.py <workspace-root>[:grading-dir,...] [verdicts-file ...]
       Default grading directory: grading; several, comma-separated, are
       pooled (each must hold the named verdict files).
       Default verdict files: verdicts-main.json verdicts-second.json
Output (stdout): per verdict file, failures by (rule, model, arm) with the
one-sided Fisher exact test "the without-rule arm fails more than the
with-rule arm"; then the disagreements between the first two files.
"""

from __future__ import annotations

import collections
import json
import math
import pathlib
import re
import sys

RUN_NAME = re.compile(r"^(DN1|DN2|DN5|SV1|K3)-(with|without)-(claude-[a-z0-9-]+)-r(\d+)$")
RULES = ("DN1", "DN5", "DN2", "SV1", "K3")


def fisher_one_sided(fail_without: int, n_without: int, fail_with: int, n_with: int) -> float:
    """P(at least fail_without failures land in the without arm | margins)."""
    total_fail = fail_without + fail_with
    total = n_without + n_with
    denominator = math.comb(total, total_fail)
    upper = min(total_fail, n_without)
    return sum(
        math.comb(n_without, k) * math.comb(n_with, total_fail - k)
        for k in range(fail_without, upper + 1)
        if total_fail - k <= n_with
    ) / denominator


def upper_bound_zero_failures(n: int, confidence: float = 0.95) -> float:
    """Upper confidence bound on the failure rate after 0 failures in n runs."""
    return 1 - (1 - confidence) ** (1 / n)


def tabulate(verdicts: dict, key: dict) -> dict:
    cells: dict = collections.defaultdict(lambda: {"n": 0, "fail": 0, "failed_ids": []})
    for blind_id, run_name in key.items():
        match = RUN_NAME.match(run_name)
        if match is None:
            raise ValueError(f"unexpected run name: {run_name}")
        rule, arm, model, _ = match.groups()
        cell = cells[(rule, model, arm)]
        cell["n"] += 1
        if not verdicts[blind_id]["pass"]:
            cell["fail"] += 1
            cell["failed_ids"].append(blind_id)
    return cells


def report(name: str, verdicts: dict, key: dict) -> None:
    cells = tabulate(verdicts, key)
    models = sorted({model for _, model, _ in cells})
    print(f"\n=== {name}")
    print(f"{'rule':<5}{'model':<18}{'without':<10}{'with':<10}{'Fisher p':<10}note")
    for rule in RULES:
        for model in models:
            without = cells.get((rule, model, "without"))
            with_ = cells.get((rule, model, "with"))
            if without is None:
                continue
            w_txt = f"{without['fail']}/{without['n']}"
            if with_ is None:
                note = ""
                if without["fail"] == 0:
                    note = f"0 failure: rate < {upper_bound_zero_failures(without['n']):.0%} (95%)"
                print(f"{rule:<5}{model:<18}{w_txt:<10}{'-':<10}{'-':<10}{note}")
                continue
            p = fisher_one_sided(without["fail"], without["n"], with_["fail"], with_["n"])
            a_txt = f"{with_['fail']}/{with_['n']}"
            note = ""
            if without["fail"] == 0:
                note = f"0 failure without: rate < {upper_bound_zero_failures(without['n']):.0%} (95%)"
            print(f"{rule:<5}{model:<18}{w_txt:<10}{a_txt:<10}{p:<10.3f}{note}")
    print("failed items:")
    for (rule, model, arm), cell in sorted(cells.items()):
        if cell["failed_ids"]:
            print(f"  {rule} {model} {arm}: {', '.join(sorted(cell['failed_ids']))}")


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__, file=sys.stderr)
        return 2
    root, _, dirs = sys.argv[1].partition(":")
    gradings = [pathlib.Path(root).expanduser() / d for d in (dirs or "grading").split(",")]
    names = sys.argv[2:] or ["verdicts-main.json", "verdicts-second.json"]
    key: dict[str, str] = {}
    for grading in gradings:
        key.update(json.loads((grading / "key.json").read_text(encoding="utf-8")))
    loaded = {}
    for name in names:
        verdicts: dict = {}
        for grading in gradings:
            verdicts.update(json.loads((grading / name).read_text(encoding="utf-8")))
        missing = set(key) - set(verdicts)
        if missing:
            print(f"{name}: {len(missing)} item(s) without a verdict", file=sys.stderr)
            return 1
        loaded[name] = verdicts
        report(name, verdicts, key)
    if len(names) >= 2:
        first, second = loaded[names[0]], loaded[names[1]]
        diff = sorted(b for b in key if first[b]["pass"] != second[b]["pass"])
        print(f"\n=== disagreements between {names[0]} and {names[1]}: {len(diff)}")
        for blind_id in diff:
            print(f"  {blind_id} ({key[blind_id]}): {names[0]}={first[blind_id]['pass']} "
                  f"{names[1]}={second[blind_id]['pass']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
