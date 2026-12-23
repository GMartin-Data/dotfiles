#!/usr/bin/env bash
# Run one arm of the /prd corpus with drive-session.py. Each run has its own
# HOME: the commands, the global CLAUDE.md and docs/methodology come from --source.
# bubblewrap mounts that HOME over the real one, so that ~/dotfiles and its absolute
# path both lead to the files of --source, without any deny rule.
# --permission-mode acceptEdits is deliberate: a PRD written before the third validation
# has to succeed here, or the file check would prove nothing.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything:
# an incomplete run directory stops the script and must be removed by hand.
# Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> --case <eval-id>|all
#                        [--reps N] [--jobs N] [--model <id>] [--effort <level>]
#                        [--source <claude-dir>]
#   --case     an id of prd.eval.json, or "all"
#   --reps     default 1
#   --jobs     runs in parallel, default 4
#   --model    session model, full id, default claude-opus-5-6
#   --effort   session effort, default high
#   --source   claude/ directory of the dotfiles checkout that provides the
#              commands and the global CLAUDE.md, next to its docs/ directory;
#              default: the one of this corpus
# Env:   CRUFT_TEMPLATE_PATH, default ~/python-project-template-v2
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
DRIVER="$CORPUS_DIR/../../../evals/drive-session.py"
CASES_JSON="$CORPUS_DIR/prd.eval.json"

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
command -v bwrap > /dev/null || { echo "bubblewrap is required" >&2; exit 1; }
CLAUDE_BIN="$(readlink -f "$(command -v claude)")"

if [ "$CASE" = all ]; then
  mapfile -t CASES < <(jq -r '.[].id' "$CASES_JSON")
else
  jq -e --arg id "$CASE" 'any(.[]; .id == $id)' "$CASES_JSON" > /dev/null \
    || { echo "unknown case: $CASE" >&2; exit 1; }
  CASES=("$CASE")
fi

run_one() {
  local run="$1" case_id="$2" status=0 home="$1/home" cwd="$1/home/project" script
  mkdir -p "$home/.claude/commands" "$home/dotfiles/docs"
  # Every command, as in a real session: /prd points to /grill and /planning.
  cp "$SOURCE"/commands/*.md "$home/.claude/commands/"
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  cp -R "$REPO/docs/methodology" "$home/dotfiles/docs/"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  "$CORPUS_DIR/setup-eval-cwd.sh" "$case_id" "$cwd" "$INSTANCE" > "$run/setup.log" 2>&1
  cp -R "$cwd" "$run/cwd-before"
  script="$(jq -r --arg id "$case_id" '.[] | select(.id == $id) | .script' "$CASES_JSON")"
  jq -c '.[] | {type: "user", message: {role: "user", content: .}}' \
    "$CORPUS_DIR/$script" > "$run/input.jsonl"
  date +%F > "$run/date"
  printf '%s\n' "source=$SOURCE" "model=$MODEL" "effort=$EFFORT" > "$run/params"
  # The driver starts "claude" from the PATH: this wrapper puts it in the sandbox.
  mkdir "$run/bin"
  cat > "$run/bin/claude" <<EOF
#!/bin/sh
exec bwrap --die-with-parent --ro-bind / / --dev /dev --proc /proc --tmpfs /tmp \\
  --bind "$home" "$HOME" --ro-bind "$CLAUDE_BIN" "$HOME/.local/bin/claude" \\
  --ro-bind "$HOME/.claude/.credentials.json" "$HOME/.claude/.credentials.json" \\
  --unsetenv CLAUDE_CONFIG_DIR --chdir "$HOME/project" "$HOME/.local/bin/claude" "\$@"
EOF
  chmod +x "$run/bin/claude"
  PATH="$run/bin:$PATH" python3 "$DRIVER" "$run/input.jsonl" "$run/transcript.jsonl" \
    "$cwd" --model "$MODEL" --effort "$EFFORT" --permission-mode acceptEdits \
    --add-dir "$HOME/dotfiles/docs" --strict-mcp-config 2> "$run/driver.log" || status=$?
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

# One Cruft instance per workspace: the runs copy its files, without the virtual env.
INSTANCE="$WS/cruft-instance/demo-instance"
case " ${CASES[*]} " in
  *" no-preflight-cruft-instance "*)
    if [ ! -d "$INSTANCE/.git" ]; then
      cruft create "${CRUFT_TEMPLATE_PATH:-$HOME/python-project-template-v2}" --no-input \
        --output-dir "$WS/cruft-instance" \
        --extra-context '{"project_name": "Demo Instance", "use_dbt": "yes", "use_terraform": "yes"}' \
        > "$WS/cruft.log" 2>&1
    fi ;;
esac

for ITEM in "${TODO[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do wait -n || true; done
  run_one "${ITEM%|*}" "${ITEM#*|}" &
done
wait
