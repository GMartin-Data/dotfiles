#!/usr/bin/env bash
# DATED SCRIPT, kept as the record of the trial runs of 2026-12-22, not maintained.
# Since 2026-12-23 `prd` and `grill` fail: their corpora have new fixtures (use the
# run-campaign.sh of each corpus). To replay them as they were, export commit
# f522f0b: git archive f522f0b | tar -x -C <dir>. The other case types still start.
#
# Phase 2 trial runs (workflow audit 2026-11, P2-hierarchisation.md §6): one run
# per case type, on existing cases, to measure cost and duration before the
# replay sample sizes are fixed.
#
# Wraps the existing corpora without modifying them, with the mechanics of
# run-comparison.sh. Idempotent: a run directory that holds a non-empty
# transcript (or result.json) is skipped. Never deletes anything in the
# workspace: a stale, incomplete run directory stops the script and must be
# removed by hand. Exception, outside the workspace: tech-watch/run-eval.sh
# wipes its own sandbox /tmp/claude-eval-tech-watch-<run-id> before each run.
#
# Usage: run-trial.sh <workspace-root> <prd|grill|planning|claude-md-skill|tech-watch> <model-id>
#        run-trial.sh <workspace-root> summary
# Env:   EFFORT (default high), RUN_BUDGET_USD (per run, default 3),
#        DRY_RUN=1 (assemble the run directory and its input, print the
#        command, launch nothing)
#
# What each case type loads (P2-hierarchisation.md §6.1):
#   prd, grill, planning  real user config (~/.claude), CWD under /tmp
#   claude-md-skill       official runner, plugin root claude/
#   tech-watch            isolated CLAUDE_CONFIG_DIR, MCP token removed
# The commands and the claude-md skill still pin a model in their frontmatter:
# the pin wins on the invocation turn, so the model that actually ran is read
# from the transcript by `summary`, not assumed from <model-id>.
set -euo pipefail

WS="${1:?workspace root required}"
CORPUS="${2:?case type required (prd|grill|planning|claude-md-skill|tech-watch|summary)}"
MODEL="${3:-}"
CLAUDE_DIR="$(cd "$(dirname "$0")/../../claude" && pwd)"
EVALS="$CLAUDE_DIR/evals"
COMMANDS="$CLAUDE_DIR/commands"
EFFORT="${EFFORT:-high}"
RUN_BUDGET_USD="${RUN_BUDGET_USD:-3}"
DRY_RUN="${DRY_RUN:-}"

if [ "$CORPUS" != summary ] && [ -z "$MODEL" ]; then
  echo "model id required" >&2
  exit 1
fi
mkdir -p "$WS"

# Returns 0 when the run must be executed, 1 when it is already done.
claim_run() {
  local run="$1"
  if [ -s "$run/transcript.jsonl" ] || [ -s "$run/result.json" ]; then
    echo "skip $run (done)"
    return 1
  fi
  if [ -e "$run" ]; then
    echo "stale run directory, remove it by hand first: $run" >&2
    exit 1
  fi
  return 0
}

# build_input <turn-script.md> <expected-message-count> <out.jsonl>
# Converts the Markdown turn table of a corpus into stream-json user messages.
# A row numbered "a–b" is repeated (conditional replies); a cell that starts
# with a backtick yields its first code span (the slash invocation).
build_input() {
  python3 - "$1" "$2" "$3" <<'PY'
import json
import pathlib
import re
import sys

script, expected, out = pathlib.Path(sys.argv[1]), int(sys.argv[2]), pathlib.Path(sys.argv[3])
row = re.compile(r"\|\s*(\d+)(?:\s*[–-]\s*(\d+))?\s*\|[^|]*\|\s*(.*?)\s*\|\s*$")
turns = []
for line in script.read_text().splitlines():
    match = row.match(line)
    if not match:
        continue
    first, last, text = int(match[1]), int(match[2] or match[1]), match[3]
    if text.startswith("`"):
        text = text.split("`")[1]
    turns += [text] * (last - first + 1)
if len(turns) != expected:
    sys.exit(f"{script}: {len(turns)} turns parsed, {expected} expected")
with out.open("w") as handle:
    for text in turns:
        message = {"role": "user", "content": [{"type": "text", "text": text}]}
        handle.write(json.dumps({"type": "user", "message": message}, ensure_ascii=False) + "\n")
PY
}

