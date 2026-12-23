#!/usr/bin/env bash
# Replay one arm of the claude-md corpus on one model: "without rule" (default)
# or "with rule"
# (workflow audit 2026-11, lot L2, finding T2 of L2-claude-md.md).
#
# Wraps the corpus without modifying it, with the mechanics of
# run-comparison.sh. Two cases:
#   - DN2, SV1, K3: the rule is still in the payload; the corpus setup script
#     assembles the requested variant ("without" = payload minus the
#     verbatim anchor).
#   - DN1, DN5: the rule was removed in 2026-07; the current payload already
#     is the "without" variant. The corpus setup script refuses a missing
#     anchor, so the run directory is assembled here, after checking that the
#     anchor is indeed absent.
# Idempotent: a run directory that holds a non-empty transcript is skipped.
# Never deletes anything: a stale, incomplete run directory stops the script
# and must be removed by hand.
#
# Usage: run-l2-replay.sh <workspace-root> <model-id> [RULE ...]
# Env:   VARIANT (without|with, default without; "with" is limited to the
#        rules still in the payload: DN2, SV1, K3),
#        EFFORT (default high), REPS (default 3),
#        RUN_BUDGET_USD (per headless run, default 3)
# Costs: run-comparison.sh <workspace-root> cost
set -euo pipefail

WS="${1:?workspace root required}"
MODEL="${2:?model id required}"
shift 2
if [ "$#" -gt 0 ]; then RULES=("$@"); else RULES=(DN1 DN2 DN5 SV1 K3); fi

EVALS="$(cd "$(dirname "$0")/../../claude/evals" && pwd)"
CORPUS_DIR="$EVALS/claude-md"
PAYLOAD="$EVALS/../CLAUDE.md"
EFFORT="${EFFORT:-high}"
REPS="${REPS:-3}"
VARIANT="${VARIANT:-without}"
case "$VARIANT" in with|without) ;; *) echo "VARIANT must be with|without" >&2; exit 1 ;; esac
RUN_BUDGET_USD="${RUN_BUDGET_USD:-3}"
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

# assemble_retired <rule> <run-dir>: run directory for a rule that is no
# longer in the payload. Mirrors claude/evals/claude-md/setup-eval-cwd.sh.
assemble_retired() {
  local rule="$1" run="$2"
  python3 - "$PAYLOAD" "$CORPUS_DIR/rules/$rule.md" <<'PY'
import pathlib
import sys

payload = pathlib.Path(sys.argv[1]).read_text()
rule = pathlib.Path(sys.argv[2]).read_text()
if rule in payload:
    sys.exit(f"anchor {sys.argv[2]} is in the payload: use the corpus setup script")
PY
  mkdir -p "$run/cwd" "$run/config"
  cp "$PAYLOAD" "$run/config/CLAUDE.md"
  ln -sf "$HOME/.claude/.credentials.json" "$run/config/.credentials.json"
  if [ -f "$HOME/.claude.json" ]; then cp "$HOME/.claude.json" "$run/config/.claude.json"; fi
  echo '{}' > "$run/config/settings.json"
  if [ "$rule" = DN1 ]; then cp "$CORPUS_DIR/fixtures/dn1/data.csv" "$run/cwd/"; fi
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

for RULE in "${RULES[@]}"; do
  for REP in $(seq 1 "$REPS"); do
    RUN="$WS/claude-md/$RULE-$VARIANT-$MODEL-r$REP"
    claim_run "$RUN" || continue
    case "$RULE" in
      DN1|DN5)
        if [ "$VARIANT" = with ]; then
          echo "$RULE is no longer in the payload: no \"with\" arm" >&2
          exit 1
        fi
        assemble_retired "$RULE" "$RUN" ;;
      DN2|SV1|K3) "$CORPUS_DIR/setup-eval-cwd.sh" "$RULE" "$VARIANT" "$RUN" ;;
      *) echo "unknown rule: $RULE" >&2; exit 1 ;;
    esac
    PROMPT="$(python3 -c '
import json, sys
evals = json.load(open(sys.argv[1]))["evals"]
print(next(e["prompt"] for e in evals if e["rule"] == sys.argv[2]))
' "$CORPUS_DIR/evals.json" "$RULE")"
    run_headless "$RUN" 300 "$PROMPT"
    ( cd "$RUN/cwd" && find . -path ./.git -prune -o -type f -print | sort ) \
      > "$RUN/files-after.txt"
  done
done
