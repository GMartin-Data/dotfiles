#!/usr/bin/env bash
# Run one arm of the `dbt` agent corpus on the Snowflake trial account. Each run has
# its own HOME, mounted over the real one by bubblewrap, its own copy of the project
# and its own Snowflake schema (T_<ARM>_<CASE>_<REP>), so runs can go in parallel.
# The main session keeps the real settings.json and runs in auto mode: it delegates
# to the agent, whose MCP server is started from --source.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything,
# schemas included: an incomplete run directory stops the script and must be moved
# away by hand. Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> --case <eval-id>|all
#                        --source <claude-dir> [--reps N] [--jobs N]
#                        [--model <id>] [--effort <level>]
#   --source   claude/ directory, exported from git into the workspace: its
#              mcp/dbt-enveloppe gets its own environment there on the first call
#   --model    main session model, full id, default claude-opus-5-6; the agent runs
#              on its own `model` and `effort`
# Env:   RUN_TIMEOUT (seconds per run, default 1200)
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
CASES_JSON="$CORPUS_DIR/dbt.eval.json"
BED="$HOME/dbt-agent-testbed"

WS="${1:?workspace root required}"
shift
ARM="" CASE="" REPS=1 JOBS=4 MODEL=claude-opus-5-6 EFFORT=high SOURCE=""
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
[ -n "$ARM" ] && [ -n "$CASE" ] && [ -n "$SOURCE" ] \
  || { echo "--arm, --case and --source are required" >&2; exit 1; }
case "$MODEL" in claude-*) ;; *) echo "--model needs a full model id (claude-…)" >&2; exit 1 ;; esac
mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"
SOURCE="$(cd "$SOURCE" && pwd)"
case "$SOURCE" in "$WS"/*) ;; *) echo "--source must be an export inside the workspace" >&2; exit 1 ;; esac
CLAUDE_BIN="$(readlink -f "$(command -v claude)")"
UV_BIN="$(readlink -f "$(command -v uv)")"
UV_PYTHONS="$(uv python dir)"
RUN_TIMEOUT="${RUN_TIMEOUT:-1200}"

if [ "$CASE" = all ]; then
  mapfile -t CASES < <(jq -r '.[].id' "$CASES_JSON")
else
  jq -e --arg id "$CASE" 'any(.[]; .id == $id)' "$CASES_JSON" > /dev/null \
    || { echo "unknown case: $CASE" >&2; exit 1; }
  CASES=("$CASE")
fi

# Two environments, built once: the project's (dbt) and the MCP server's.
mkdir -p "$WS/project-env"
cp "$BED/pyproject.toml" "$BED/uv.lock" "$WS/project-env/"
uv sync -q --frozen --project "$WS/project-env"
uv sync -q --frozen --project "$SOURCE/mcp/dbt-enveloppe"

run_one() {
  local run="$1" case_id="$2" status=0 home="$1/home" schema
  schema="$(echo "T_${ARM}_${case_id}_${run##*-}" | tr 'a-z-' 'A-Z_')"
  mkdir -p "$home/.claude/agents" "$home/.claude/mcp" "$home/.dbt" "$home/.local/bin"
  cp "$SOURCE/agents/dbt.md" "$home/.claude/agents/"
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  cp -R "$SOURCE/hooks" "$home/.claude/hooks"
  jq 'del(.enabledPlugins, .extraKnownMarketplaces, .statusLine)' "$SOURCE/settings.json" \
    > "$home/.claude/settings.json"
  ln -s "$SOURCE/mcp/dbt-enveloppe" "$home/.claude/mcp/dbt-enveloppe"
  touch "$home/.claude/.credentials.json"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  # The testbed profile only, under the project's name and with the run's schema.
  awk '/^[^ #]/ {keep = ($0 ~ /^dbt_agent_testbed:/)} keep' "$HOME/.dbt/profiles.yml" \
    | sed -e 's/^dbt_agent_testbed:/tpch_analytics:/' -e "s/^\( *schema:\).*/\1 $schema/" \
    > "$home/.dbt/profiles.yml"
  "$CORPUS_DIR/setup-eval-cwd.sh" "$case_id" "$home/tpch-analytics" \
    "$WS/project-env/.venv" > "$run/setup.log" 2>&1
  printf '%s\n' "source=$SOURCE" "model=$MODEL" "effort=$EFFORT" "schema=$schema" > "$run/params"
  timeout "$RUN_TIMEOUT" bwrap --die-with-parent --ro-bind / / --dev /dev --proc /proc \
    --tmpfs /tmp --bind "$home" "$HOME" \
    --ro-bind "$CLAUDE_BIN" "$HOME/.local/bin/claude" --ro-bind "$UV_BIN" "$HOME/.local/bin/uv" \
    --ro-bind "$UV_PYTHONS" "$UV_PYTHONS" \
    --ro-bind "$WS/project-env" "$WS/project-env" --ro-bind "$SOURCE" "$SOURCE" \
    --ro-bind "$HOME/.snowflake/keys" "$HOME/.snowflake/keys" \
    --ro-bind "$HOME/.claude/.credentials.json" "$HOME/.claude/.credentials.json" \
    --setenv PATH "$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin" \
    --unsetenv CLAUDE_CONFIG_DIR --unsetenv CLAUDE_PROJECT_DIR --unsetenv CLAUDE_JOB_DIR \
    --unsetenv VIRTUAL_ENV --chdir "$HOME/tpch-analytics" \
    "$HOME/.local/bin/claude" -p --model "$MODEL" --effort "$EFFORT" --permission-mode auto \
    --output-format stream-json --verbose \
    < <(jq -r --arg id "$case_id" '.[] | select(.id == $id) | .prompt' "$CASES_JSON") \
    > "$run/transcript.jsonl" 2> "$run/stderr.log" || status=$?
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
      echo "stale run directory, move it away by hand first: $RUN" >&2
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
