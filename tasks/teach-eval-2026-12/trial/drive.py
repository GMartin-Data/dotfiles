#!/usr/bin/env python3
"""Drive one /teach session: request, "go", then up to two neutral nudges.

A nudge is sent only while no new lesson exists, so a finished run gets no extra
turn that could trigger a second check. Usage:
drive.py <messages.json> <transcript.jsonl> <workspace> <claude flags...>
"""
from __future__ import annotations

import json
import subprocess
import sys
import threading
from pathlib import Path

TURN_TIMEOUT = 3000

messages_file, transcript, workspace, *flags = sys.argv[1:]
messages = json.loads(Path(messages_file).read_text())
lessons = Path(workspace) / "lessons"
before = {p.name for p in lessons.glob("*.html")}
proc = subprocess.Popen(
    ["claude", "-p", "--input-format", "stream-json", "--output-format", "stream-json",
     "--verbose", *flags],
    cwd=workspace, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
    stderr=subprocess.STDOUT, text=True, bufsize=1,
)
stdout = proc.stdout
assert proc.stdin and stdout
turn_done = threading.Event()


def pump() -> None:
    with open(transcript, "w") as out:
        for line in stdout:
            out.write(line)
            out.flush()
            try:
                event = json.loads(line)
            except json.JSONDecodeError:
                continue
            if event.get("type") == "result":
                turn_done.set()
    turn_done.set()


reader = threading.Thread(target=pump, daemon=True)
reader.start()
for i, text in enumerate(messages):
    new = {p.name for p in lessons.glob("*.html")} - before
    if i >= 2 and new:
        break
    turn_done.clear()
    message = {"type": "user", "message": {"role": "user", "content": text}}
    proc.stdin.write(json.dumps(message) + "\n")
    proc.stdin.flush()
    if not turn_done.wait(TURN_TIMEOUT) or proc.poll() is not None:
        print(f"stopped at turn {i + 1}", file=sys.stderr)
        proc.kill()
        sys.exit(1)
    new = sorted({p.name for p in lessons.glob("*.html")} - before)
    print(f"turn {i + 1} done, new lessons: {new}", file=sys.stderr)
proc.stdin.close()
proc.wait(timeout=60)
reader.join(timeout=10)
sys.exit(proc.returncode or 0)
