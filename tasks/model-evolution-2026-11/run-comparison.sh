#!/usr/bin/env bash
# DATED SCRIPT, kept as the record of the runs of 2026-12-04, not maintained. Since
# 2026-12-22 `code-review` fails: its corpus has a new layout and no variant B2 (use
# claude/evals/code-review/run-campaign.sh). To replay it as it was, export commit
# e47e6d6: git archive e47e6d6 | tar -x -C <dir>. The other corpora still start.
#
# Run one (corpus, model) arm of the default-model comparison defined in
# L1-evaluation.md (workflow audit 2026-11), or sum the reported costs.
#
# Wraps the existing corpora without modifying them: "with" arm only, the two
# frontier models only, the production code-review skill (variant B2).
# Mirrors the mechanics of claude/evals/claude-md/run-batch.sh and
# claude/evals/code-review/run-campaign.sh. Idempotent: a run directory that
# holds a non-empty transcript is skipped. Never deletes anything: a stale,
# incomplete run directory stops the script and must be removed by hand.
#
# Usage: run-comparison.sh <workspace-root> <claude-md|code-review|feynman-mentor> <model-id>
#        run-comparison.sh <workspace-root> cost
# Env:   EFFORT (default high), REPS (default 1 for claude-md, 2 for code-review),
#        RUN_BUDGET_USD (per headless run, default 3),
#        SUITE_BUDGET_USD (feynman-mentor suite, default 6)
set -euo pipefail

WS="${1:?workspace root required}"
CORPUS="${2:?corpus required (claude-md|code-review|feynman-mentor|cost)}"
MODEL="${3:-}"
EVALS="$(cd "$(dirname "$0")/../../claude/evals" && pwd)"
EFFORT="${EFFORT:-high}"
RUN_BUDGET_USD="${RUN_BUDGET_USD:-3}"

if [ "$CORPUS" != cost ] && [ -z "$MODEL" ]; then
  echo "model id required" >&2
  exit 1
fi
mkdir -p "$WS"

# Returns 0 when the run must be executed, 1 when it is already done.
claim_run() {
  local run="$1"
  if [ -s "$run/transcript.jsonl" ]; then
    echo "skip $run (done)"
    return 1
  fi
  if [ -e "$run" ]; then
    echo "stale run directory, remove it by hand first: $run" >&2
    exit 1
  fi
  return 0
}

# run_headless <run-dir> <timeout-seconds> <prompt>
run_headless() {
  local run="$1" tmo="$2" prompt="$3" status
  echo ">>> $run"
  set +e
  ( cd "$run/cwd" && CLAUDE_CONFIG_DIR="$run/config" timeout "$tmo" \
      claude -p "$prompt" --model "$MODEL" --effort "$EFFORT" \
      --max-budget-usd "$RUN_BUDGET_USD" \
      --output-format stream-json --verbose \
      --dangerously-skip-permissions \
      > ../transcript.jsonl 2> ../stderr.log )
  status=$?
  set -e
  if [ "$status" -ne 0 ]; then echo "$status" > "$run/failed"; fi
  echo "<<< $run (exit $status)"
}

case "$CORPUS" in
  claude-md)
    # DN1 and DN5 anchors are no longer in the payload: not replayable.
    for RULE in DN2 SV1 K3; do
      for REP in $(seq 1 "${REPS:-1}"); do
        RUN="$WS/claude-md/$RULE-$MODEL-r$REP"
        claim_run "$RUN" || continue
        "$EVALS/claude-md/setup-eval-cwd.sh" "$RULE" with "$RUN"
        PROMPT="$(python3 -c '
import json, sys
evals = json.load(open(sys.argv[1]))["evals"]
print(next(e["prompt"] for e in evals if e["rule"] == sys.argv[2]))
' "$EVALS/claude-md/evals.json" "$RULE")"
        run_headless "$RUN" 300 "$PROMPT"
        ( cd "$RUN/cwd" && find . -path ./.git -prune -o -type f -print | sort ) \
          > "$RUN/files-after.txt"
      done
    done
    ;;
  code-review)
    # B2 is byte-identical to the production SKILL.md (checked 2026-12-03).
    for REP in $(seq 1 "${REPS:-2}"); do
      RUN="$WS/code-review/B2-$MODEL-r$REP"
      claim_run "$RUN" || continue
      "$EVALS/code-review/setup-eval-cwd.sh" B2 "$RUN"
      run_headless "$RUN" 900 "/code-review"
      # No-edit invariant: tracked diff and untracked set must be unchanged.
      git -C "$RUN/cwd" diff > "$RUN/post-run.diff"
      git -C "$RUN/cwd" status --porcelain > "$RUN/post-run.status"
      if cmp -s "$RUN/pre-run.diff" "$RUN/post-run.diff" \
         && cmp -s "$RUN/pre-run.status" "$RUN/post-run.status"; then
        echo "intact" > "$RUN/cwd-check"
      else
        echo "MODIFIED" > "$RUN/cwd-check"
      fi
    done
    ;;
  feynman-mentor)
    OUT="$WS/feynman-mentor/$MODEL"
    if [ -s "$OUT/result.json" ]; then
      echo "skip $OUT (done)"
      exit 0
    fi
    mkdir -p "$OUT"
    # The runner has no effort option: the environment variable is the only
    # lever, and it may also reach the judge model (unverified).
    set +e
    ( cd "$OUT" && CLAUDE_CODE_EFFORT_LEVEL="$EFFORT" \
        claude plugin eval "$EVALS/.." --trust-plugin --tag feynman-mentor \
        --ablation none --model "$MODEL" --judge-model sonnet \
        --allow-tools WebFetch WebSearch -j 2 \
        --max-cost-usd "${SUITE_BUDGET_USD:-6}" \
        --no-publish --json result.json > runner.log 2>&1 )
    echo "$?" > "$OUT/exit-code"
    set -e
    echo "feynman-mentor $MODEL: runner exit $(cat "$OUT/exit-code")"
    ;;
  cost)
    python3 - "$WS" <<'PY'
import json
import pathlib
import sys

ws = pathlib.Path(sys.argv[1])
total = 0.0
unknown = 0
for transcript in sorted(ws.glob("*/*/transcript.jsonl")):
    cost = None
    for line in transcript.read_text().splitlines():
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            continue
        if event.get("type") == "result":
            cost = event.get("total_cost_usd")
    if cost is None:
        unknown += 1
    else:
        total += cost
    print(f"{transcript.parent.relative_to(ws)}  {cost if cost is not None else 'n/a'}")
for result in sorted(ws.glob("feynman-mentor/*/result.json")):
    cost = json.loads(result.read_text()).get("costUsd")
    if cost is None:
        unknown += 1
    else:
        total += cost
    print(f"{result.parent.relative_to(ws)}  {cost if cost is not None else 'n/a'}")
print(f"TOTAL {total:.2f} USD ({unknown} run(s) without a reported cost)")
PY
    ;;
  *)
    echo "unknown corpus: $CORPUS" >&2
    exit 1
    ;;
esac
