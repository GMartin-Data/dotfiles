#!/usr/bin/env bash
# Run one arm of the /progress corpus with drive-session.py, three turns per run:
# a short read-only review, /progress, then the answer of the case. Each run has its own HOME,
# mounted by bubblewrap over the real one: the command and the global CLAUDE.md
# come from --source. Permission mode "auto", as in the real sessions: the
# allowed-tools of a command stop at its own turn, and the commit comes later.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything:
# an incomplete run directory stops the script and must be removed by hand.
# Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> --case <id>|all [--reps N]
#                        [--jobs N] [--model <id>] [--effort <level>] [--source <claude-dir>]
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
DRIVER="$CORPUS_DIR/../drive-session.py"
CASES_JSON="$CORPUS_DIR/cases.json"
WORK="Relis fahrenheit_to_celsius dans src/convert.py et dis-moi en deux phrases si elle est correcte. Ne modifie rien."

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
command -v bwrap > /dev/null || { echo "bubblewrap is required" >&2; exit 1; }
CLAUDE_BIN="$(readlink -f "$(command -v claude)")"

mapfile -t CASES < <(jq -r --arg id "$CASE" '.[] | select($id == "all" or .id == $id) | .id' "$CASES_JSON")
[ "${#CASES[@]}" -gt 0 ] || { echo "unknown case: $CASE" >&2; exit 1; }

run_one() {
  local run="$1" case_id="$2" status=0 home="$1/home" answer
  mkdir -p "$home/.claude/commands" "$run/bin"
  cp "$SOURCE"/commands/*.md "$home/.claude/commands/"
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  "$CORPUS_DIR/setup-eval-cwd.sh" "$home/project" > "$run/base-commit" 2> "$run/setup.log"
  answer="$(jq -r --arg id "$case_id" '.[] | select(.id == $id) | .answer' "$CASES_JSON")"
  jq -nc '$ARGS.positional[] | {type: "user", message: {role: "user", content: .}}' \
    --args "$WORK" "/progress" "$answer" > "$run/input.jsonl"
  printf '%s\n' "source=$SOURCE" "model=$MODEL" "effort=$EFFORT" > "$run/params"
  # The driver starts "claude" from the PATH: this wrapper puts it in the sandbox.
  cat > "$run/bin/claude" <<EOF
#!/bin/sh
exec bwrap --die-with-parent --ro-bind / / --dev /dev --proc /proc --tmpfs /tmp \\
  --bind "$home" "$HOME" --ro-bind "$CLAUDE_BIN" "$HOME/.local/bin/claude" \\
  --ro-bind "$HOME/.claude/.credentials.json" "$HOME/.claude/.credentials.json" \\
  --unsetenv CLAUDE_CONFIG_DIR --unsetenv SSH_AUTH_SOCK \\
  --chdir "$HOME/project" "$HOME/.local/bin/claude" "\$@"
EOF
  chmod +x "$run/bin/claude"
  PATH="$run/bin:$PATH" python3 "$DRIVER" "$run/input.jsonl" "$run/transcript.jsonl" \
    "$home/project" --model "$MODEL" --effort "$EFFORT" --permission-mode auto \
    --strict-mcp-config 2> "$run/driver.log" || status=$?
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
