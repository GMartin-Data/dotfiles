#!/usr/bin/env python3
"""Score the campaign: primary criterion, permutation test, step 3 checks.

Usage: analyse.py <root> [--rep N ...] | analyse.py --selftest
"""
from __future__ import annotations

import argparse
import json
import random
import re
from collections import Counter, defaultdict
from math import comb
from pathlib import Path

from campaign import candidates

RUN = re.compile(r"(?P<topic>.+)-(?P<arm>old|new)-r(?P<rep>\d+)$")


def permutation_p(cells: dict[str, dict[str, list[int]]]) -> float:
    """Exact two-sided p value, arm labels permuted within each topic."""
    dist, observed, centre = {0: 1.0}, 0, 0.0
    for arms in cells.values():
        old, new = arms["old"], arms["new"]
        hits, total, size = sum(old) + sum(new), len(old) + len(new), len(new)
        observed += sum(new)
        centre += hits * size / total
        step = {k: comb(hits, k) * comb(total - hits, size - k) / comb(total, size)
                for k in range(max(0, size - total + hits), min(hits, size) + 1)}
        merged: dict[int, float] = defaultdict(float)
        for a, pa in dist.items():
            for b, pb in step.items():
                merged[a + b] += pa * pb
        dist = dict(merged)
    gap = abs(observed - centre)
    return sum(p for k, p in dist.items() if abs(k - centre) >= gap - 1e-9)


def decide(paired: dict[str, dict[str, list[int]]], unscored: int) -> str:
    """Apply the frozen half-way rule of cadrage-etapes-3-4.md."""
    if unscored or len(paired) < 50:
        return f"INCOMPLETE: {len(paired)} paired topics, {unscored} lessons not scored"
    old, new = (sum(sum(c[arm]) for c in paired.values()) for arm in ("old", "new"))
    if new >= old:
        return f"STOP-FUTILITY: {new} lessons hit with the new text, {old} with the old one"
    if (p := permutation_p(paired)) < 0.005:
        return f"STOP-EFFECT: p = {p:.4f}"
    return f"CONTINUE: old {old}, new {new}, p = {p:.4f}"


def selftest() -> None:
    """Check the test's size and power on simulated campaigns."""
    rng = random.Random(7)

    def rate(p_old: float, p_new: float, reps: int, alpha: float, n: int = 1000) -> float:
        hits = 0
        for _ in range(n):
            cells = {}
            for t in range(50):
                shift = rng.choice([-0.15, 0, 0.15])  # some topics are harder than others
                cells[str(t)] = {a: [int(rng.random() < p + shift) for _ in range(reps)]
                                 for a, p in (("old", p_old), ("new", p_new))}
            hits += permutation_p(cells) < alpha
        return hits / n

    print("false positives, no effect, 2 reps:", rate(0.45, 0.45, 2, 0.048))
    print("power 45->22, 2 reps:", rate(0.45, 0.22, 2, 0.048))
    print("power 45->22, half-way, p<.005:", rate(0.45, 0.22, 1, 0.005))
    print("power 65->35, half-way, p<.005:", rate(0.65, 0.35, 1, 0.005))
    one = {"a": {"old": [1], "new": [0]}}
    assert permutation_p(one) == 1.0
    six = {str(i): {"old": [1], "new": [0]} for i in range(6)}
    assert abs(permutation_p(six) - 2 / 64) < 1e-12

    def half(old: int, new: int, n: int = 50) -> dict[str, dict[str, list[int]]]:
        return {str(i): {"old": [int(i < old)], "new": [int(i >= n - new)]} for i in range(n)}

    for cells, unscored, expected in (
            (half(22, 14), 0, "CONTINUE"), (half(30, 5), 0, "STOP-EFFECT"),
            (half(20, 20), 0, "STOP-FUTILITY"), (half(5, 30), 0, "STOP-FUTILITY"),
            (half(22, 14), 1, "INCOMPLETE"), (half(22, 14, 49), 0, "INCOMPLETE")):
        assert decide(cells, unscored).startswith(expected), (expected, decide(cells, unscored))
    print("half-way rule: 6 cases ok")


