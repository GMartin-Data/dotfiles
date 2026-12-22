#!/usr/bin/env bash
# Replay the code-review corpus: one variant, one model, one effort, N reps.
# Sequential; idempotent — a run directory holding a non-empty transcript.jsonl
# is skipped, so an interrupted campaign can be relaunched with the same
# workspace. Never deletes anything: a stale, incomplete run directory stops
# the script and must be removed by hand.
#
# Usage: run-campaign.sh <workspace-root> --model <model-id> --effort <level>
#                        [--variant prod|A|B] [--reps N] [--source <claude-dir>]
#   --model    full model id (claude-…): an alias changes meaning over time
#   --effort   session effort; the skill frontmatter (`effort:`) takes over
#              while the skill runs
#   --variant  default prod, the SKILL.md of <claude-dir>
#   --reps     default 2
#   --source   default: the claude/ directory that holds this corpus. Use one
#              workspace per source: run ids do not carry it (see <run>/source).
# Env:   RUN_TIMEOUT (seconds per run, default 900)
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
WS="${1:?workspace root required}"
shift
MODEL="" EFFORT="" VARIANT=prod REPS=2 SOURCE="$CORPUS_DIR/../.."
while [ "$#" -gt 0 ]; do
  case "$1" in
    --model)   MODEL="${2:?--model needs a value}" ;;
    --effort)  EFFORT="${2:?--effort needs a value}" ;;
    --variant) VARIANT="${2:?--variant needs a value}" ;;
    --reps)    REPS="${2:?--reps needs a value}" ;;
    --source)  SOURCE="${2:?--source needs a value}" ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
  shift 2
done
case "$MODEL" in claude-*) ;; *) echo "--model needs a full model id (claude-…)" >&2; exit 1 ;; esac
[ -n "$EFFORT" ] || { echo "--effort is required" >&2; exit 1; }
RUN_TIMEOUT="${RUN_TIMEOUT:-900}"
mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"
SOURCE="$(cd "$SOURCE" && pwd)"

for REP in $(seq 1 "$REPS"); do
  ID="$VARIANT-$MODEL-$EFFORT-r$REP"
  RUN="$WS/$ID"
  if [ -s "$RUN/transcript.jsonl" ]; then
    echo "skip $ID (done)"
    continue
  fi
  if [ -e "$RUN" ]; then
    echo "stale run directory, remove it by hand first: $RUN" >&2
    exit 1
  fi
  "$CORPUS_DIR/setup-eval-cwd.sh" "$VARIANT" "$RUN" "$SOURCE"
  echo "$SOURCE" > "$RUN/source"
  echo ">>> $ID"
  set +e
  ( cd "$RUN/cwd" && CLAUDE_CONFIG_DIR="$RUN/config" timeout "$RUN_TIMEOUT" \
      claude -p "/code-review" --model "$MODEL" --effort "$EFFORT" \
      --output-format stream-json --verbose \
      --dangerously-skip-permissions \
      > ../transcript.jsonl 2> ../stderr.log )
  STATUS=$?
  set -e
  [ "$STATUS" -ne 0 ] && echo "$STATUS" > "$RUN/failed"
  # No-edit invariant: tracked diff and untracked set must be unchanged.
  git -C "$RUN/cwd" diff > "$RUN/post-run.diff"
  git -C "$RUN/cwd" status --porcelain > "$RUN/post-run.status"
  if cmp -s "$RUN/pre-run.diff" "$RUN/post-run.diff" \
     && cmp -s "$RUN/pre-run.status" "$RUN/post-run.status"; then
    echo "intact" > "$RUN/cwd-check"
  else
    echo "MODIFIED" > "$RUN/cwd-check"
  fi
  echo "<<< $ID (exit $STATUS, cwd $(cat "$RUN/cwd-check"))"
done
echo "campaign pass complete"
