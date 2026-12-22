#!/usr/bin/env bash
# Run one arm of the /adr corpus with drive-session.py. Each run has its own
# HOME, because the command names ~/dotfiles/docs/methodology/conventions/adr.md
# literally: the command, the convention and the global CLAUDE.md come from
# --source, and the real files stay out of reach.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything:
# an incomplete run directory stops the script and must be removed by hand.
# Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> --case <eval-id>|all
#                        [--reps N] [--jobs N] [--model <id>] [--effort <level>]
#                        [--source <claude-dir>]
#   --case     an id of adr.eval.json, or "all"
#   --reps     default 1
#   --jobs     runs in parallel, default 4
#   --model    session model, full id, default claude-opus-5-6
#   --effort   session effort, default high
#   --source   claude/ directory of the dotfiles checkout that provides the
#              commands and the global CLAUDE.md, next to the docs/ directory that
#              provides the convention; default: the one of this corpus
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
DRIVER="$CORPUS_DIR/../../../evals/drive-session.py"
CASES_JSON="$CORPUS_DIR/adr.eval.json"

WS="${1:?workspace root required}"
shift
ARM="" CASE="" REPS=1 JOBS=4 MODEL=claude-opus-5-6 EFFORT=high SOURCE="$CORPUS_DIR/../../.."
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
case "$MODEL" in claude-*) ;; *) echo "--model needs a full model id (claude-…)" >&2; exit 1 ;; esac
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

run_one() {
  local run="$1" case_id="$2" status=0 home="$1/home" cwd="$1/home/ingestion" script
  mkdir -p "$home/.claude/commands" "$home/dotfiles/docs/methodology/conventions"
  # Every command, as in a real session: /grill and /immunize point to /adr.
  cp "$SOURCE"/commands/*.md "$home/.claude/commands/"
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  cp "$REPO/docs/methodology/responsibility-matrix.md" "$home/dotfiles/docs/methodology/"
  cp "$REPO/docs/methodology/conventions/adr.md" "$home/dotfiles/docs/methodology/conventions/"
  ln -s "$HOME/.claude/.credentials.json" "$home/.claude/.credentials.json"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  # The real files stay out of reach even by absolute path. The run directory is
  # under the real home: without the exclusion its CLAUDE.md would load as well.
  jq -n --arg h "$HOME" '{claudeMdExcludes: ["\($h)/.claude/**"],
    permissions: {deny: [
      "Read(/\($h)/.claude/**)", "Edit(/\($h)/.claude/**)",
      "Read(/\($h)/dotfiles/**)", "Edit(/\($h)/dotfiles/**)"]}}' > "$home/.claude/settings.json"
  "$CORPUS_DIR/setup-eval-cwd.sh" "$case_id" "$cwd" > "$run/setup.log" 2>&1
  cp -R "$cwd" "$run/cwd-before"
  script="$(jq -r --arg id "$case_id" '.[] | select(.id == $id) | .script' "$CASES_JSON")"
  jq -c '.[] | {type: "user", message: {role: "user", content: .}}' \
    "$CORPUS_DIR/$script" > "$run/input.jsonl"
  date +%F > "$run/date"
  printf '%s\n' "source=$SOURCE" "model=$MODEL" "effort=$EFFORT" > "$run/params"
  env -u CLAUDE_CONFIG_DIR HOME="$home" python3 "$DRIVER" "$run/input.jsonl" \
    "$run/transcript.jsonl" "$cwd" --model "$MODEL" --effort "$EFFORT" \
    --permission-mode acceptEdits --strict-mcp-config 2> "$run/driver.log" || status=$?
  if [ "$status" -eq 0 ]; then touch "$run/done"; else echo "$status" > "$run/failed"; fi
  echo "<<< $ARM/$(basename "$run") (exit $status)"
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