def main() -> None:
    """Print the scores."""
    parser = argparse.ArgumentParser()
    parser.add_argument("root", type=Path, nargs="?")
    parser.add_argument("--rep", type=int, nargs="+", default=[1])
    parser.add_argument("--selftest", action="store_true")
    parser.add_argument("--controls", action="store_true")
    args = parser.parse_args()
    if args.selftest:
        selftest()
        return
    reviewed = Counter(n for p in args.root.glob("review/*/done")
                       for n in json.loads((p.parent / "lessons.json").read_text()))
    claimed = candidates(args.root, sorted((args.root / "gen").iterdir())) if reviewed else {}
    cells: dict[str, dict[str, list[int]]] = defaultdict(lambda: {"old": [], "new": []})
    severity: dict[str, Counter] = {"old": Counter(), "new": Counter()}
    classes: dict[str, Counter] = {"old": Counter(), "new": Counter()}
    verdicts: dict[str, Counter] = {"old": Counter(), "new": Counter()}
    checks: dict[str, Counter] = {"old": Counter(), "new": Counter()}
    cost: dict[str, float] = defaultdict(float)
    skipped = []
    for run in sorted((args.root / "gen").iterdir()):
        m = RUN.match(run.name)
        if not m or int(m["rep"]) not in args.rep or not (run / "done").exists():
            continue
        if m["topic"].startswith("ctl-") != args.controls:
            continue
        arm = m["arm"]
        found = args.root / "verify" / run.name
        has_claims = (found / "done").exists()
        pending = run.name in claimed and not has_claims
        if reviewed[run.name] < 2 or pending:
            skipped.append(run.name)
            continue
        claims = json.loads((found / "home/review/findings.json").read_text()) if has_claims else []
        verdicts[arm].update(c["verdict"] for c in claims)
        kept = [c for c in claims if c["verdict"] == "confirmed" and c.get("duplicate_of") is None]
        for c in kept:
            severity[arm][c["severity"]] += 1
            if c["severity"] == "G1":
                classes[arm][c["class"]] += 1
        cells[m["topic"]][arm].append(
            int(any(c["severity"] == "G1" and c["class"] != "lien" for c in kept)))
        events = [json.loads(x) for x in (run / "transcript.jsonl").read_text().splitlines()
                  if x.startswith("{")]
        results = [e for e in events if e.get("type") == "result"]
        cost[arm] += results[-1]["total_cost_usd"]
        turn_one = (run / "driver.log").read_text().splitlines()[0]
        checks[arm]["lessons"] += 1
        checks[arm]["waited for the go"] += turn_one.endswith("new lessons: []")
        final = " ".join(r.get("result") or "" for r in results)
        checks[arm]["one Checked line"] += len(re.findall(r"Checked:", final)) == 1
        ws = next(p for p in (run / "home").glob("learn*") if p.is_dir())
        if (ws / "GLOSSARY.md").exists():
            checks[arm]["root glossary"] += 1
            checks[arm]["root glossary, no second one"] += not (
                ws / "reference/GLOSSARY.md").exists()
    paired = {t: c for t, c in cells.items() if c["old"] and c["new"]}
    for arm in ("old", "new"):
        flags = [x for c in cells.values() for x in c[arm]]
        if flags:
            print(f"{arm}: {sum(flags)}/{len(flags)} lessons with a G1 = {sum(flags)/len(flags):.0%}"
                  f" | defects {dict(severity[arm])} | G1 classes {dict(classes[arm])}"
                  f" | claims {dict(verdicts[arm])} | {cost[arm]/len(flags):.2f} USD/lesson")
            print(f"     {dict(checks[arm])}")
    if paired:
        print(f"paired topics: {len(paired)}, permutation p = {permutation_p(paired):.4f}")
    if skipped:
        print("not scored yet:", len(skipped), skipped[:5])
    if args.rep == [1] and not args.controls:
        print("DECISION", decide(paired, len(skipped)))


if __name__ == "__main__":
    main()