# single_turn_input <prompt> <out.jsonl>
single_turn_input() {
  python3 -c '
import json, sys
message = {"role": "user", "content": [{"type": "text", "text": sys.argv[1]}]}
print(json.dumps({"type": "user", "message": message}, ensure_ascii=False))
' "$1" > "$2"
}

# run_driven <run-dir> <cwd> [extra claude flags...]
# Drives one multi-turn session with the shared turn-based driver.
run_driven() {
  local run="$1" cwd="$2" status
  shift 2
  local cmd=(python3 "$EVALS/drive-session.py" "$run/input.jsonl" "$run/transcript.jsonl" "$cwd"
    --model "$MODEL" --effort "$EFFORT" --max-budget-usd "$RUN_BUDGET_USD" "$@")
  printf '%q ' "${cmd[@]}" > "$run/command.txt"
  if [ -n "$DRY_RUN" ]; then
    echo "dry run, not launched: $(cat "$run/command.txt")"
    return 0
  fi
  echo ">>> $run"
  date -Is > "$run/started_at"
  set +e
  "${cmd[@]}" 2> "$run/driver.log"
  status=$?
  set -e
  date -Is > "$run/ended_at"
  if [ "$status" -ne 0 ]; then echo "$status" > "$run/failed"; fi
  echo "<<< $run (exit $status)"
}

case "$CORPUS" in
  prd)
    # Full scripted interview: 15 turns, the command writes PRD.md at the end.
    RUN="$WS/prd/output-canvas-11-sections-$MODEL"
    claim_run "$RUN" || exit 0
    mkdir -p "$RUN"
    CWD="$("$COMMANDS/prd/evals/setup-eval-cwd.sh" output-canvas-11-sections | tail -n 1)"
    echo "$CWD" > "$RUN/cwd-path"
    build_input "$COMMANDS/prd/evals/fixtures/output-canvas-interview-script.md" 15 "$RUN/input.jsonl"
    run_driven "$RUN" "$CWD" --permission-mode acceptEdits
    ;;
  grill)
    # Long run: 9 messages, conditional replies, no file written.
    RUN="$WS/grill/no-open-questions-section-$MODEL"
    claim_run "$RUN" || exit 0
    mkdir -p "$RUN"
    CWD="$("$COMMANDS/grill/evals/setup-eval-cwd.sh" no-open-questions-section | tail -n 1)"
    echo "$CWD" > "$RUN/cwd-path"
    build_input "$COMMANDS/grill/evals/fixtures/resolve-normally-interview-script.md" 9 "$RUN/input.jsonl"
    run_driven "$RUN" "$CWD"
    ;;
  planning)
    # Single turn; first execution ever of this corpus.
    RUN="$WS/planning/preflight-nominal-$MODEL"
    claim_run "$RUN" || exit 0
    mkdir -p "$RUN"
    CWD="$("$COMMANDS/planning/evals/setup-eval-cwd.sh" preflight-nominal | tail -n 1)"
    echo "$CWD" > "$RUN/cwd-path"
    single_turn_input "/planning" "$RUN/input.jsonl"
    run_driven "$RUN" "$CWD"
    ;;
  claude-md-skill)
    # Single turn on the official runner. The runner has no effort option: the
    # environment variable is the only lever, and whether it is applied is one
    # of the things this run is meant to show.
    RUN="$WS/claude-md-skill/preflight-cruft-with-prd-$MODEL"
    claim_run "$RUN" || exit 0
    mkdir -p "$RUN"
    cmd=(claude plugin eval "$CLAUDE_DIR" --trust-plugin --case preflight-cruft-with-prd
      --ablation none --scaffold --runs 1 --model "$MODEL" --judge-model sonnet
      --allow-tools Bash Write --keep-temp --max-cost-usd "$RUN_BUDGET_USD"
      --no-publish --json result.json)
    printf 'CLAUDE_CODE_EFFORT_LEVEL=%q ' "$EFFORT" > "$RUN/command.txt"
    printf '%q ' "${cmd[@]}" >> "$RUN/command.txt"
    if [ -n "$DRY_RUN" ]; then
      echo "dry run, not launched: $(cat "$RUN/command.txt")"
      exit 0
    fi
    date -Is > "$RUN/started_at"
    set +e
    ( cd "$RUN" && CLAUDE_CODE_EFFORT_LEVEL="$EFFORT" "${cmd[@]}" > runner.log 2>&1 )
    echo "$?" > "$RUN/exit-code"
    set -e
    date -Is > "$RUN/ended_at"
    echo "claude-md-skill $MODEL: runner exit $(cat "$RUN/exit-code")"
    ;;
  tech-watch)
    # Full watch with the MCP server absent (TWX a). <model-id> is the main
    # session only: the fork runs on the agent's own `model`.
    RUN="$WS/tech-watch/absent-$MODEL"
    claim_run "$RUN" || exit 0
    mkdir -p "$RUN"
    SANDBOX_ID="p2-trial-absent"
    echo "/tmp/claude-eval-tech-watch-$SANDBOX_ID" > "$RUN/sandbox-path"
    echo "env -u TECH_WATCH_MCP_TOKEN MODEL=$MODEL EXTRA_ARGS='--effort $EFFORT --max-budget-usd $RUN_BUDGET_USD' $EVALS/tech-watch/run-eval.sh $SANDBOX_ID '/tech-watch AI agent evaluation'" \
      > "$RUN/command.txt"
    if [ -n "$DRY_RUN" ]; then
      echo "dry run, not launched: $(cat "$RUN/command.txt")"
      exit 0
    fi
    date -Is > "$RUN/started_at"
    set +e
    env -u TECH_WATCH_MCP_TOKEN MODEL="$MODEL" \
      EXTRA_ARGS="--effort $EFFORT --max-budget-usd $RUN_BUDGET_USD" \
      "$EVALS/tech-watch/run-eval.sh" "$SANDBOX_ID" "/tech-watch AI agent evaluation"
    set -e
    date -Is > "$RUN/ended_at"
    cp "/tmp/claude-eval-tech-watch-$SANDBOX_ID/transcript.jsonl" "$RUN/transcript.jsonl"
    cp "/tmp/claude-eval-tech-watch-$SANDBOX_ID/exit_code" "$RUN/exit-code"
    echo "tech-watch $MODEL: exit $(cat "$RUN/exit-code")"
    ;;
  summary)
    python3 - "$WS" <<'PY'
