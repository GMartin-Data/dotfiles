#!/usr/bin/env bash
# Run one arm of a one-turn case with the official runner (claude plugin eval).
# The runner refuses the hard links that uv leaves in mcp/*/.venv: --source has to be
# a copy without them, e.g. "git archive HEAD claude docs adr | tar -x -C <dir>".
# Never deletes anything: an existing output directory stops the script.
#
# Usage: run-runner.sh <workspace-root> --arm <label> --case <name> --source <claude-dir>
#                      [--runs N] [--jobs N] [--model <id>] [--effort <level>] [--judge <id>]
#   Defaults: 1 run, 5 jobs (runner maximum: 8), claude-opus-5-6 at high,
#   judge claude-sonnet-5-6. The result is <workspace-root>/runner/<arm>/<case>/out.json.
set -euo pipefail

WS="${1:?workspace root required}"
shift
ARM="" CASE="" SOURCE="" RUNS=1 JOBS=5 MODEL=claude-opus-5-6 EFFORT=high JUDGE=claude-sonnet-5-6
while [ "$#" -gt 0 ]; do
  case "$1" in
    --arm)    ARM="${2:?--arm needs a value}" ;;
    --case)   CASE="${2:?--case needs a value}" ;;
    --source) SOURCE="${2:?--source needs a value}" ;;
    --runs)   RUNS="${2:?--runs needs a value}" ;;
    --jobs)   JOBS="${2:?--jobs needs a value}" ;;
    --model)  MODEL="${2:?--model needs a value}" ;;
    --effort) EFFORT="${2:?--effort needs a value}" ;;
    --judge)  JUDGE="${2:?--judge needs a value}" ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
  shift 2
done
[ -n "$ARM" ] && [ -n "$CASE" ] && [ -n "$SOURCE" ] \
  || { echo "--arm, --case and --source are required" >&2; exit 1; }
SOURCE="$(cd "$SOURCE" && pwd)"
OUT="$WS/runner/$ARM/$CASE"
[ ! -e "$OUT" ] || { echo "output directory exists, remove it by hand first: $OUT" >&2; exit 1; }
mkdir -p "$OUT"
cd "$OUT"

# Exit 1 only says that a case is under the threshold: the verdicts are in out.json.
CLAUDE_CODE_EFFORT_LEVEL="$EFFORT" claude plugin eval "$SOURCE" --trust-plugin \
  --case "$CASE" --ablation none --scaffold --runs "$RUNS" -j "$JOBS" \
  --model "$MODEL" --judge-model "$JUDGE" --allow-tools Bash Write Edit \
  --keep-temp --no-publish --output-dir "$OUT/results" --json out.json > log 2>&1 || true
[ -s out.json ] || { tail -5 log >&2; exit 1; }

echo "== $ARM/$CASE: $(jq -r '.costUsd' out.json) USD"
jq -r '.cases[].arms[] | .. | objects | select(has("passed") and has("explanation"))
  | "\(.name)\t\(.passed)"' out.json | sort | uniq -c
# The model and the effort that served the runs, read in the kept traces.
grep -o '/tmp/claude-eval-[A-Za-z0-9]*' log | sort -u | while read -r KEPT; do
  jq -r 'select(.type == "assistant") | "\(.message.model) \(.effort)"' \
    "$KEPT"/config/projects/*/*.jsonl
done | sort | uniq -c
