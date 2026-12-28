#!/usr/bin/env python3
"""Report what a trial session really opened and ran, from its transcript.

Usage: trace.py <run-dir> [--full]
"""
from __future__ import annotations

import json
import sys
from pathlib import Path


def text_of(content: object) -> str:
    """Flatten the content of a tool result."""
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return " ".join(str(b.get("text", "")) for b in content if isinstance(b, dict))
    return ""


run, width = Path(sys.argv[1]), 2000 if "--full" in sys.argv else 170
events = []
for line in (run / "transcript.jsonl").read_text().splitlines():
    try:
        events.append(json.loads(line))
    except json.JSONDecodeError:
        print("non-JSON:", line[:200])
results = {
    b["tool_use_id"]: b
    for e in events if e.get("type") == "user" and isinstance(e["message"]["content"], list)
    for b in e["message"]["content"] if b.get("type") == "tool_result"
}
turn = 1
for e in events:
    if e.get("type") == "result":
        print(f"=== end of turn {turn}: {e.get('subtype')} cost={e.get('total_cost_usd'):.2f} "
              f"min={e.get('duration_ms', 0) / 60000:.1f} denials={len(e.get('permission_denials', []))}")
        turn += 1
    if e.get("type") != "assistant":
        continue
    sub = "  [sub]" if e.get("parent_tool_use_id") else ""
    for b in e["message"]["content"]:
        if b.get("type") == "text" and b["text"].strip():
            print(f"{sub}TEXT {b['text'].strip()[: width * 4]}")
        if b.get("type") != "tool_use":
            continue
        i = b["input"]
        r = results.get(b["id"], {})
        what = i.get("url") or i.get("query") or i.get("command") or i.get("file_path") or str(i)
        flag = "ERR" if r.get("is_error") else "ok"
        out = " ".join(text_of(r.get("content")).split())
        print(f"{sub}{b['name']} [{flag}] {what[:width]!r}")
        if b["name"] in ("Bash", "WebFetch"):
            print(f"      -> {out[:width]}")