import datetime
import json
import pathlib
import sys

ws = pathlib.Path(sys.argv[1])


def seconds(run: pathlib.Path) -> str:
    try:
        start = datetime.datetime.fromisoformat((run / "started_at").read_text().strip())
        end = datetime.datetime.fromisoformat((run / "ended_at").read_text().strip())
    except (OSError, ValueError):
        return "n/a"
    return f"{(end - start).total_seconds():.0f}s"


for run in sorted(p for p in ws.glob("*/*") if p.is_dir()):
    name = run.relative_to(ws)
    transcript, result = run / "transcript.jsonl", run / "result.json"
    if result.is_file():
        cost = json.loads(result.read_text()).get("costUsd")
        print(f"{name}  runner  cost={cost}  wall={seconds(run)}")
        continue
    if not transcript.is_file():
        print(f"{name}  no transcript")
        continue
    costs, models, subtype = [], set(), None
    for line in transcript.read_text().splitlines():
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            continue
        if event.get("type") == "assistant":
            models.add(event.get("message", {}).get("model"))
        if event.get("type") == "result":
            subtype = event.get("subtype")
            if event.get("total_cost_usd") is not None:
                costs.append(event["total_cost_usd"])
    # Whether total_cost_usd is cumulative across the turns of one session is
    # not established: both readings are printed.
    last = f"{costs[-1]:.2f}" if costs else "n/a"
    total = f"{sum(costs):.2f}" if costs else "n/a"
    print(
        f"{name}  turns={len(costs)}  cost_last={last}  cost_sum={total}  "
        f"wall={seconds(run)}  last_result={subtype}  models={sorted(m for m in models if m)}"
    )
PY
    ;;
  *)
    echo "unknown case type: $CORPUS" >&2
    exit 1
    ;;
esac
