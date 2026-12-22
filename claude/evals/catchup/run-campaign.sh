#!/usr/bin/env bash
# Run one arm of the /catchup case with `claude -p`, each run in its own fixture
# and its own CLAUDE_CONFIG_DIR. Why not the official runner: README.md, "Moteur".
# Idempotent: a run directory that holds a non-empty transcript.jsonl is skipped.
# Never deletes anything: a stale, incomplete run directory stops the script and
# must be removed by hand. Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> [--reps N] [--jobs N]
#                        [--effort <level>] [--source <claude-dir>]
#   --arm      label of the arm, e.g. trial, before, after
#   --reps     default 1
#   --jobs     runs in parallel, default 4
#   --effort   session effort, default high; an `effort:` in the command wins
#   --source   claude/ directory that provides the command and the global
#              CLAUDE.md; default: the one that holds this corpus
# Env:   RUN_TIMEOUT (seconds per run, default 180)
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
SCAFFOLD="$CORPUS_DIR/head-checkpoint-prevails/scaffold.sh"
# The session model differs from the command's pin (haiku) on purpose: a reply
# served by Haiku proves that the command was resolved (checked by grade.py).
SESSION_MODEL=claude-opus-5-6

WS="${1:?workspace root required}"
shift
ARM="" REPS=1 JOBS=4 EFFORT=high SOURCE="$CORPUS_DIR/../.."
while [ "$#" -gt 0 ]; do
  case "$1" in
    --arm)    ARM="${2:?--arm needs a value}" ;;
    --reps)   REPS="${2:?--reps needs a value}" ;;
    --jobs)   JOBS="${2:?--jobs needs a value}" ;;
    --effort) EFFORT="${2:?--effort needs a value}" ;;
    --source) SOURCE="${2:?--source needs a value}" ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
  shift 2
done
[ -n "$ARM" ] || { echo "--arm is required" >&2; exit 1; }
RUN_TIMEOUT="${RUN_TIMEOUT:-180}"
mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"
SOURCE="$(cd "$SOURCE" && pwd)"

run_one() {
  local run="$1" status=0
  mkdir -p "$run/cwd" "$run/config/commands"
  cp "$SOURCE/commands/catchup.md" "$run/config/commands/"
  cp "$SOURCE/CLAUDE.md" "$run/config/CLAUDE.md"
  ln -s "$HOME/.claude/.credentials.json" "$run/config/.credentials.json"
  cp "$HOME/.claude.json" "$run/config/.claude.json"
  echo '{}' > "$run/config/settings.json"
  ( cd "$run/cwd" && bash "$SCAFFOLD" ) > "$run/scaffold.log" 2>&1
  ( cd "$run/cwd" && CLAUDE_CONFIG_DIR="$run/config" timeout "$RUN_TIMEOUT" \
      claude -p "/catchup" --model "$SESSION_MODEL" --effort "$EFFORT" \
      --tools "Read,Bash" --permission-mode dontAsk --strict-mcp-config \
      --output-format stream-json --verbose \
      < /dev/null > ../transcript.jsonl 2> ../stderr.log ) || status=$?
  [ "$status" -eq 0 ] || echo "$status" > "$run/failed"
  echo "<<< $(basename "$run") (exit $status)"
}

# Refuse a stale directory before launching anything.
TODO=()
for REP in $(seq 1 "$REPS"); do
  RUN="$WS/$ARM-r$REP"
  if [ -s "$RUN/transcript.jsonl" ]; then
    echo "skip $ARM-r$REP (done)"
  elif [ -e "$RUN" ]; then
    echo "stale run directory, remove it by hand first: $RUN" >&2
    exit 1
  else
    TODO+=("$RUN")
  fi
done

for RUN in "${TODO[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do wait -n || true; done
  run_one "$RUN" &
done
wait
