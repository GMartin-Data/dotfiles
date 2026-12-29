#!/usr/bin/env python3
"""Drive a one-message session and keep it open while a subagent works in the background.

trial/drive.py closes the session at the first result, which cuts a background subagent. Here the
session ends once no subagent is running, no turn is queued and nothing has happened for QUIET
seconds after a result. Usage: drive_wait.py <messages.json> <transcript.jsonl> <workspace> <flags...>
"""
from __future__ import annotations

import json
import subprocess
import sys
import threading
import time
from pathlib import Path

QUIET, LIMIT = 15, 2400

messages_file, transcript, workspace, *flags = sys.argv[1:]
(message,) = json.loads(Path(messages_file).read_text())
proc = subprocess.Popen(
    ["claude", "-p", "--input-format", "stream-json", "--output-format", "stream-json",
     "--verbose", *flags],
    cwd=workspace, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
    stderr=subprocess.STDOUT, text=True, bufsize=1)
assert proc.stdin and proc.stdout
state = {"agents": 0, "idle": False, "last": time.time()}


def pump() -> None:
    """Copy the stream and track what is still running."""
    with open(transcript, "w") as out:
        for line in proc.stdout:
            out.write(line)
            out.flush()
            state["last"] = time.time()
            try:
                event = json.loads(line)
            except json.JSONDecodeError:
                continue
            kind = event.get("type")
            if kind == "system" and event.get("subtype") == "background_tasks_changed":
                state["agents"] = sum(t.get("task_type") == "local_agent" for t in event["tasks"])
            elif kind == "result":
                state["idle"] = not event.get("queued_turn_count")
            elif kind == "assistant" and not event.get("parent_tool_use_id"):
                state["idle"] = False


reader = threading.Thread(target=pump, daemon=True)
reader.start()
proc.stdin.write(json.dumps(
    {"type": "user", "message": {"role": "user", "content": message}}) + "\n")
proc.stdin.flush()
start = time.time()
while proc.poll() is None:
    time.sleep(1)
    if state["idle"] and not state["agents"] and time.time() - state["last"] > QUIET:
        break
    if time.time() - start > LIMIT:
        print("time limit", file=sys.stderr)
        proc.kill()
        sys.exit(1)
proc.stdin.close()
proc.wait(timeout=60)
reader.join(timeout=10)
sys.exit(proc.returncode or 0)
