#!/usr/bin/env bash
# Generate, review, verify and score the lean lessons. Finished jobs are skipped, so it can be restarted.
# Usage: setsid nohup ./run.sh <root> <rep> [start epoch] > /dev/null 2>&1 &
set -uo pipefail
cd "$(dirname "$0")/../campaign" || exit 1
ROOT="${1:?root required}" REP="${2:?repetition required}" START="${3:-0}"
exec >> "$ROOT/lean.log" 2>&1
wait_s=$((START - $(date +%s)))
[ "$wait_s" -gt 0 ] && { echo "=== waiting until $(date -d "@$START" '+%F %T')"; sleep "$wait_s"; }
for step in gen review verify; do
  for try in 1 2; do
    out="$(python3 -B campaign.py "$ROOT" "$step" --arms lean --rep "$REP" | tee -a "$ROOT/lean.log" | tail -1)"
    case "$out" in *" 0 still failing") continue 2 ;; esac
  done
  echo "STOPPED: $step still fails"; exit 1
done
python3 -B ../lean/score.py "$ROOT"
echo "=== lean finished $(date '+%F %T')"
