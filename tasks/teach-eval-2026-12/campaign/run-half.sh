#!/usr/bin/env bash
# Run one half of the campaign without a Claude session: wait for any running step, finish the
# control lessons, then generate, review, verify and score one repetition.
# Every step skips what is done, so the script can be started again after a stop.
# Usage: setsid nohup ./run-half.sh <root> <rep> > /dev/null 2>&1 &
set -uo pipefail
cd "$(dirname "$0")" || exit 1
ROOT="${1:?root required}" REP="${2:?repetition required}"
exec 9> "$ROOT/run-half.lock"
flock -n 9 || { echo "already running" >&2; exit 1; }
exec >> "$ROOT/campaign.log" 2>&1
step() { # repeat a step until nothing fails, three times at most
  local out
  for _ in 1 2 3; do
    out="$(python3 -B campaign.py "$ROOT" "$@" 9>&- | tee -a "$ROOT/campaign.log" | tail -1)"
    case "$out" in *" 0 still failing") return 0 ;; esac
  done
  echo "STOPPED: $* still fails"; exit 1
}
while pgrep -f "campaign.py $ROOT" > /dev/null; do sleep 10; done
echo "=== half $REP starts $(date '+%F %T')"
step review --ids ctl-go ctl-pg --rep 1 2
step verify --ids ctl-go ctl-pg --rep 1 2
step gen --rep "$REP"
step review --rep "$REP"
step verify --rep "$REP"
python3 -B analyse.py "$ROOT" --rep $(seq 1 "$REP") > "$ROOT/result-half-$REP.txt" 2>&1
echo "=== half $REP finished $(date '+%F %T'), see result-half-$REP.txt"
