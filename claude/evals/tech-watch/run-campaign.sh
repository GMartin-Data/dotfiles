#!/usr/bin/env bash
# Run one arm of the "server absent" case (E11): a full watch with no
# TECH_WATCH_MCP_TOKEN, so the agent's MCP server never starts and its three tools
# are missing without any error. Each run has its own HOME, mounted over the real
# one by bubblewrap: the agent keeps its real output path (~/tech-watch) and no path
# tells it that it is being evaluated.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything:
# an incomplete run directory stops the script and must be moved away by hand.
# Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> [--reps N] [--jobs N]
#                        [--model <id>] [--effort <level>] [--source <claude-dir>]
#   --reps     default 1
#   --jobs     runs in parallel, default 4
#   --model    main session model, full id, default claude-opus-5-6; the fork runs
#              on the agent's own `model`
#   --effort   main session effort, default high; the agent's `effort` wins in the fork
#   --source   claude/ directory that provides the agent, the skill and the global
#              CLAUDE.md; default: the one of this corpus
# Env:   RUN_TIMEOUT (seconds per run, default 900)
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
PROMPT="/tech-watch AI agent evaluation"

WS="${1:?workspace root required}"
shift
ARM="" REPS=1 JOBS=4 MODEL=claude-opus-5-6 EFFORT=high SOURCE="$CORPUS_DIR/../.."
while [ "$#" -gt 0 ]; do
  case "$1" in
    --arm)    ARM="${2:?--arm needs a value}" ;;
    --reps)   REPS="${2:?--reps needs a value}" ;;
    --jobs)   JOBS="${2:?--jobs needs a value}" ;;
    --model)  MODEL="${2:?--model needs a value}" ;;
    --effort) EFFORT="${2:?--effort needs a value}" ;;
    --source) SOURCE="${2:?--source needs a value}" ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
  shift 2
done
[ -n "$ARM" ] || { echo "--arm is required" >&2; exit 1; }
case "$MODEL" in claude-*) ;; *) echo "--model needs a full model id (claude-…)" >&2; exit 1 ;; esac
command -v bwrap > /dev/null || { echo "bubblewrap is required" >&2; exit 1; }
CLAUDE_BIN="$(readlink -f "$(command -v claude)")"
RUN_TIMEOUT="${RUN_TIMEOUT:-900}"
mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"
SOURCE="$(cd "$SOURCE" && pwd)"

run_one() {
  local run="$1" status=0 home="$1/home"
  mkdir -p "$home/.claude/agents" "$home/.claude/skills" "$home/.local/bin" "$home/project"
  cp "$SOURCE/agents/tech-watch.md" "$home/.claude/agents/"
  cp -R "$SOURCE/skills/tech-watch" "$home/.claude/skills/"
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  echo '{}' > "$home/.claude/settings.json"
  touch "$home/.claude/.credentials.json" "$home/.local/bin/claude"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  printf '%s\n' "source=$SOURCE" "model=$MODEL" "effort=$EFFORT" > "$run/params"
  timeout "$RUN_TIMEOUT" bwrap --die-with-parent --ro-bind / / --dev /dev --proc /proc \
    --tmpfs /tmp --bind "$home" "$HOME" \
    --ro-bind "$CLAUDE_BIN" "$HOME/.local/bin/claude" \
    --ro-bind "$HOME/.claude/.credentials.json" "$HOME/.claude/.credentials.json" \
    --unsetenv CLAUDE_CONFIG_DIR --unsetenv TECH_WATCH_MCP_TOKEN \
    --chdir "$HOME/project" \
    "$HOME/.local/bin/claude" -p "$PROMPT" --model "$MODEL" --effort "$EFFORT" \
    --allowedTools "Skill,Agent,WebSearch,WebFetch,mcp__tech-watch,Read,Write,Edit" \
    --output-format stream-json --verbose \
    < /dev/null > "$run/transcript.jsonl" 2> "$run/stderr.log" || status=$?
  if [ "$status" -eq 0 ]; then touch "$run/done"; else echo "$status" > "$run/failed"; fi
  echo "<<< $ARM/$(basename "$run") (exit $status)"
}

# Refuse a stale directory before launching anything.
TODO=()
for REP in $(seq 1 "$REPS"); do
  RUN="$WS/$ARM/server-absent-r$REP"
  if [ -e "$RUN/done" ]; then
    echo "skip $ARM/server-absent-r$REP (done)"
  elif [ -e "$RUN" ]; then
    echo "stale run directory, move it away by hand first: $RUN" >&2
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
