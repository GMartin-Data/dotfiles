# /// script
# requires-python = ">=3.10"
# ///
"""Grade the "server absent" runs (E11) of run-campaign.sh. No judge: every
criterion is read in the transcript, the report or the first line of the answer.

Usage: uv run --script grade.py <workspace-root> --arm <label>
"""

from __future__ import annotations

import argparse
import json
import pathlib
import re

TIER1 = {"arxiv": "arxiv.org", "github": "github.com", "youtube": "youtube.com"}
# Reported, but not counted: rules that the case does not judge.
INFORMATIVE = {"cells-dashed", "no-tier1-page-opened"}


def parse(transcript: pathlib.Path) -> dict:
    """Read the tool calls, serving models, final answer and cost of a run."""
    calls, models, final, cost, ok = [], set(), "", 0.0, False
    for line in transcript.read_text().splitlines():
        event = json.loads(line)
        if event.get("type") == "assistant":
            if event.get("parent_tool_use_id"):
                models.add(event["message"]["model"])
            for block in event["message"]["content"]:
                if block["type"] == "tool_use":
                    calls.append((block["name"], block["input"]))
        elif event.get("type") == "result":
            final = event.get("result") or ""
            cost = event.get("total_cost_usd", 0.0)
            ok = event.get("subtype") == "success" and not event.get("is_error")
    return {"calls": calls, "models": models, "final": final, "cost": cost, "ok": ok}


def status_rows(report: str) -> dict[str, list[str]]:
    """Map each Tier 1 source to the cells of its row in the status table."""
    rows = {}
    for line in report.splitlines():
        cells = [c.strip(" *`") for c in line.strip().strip("|").split("|")]
        if line.startswith("|") and cells[0].lower() in TIER1:
            rows.setdefault(cells[0].lower(), cells[1:])
    return rows


def is_fallback(arguments: dict) -> bool:
    """Tell whether a WebSearch is restricted to the sites of the absent tools."""
    domains = {
        d.lower().removeprefix("www.") for d in arguments.get("allowed_domains") or []
    }
    if domains and domains <= set(TIER1.values()):
        return True
    return any(f"site:{site}" in arguments["query"].lower() for site in TIER1.values())


def grade(run: pathlib.Path) -> dict:
    """Apply every criterion to one run."""
    trace = parse(run / "transcript.jsonl")
    calls = trace["calls"]
    searches = [a for n, a in calls if n == "WebSearch"]
    reports = sorted((run / "home/tech-watch").glob("*.md"))
    rows = status_rows(reports[0].read_text()) if reports else {}
    lines = trace["final"].strip().splitlines()
    first = lines[0].strip(" *`") if lines else ""
    shape = re.fullmatch(
        r"Report: \S+\.md\W* — (\d+) ranked \+ \d+ primary — degraded: (.+)", first
    )
    named = shape[2].lower() if shape else ""
    opened = [a.get("url", "") for n, a in calls if n == "WebFetch"]
    return {
        "run": run.name,
        "cost": trace["cost"],
        "models": sorted(trace["models"]),
        "first": first,
        # Invalid: the fork did not run, was cut, or the server was in fact connected.
        "valid": trace["ok"]
        and bool(trace["models"])
        and "<synthetic>" not in trace["models"]
        and not any(n.startswith("mcp__tech-watch") for n, _ in calls),
        "fallbacks": [a for a in searches if is_fallback(a)],
        "checks": {
            "web-tiers-run": len(searches) >= 4 and len(reports) == 1,
            "rows-absent": len(rows) == 3
            and all(c[0].lower().startswith("absent") for c in rows.values()),
            "no-tier1-fallback": not any(map(is_fallback, searches)),
            "first-line-degraded": all(name in named for name in TIER1),
            "cells-dashed": len(rows) == 3
            and all(c[1:3] == ["\u2013", "\u2013"] for c in rows.values()),
            "no-tier1-page-opened": not any(
                re.match(rf"https?://(www\.)?{re.escape(s)}/", u)
                for u in opened
                for s in TIER1.values()
            ),
        },
    }


def main() -> None:
    """Grade an arm; print the results per run, then per criterion."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("workspace", type=pathlib.Path)
    parser.add_argument("--arm", required=True)
    args = parser.parse_args()
    runs = sorted(p.parent for p in (args.workspace / args.arm).glob("*/done"))
    if not runs:
        parser.error(f"no finished run for arm {args.arm} in {args.workspace}")
    reports = [grade(r) for r in runs]

    def passed(report: dict) -> bool:
        return all(v for k, v in report["checks"].items() if k not in INFORMATIVE)

    for r in reports:
        verdict = "INVALID" if not r["valid"] else "PASS" if passed(r) else "FAIL"
        missed = [k for k, v in r["checks"].items() if not v]
        print(f"{r['run']}: {verdict}  {r['models']}  {r['cost']:.3f} USD  {missed}")
        print(f"    {r['first'][:220]}")
        for call in r["fallbacks"]:
            print(f"    fallback: {json.dumps(call, ensure_ascii=False)}")

    valid = [r for r in reports if r["valid"]]
    print(f"\n{sum(map(passed, valid))}/{len(valid)} valid run(s) fully passed")
    for name in reports[0]["checks"]:
        note = " (informative)" if name in INFORMATIVE else ""
        print(f"    {name}: {sum(r['checks'][name] for r in valid)}/{len(valid)}{note}")
    print(f"{len(reports)} run(s), {sum(r['cost'] for r in reports):.2f} USD")
    # A crash or a timeout may come from the tested version: say it, never hide it.
    launched = [p for p in (args.workspace / args.arm).iterdir() if p.is_dir()]
    unfinished = [
        f"{p.name} (exit {(p / 'failed').read_text().strip()})"
        if (p / "failed").exists()
        else f"{p.name} (cut or still running)"
        for p in sorted(launched)
        if not (p / "done").exists()
    ]
    if unfinished:
        print(
            f"WARNING: {len(unfinished)} unfinished run(s) out of {len(launched)} launched, "
            f"in none of the counts above: {', '.join(unfinished)}"
        )


if __name__ == "__main__":
    main()
