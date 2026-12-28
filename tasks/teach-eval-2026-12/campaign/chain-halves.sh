#!/usr/bin/env bash
# Wait for the first half, apply the frozen half-way rule, then run the second half or stop.
# The rule lives in analyse.py (decide); anything but CONTINUE leaves the choice to a human.
# Usage: setsid nohup ./chain-halves.sh <root> > /dev/null 2>&1 &
set -uo pipefail
cd "$(dirname "$0")" || exit 1
ROOT="${1:?root required}"
exec 8> "$ROOT/chain-halves.lock"
flock -n 8 || { echo "already running" >&2; exit 1; }
say() { echo "=== chain: $* ($(date '+%F %T'))" >> "$ROOT/campaign.log"; }
say "waiting for half 1"
flock "$ROOT/run-half.lock" true   # held by run-half.sh until it ends
if [ ! -s "$ROOT/result-half-1.txt" ]; then
  say "half 1 ended without a result, nothing launched"; exit 1
fi
DECISION="$(python3 -B analyse.py "$ROOT" --rep 1 | grep '^DECISION')" || DECISION="DECISION none"
say "$DECISION"
case "$DECISION" in
  "DECISION CONTINUE"*) say "launching half 2"; exec "${RUN_HALF:-./run-half.sh}" "$ROOT" 2 8>&- ;;
  *) say "stopped, a human decides" ;;
esac
