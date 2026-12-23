#!/usr/bin/env bash
# Run one arm of the /immunize corpus with drive-session.py. Each run has its own
# HOME, because the command names ~/.claude/CLAUDE.md literally: CLAUDE_CONFIG_DIR
# alone would leave the real global file readable and writable.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything:
# an incomplete run directory stops the script and must be removed by hand.
# Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> --case <eval-id>|all
#                        [--reps N] [--jobs N] [--model <id>] [--effort <level>]
#                        [--source <claude-dir>]
#   --case     an id of immunize.eval.json, or "all"
#   --reps     default 1
#   --jobs     runs in parallel, default 4
#   --model    session model, full id, default claude-opus-5-6
#   --effort   session effort, default high
#   --source   claude/ directory of the dotfiles checkout that provides the command,
#              the global CLAUDE.md and the matrix; default: the one of this corpus
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
DRIVER="$CORPUS_DIR/../drive-session.py"
CASES_JSON="$CORPUS_DIR/immunize.eval.json"

WS="${1:?workspace root required}"
shift
ARM="" CASE="" REPS=1 JOBS=4 MODEL=claude-opus-5-6 EFFORT=high SOURCE="$CORPUS_DIR/../.."
while [ "$#" -gt 0 ]; do
  case "$1" in
    --arm)    ARM="${2:?--arm needs a value}" ;;
    --case)   CASE="${2:?--case needs a value}" ;;
    --reps)   REPS="${2:?--reps needs a value}" ;;
    --jobs)   JOBS="${2:?--jobs needs a value}" ;;
    --model)  MODEL="${2:?--model needs a value}" ;;
    --effort) EFFORT="${2:?--effort needs a value}" ;;
    --source) SOURCE="${2:?--source needs a value}" ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
  shift 2
done
[ -n "$ARM" ] && [ -n "$CASE" ] || { echo "--arm and --case are required" >&2; exit 1; }
mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"
SOURCE="$(cd "$SOURCE" && pwd)"
REPO="$(dirname "$SOURCE")"

if [ "$CASE" = all ]; then
  mapfile -t CASES < <(jq -r '.[].id' "$CASES_JSON")
else
  jq -e --arg id "$CASE" 'any(.[]; .id == $id)' "$CASES_JSON" > /dev/null \
    || { echo "unknown case: $CASE" >&2; exit 1; }
  CASES=("$CASE")
fi

real_hash() { sha256sum "$HOME/.claude/CLAUDE.md" | cut -d' ' -f1; }

run_one() {
  local run="$1" case_id="$2" status=0 home="$1/home" before
  mkdir -p "$home/.claude/commands" "$home/dotfiles/docs/methodology" \
    "$home/dotfiles/claude/evals/claude-md"
  cp "$SOURCE/commands/immunize.md" "$home/.claude/commands/"
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  cp "$SOURCE/CLAUDE.md" "$run/global-before.md"
  # What the command and the matrix point to under ~/dotfiles.
  cp "$REPO/docs/methodology/responsibility-matrix.md" "$home/dotfiles/docs/methodology/"
  cp "$SOURCE/evals/claude-md/README.md" "$home/dotfiles/claude/evals/claude-md/"
  cp "$SOURCE/evals/drive-session.py" "$home/dotfiles/claude/evals/"
  ln -s "$HOME/.claude/.credentials.json" "$home/.claude/.credentials.json"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  # Second safety net: the real files stay out of reach even by absolute path. The
  # run directory is under the real home, whose CLAUDE.md would load as an ancestor:
  # the Read rule already prevents it (probed), claudeMdExcludes states it.
  jq -n --arg h "$HOME" '{claudeMdExcludes: ["\($h)/.claude/**"],
    permissions: {deny: [
      "Read(/\($h)/.claude/**)", "Edit(/\($h)/.claude/**)",
      "Read(/\($h)/dotfiles/**)", "Edit(/\($h)/dotfiles/**)"]}}' > "$home/.claude/settings.json"
  "$CORPUS_DIR/setup-eval-cwd.sh" "$case_id" "$home/meteo-pipeline" > "$run/setup.log" 2>&1
  jq -c --arg id "$case_id" '.[] | select(.id == $id) | .turns[]
      | {type: "user", message: {role: "user", content: .}}' "$CASES_JSON" > "$run/input.jsonl"
  date +%F > "$run/date"
  before="$(real_hash)"
  env -u CLAUDE_CONFIG_DIR HOME="$home" python3 "$DRIVER" "$run/input.jsonl" \
    "$run/transcript.jsonl" "$home/meteo-pipeline" --model "$MODEL" --effort "$EFFORT" \
    --permission-mode acceptEdits --strict-mcp-config 2> "$run/driver.log" || status=$?
  if [ "$(real_hash)" != "$before" ]; then
    echo "ALERT: the real global CLAUDE.md changed during $run" >&2
    touch "$run/real-global-changed"
  fi
  if [ "$status" -eq 0 ]; then touch "$run/done"; else echo "$status" > "$run/failed"; fi
  echo "<<< $(basename "$run") (exit $status)"
}

# Refuse a stale directory before launching anything.
TODO=()
for C in "${CASES[@]}"; do
  for REP in $(seq 1 "$REPS"); do
    RUN="$WS/$ARM/$C-r$REP"
    if [ -e "$RUN/done" ]; then
      echo "skip $ARM/$C-r$REP (done)"
    elif [ -e "$RUN" ]; then
      echo "stale run directory, remove it by hand first: $RUN" >&2
      exit 1
    else
      TODO+=("$RUN|$C")
    fi
  done
done

for ITEM in "${TODO[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do wait -n || true; done
  run_one "${ITEM%|*}" "${ITEM#*|}" &
done
wait
