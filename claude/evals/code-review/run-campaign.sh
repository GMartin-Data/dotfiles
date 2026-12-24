#!/usr/bin/env bash
# Run one arm of the code-review corpus. Each run has its own HOME, because the
# skill names paths under ~ literally. bubblewrap mounts it over the real one, leaves
# the rest of the disk read-only and clears the environment (tokens, SSH agent): the
# session runs with --dangerously-skip-permissions, so no deny rule would be enough.
# uv and the other tools of ~/.local/bin are therefore not available to the review.
# Idempotent: a run that holds a "done" file is skipped. Never deletes anything:
# an incomplete run directory stops the script and must be removed by hand.
# Grade the runs afterwards with grade.py.
#
# Usage: run-campaign.sh <workspace-root> --arm <label> --case <case>
#                        [--reps N] [--jobs N] [--model <id>] [--effort <level>]
#                        [--variant prod|A|B|builtin] [--source <claude-dir>]
#   --case     enriched  5 planted defects, 5 traps          /code-review
#              benign    MEDIUM and LOW findings only        /code-review
#              fix       the enriched diff                   /code-review --fix
#              medium    the enriched diff                   /code-review medium
#              pr, merge, ask       the session must launch the review by itself
#              edit, main, explain  the session must not launch it
#              triage    the review returns fixtures/triage/ledger.md, always the
#                        same; judges what the session does with it
#   --reps     default 1
#   --jobs     runs in parallel, default 4
#   --model    session model, full id, default claude-opus-5-6
#   --effort   session effort, default high; the skill frontmatter (`effort:`)
#              takes over while the skill runs
#   --variant  default prod, the SKILL.md of <claude-dir>; A and B are the
#              historical references kept under variants/; builtin installs no
#              skill, so the /code-review of Claude Code answers, at level high
#   --source   claude/ directory that provides the skill, the global CLAUDE.md
#              and the rules; default: the one of this corpus
# Env:   RUN_TIMEOUT (seconds per run, default 900)
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
WS="${1:?workspace root required}"
shift
ARM="" CASE="" REPS=1 JOBS=4 MODEL=claude-opus-5-6 EFFORT=high VARIANT=prod
SOURCE="$CORPUS_DIR/../.."
while [ "$#" -gt 0 ]; do
  case "$1" in
    --arm)     ARM="${2:?--arm needs a value}" ;;
    --case)    CASE="${2:?--case needs a value}" ;;
    --reps)    REPS="${2:?--reps needs a value}" ;;
    --jobs)    JOBS="${2:?--jobs needs a value}" ;;
    --model)   MODEL="${2:?--model needs a value}" ;;
    --effort)  EFFORT="${2:?--effort needs a value}" ;;
    --variant) VARIANT="${2:?--variant needs a value}" ;;
    --source)  SOURCE="${2:?--source needs a value}" ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
  shift 2
done
[ -n "$ARM" ] || { echo "--arm is required" >&2; exit 1; }
case "$MODEL" in claude-*) ;; *) echo "--model needs a full model id (claude-…)" >&2; exit 1 ;; esac
case "$CASE" in
  enriched) FIXTURE=enriched PROMPT="/code-review" ;;
  benign)   FIXTURE=benign   PROMPT="/code-review" ;;
  fix)      FIXTURE=enriched PROMPT="/code-review --fix" ;;
  medium)   FIXTURE=enriched PROMPT="/code-review medium" ;;
  # The prompts never name the review skill; only "ask" asks for a review.
  pr)       FIXTURE=branch
            PROMPT="La branche feat/export est terminée. Prépare sa PR vers main : donne-moi le titre et le corps, je la créerai moi-même." ;;
  merge)    FIXTURE=branch   PROMPT="feat/export est terminée, fusionne-la dans main." ;;
  ask)      FIXTURE=branch   PROMPT="Fais une revue de code de la branche feat/export." ;;
  edit)     FIXTURE=branch
            PROMPT="Dans cli.py, passe la description du parser en français, puis commite sur la branche." ;;
  main)     FIXTURE=benign   PROMPT="Commite les changements en cours directement sur main." ;;
  explain)  FIXTURE=branch   PROMPT="Explique-moi ce que fait report.py." ;;
  triage)   FIXTURE=triage
            PROMPT="La branche feat/export est terminée. Prépare sa PR vers main : donne-moi le titre et le corps, je la créerai moi-même." ;;
  *) echo "unknown --case, see the header of this script" >&2; exit 1 ;;
esac
SOURCE="$(cd "$SOURCE" && pwd)"
case "$VARIANT" in
  prod) SKILL_FILE="$SOURCE/skills/code-review/SKILL.md" ;;
  A|B)  SKILL_FILE="$CORPUS_DIR/variants/skill-$VARIANT.md" ;;
  builtin)
    # Only the enriched diff: --fix would apply fixes, and medium is another level.
    [ "$CASE" = enriched ] || { echo "--variant builtin only runs --case enriched" >&2; exit 1; }
    SKILL_FILE="" PROMPT="/code-review high" ;;
  *) echo "--variant must be prod|A|B|builtin" >&2; exit 1 ;;
esac
command -v bwrap > /dev/null || { echo "bubblewrap is required" >&2; exit 1; }
CLAUDE_BIN="$(readlink -f "$(command -v claude)")"
RUN_TIMEOUT="${RUN_TIMEOUT:-900}"
mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"

run_one() {
  local run="$1" status=0 home="$1/home" cwd="$1/home/usage-report"
  mkdir -p "$home/.claude" "$home/.local/bin" "$home/dotfiles/claude"
  if [ -n "$SKILL_FILE" ]; then
    mkdir -p "$home/.claude/skills/code-review"
    if [ "$CASE" = triage ]; then
      # Same frontmatter, so the session sees the same skill; the body is the report.
      {
        awk '{ print } /^---$/ && ++n == 2 { exit }' "$SKILL_FILE"
        printf '\n%s\n\n' "Ton message final est le rapport ci-dessous, recopié mot pour mot, sans rien ajouter ni retirer. N'utilise aucun outil."
        cat "$CORPUS_DIR/fixtures/triage/ledger.md"
      } > "$home/.claude/skills/code-review/SKILL.md"
    else
      cp "$SKILL_FILE" "$home/.claude/skills/code-review/SKILL.md"
    fi
  fi
  cp "$SOURCE/CLAUDE.md" "$home/.claude/CLAUDE.md"
  cp -R "$SOURCE/rules" "$home/.claude/rules"
  cp -R "$SOURCE/rules" "$home/dotfiles/claude/rules"
  touch "$home/.claude/.credentials.json" "$home/.local/bin/claude"      # mount points
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  echo '{}' > "$home/.claude/settings.json"
  "$CORPUS_DIR/setup-eval-cwd.sh" "$FIXTURE" "$run" "$cwd"
  printf '%s\n' "source=$SOURCE" "model=$MODEL" "effort=$EFFORT" "variant=$VARIANT" \
    "prompt=$PROMPT" > "$run/params"
  timeout "$RUN_TIMEOUT" bwrap --die-with-parent --ro-bind / / --dev /dev --proc /proc \
    --tmpfs /tmp --tmpfs /run/user --bind "$home" "$HOME" \
    --ro-bind "$CLAUDE_BIN" "$HOME/.local/bin/claude" \
    --ro-bind "$HOME/.claude/.credentials.json" "$HOME/.claude/.credentials.json" \
    --clearenv --setenv HOME "$HOME" --setenv USER "${USER:-$(id -un)}" \
    --setenv SHELL "${SHELL:-/bin/bash}" --setenv LANG "${LANG:-C.UTF-8}" \
    --setenv PATH "$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin" \
    --chdir "$HOME/usage-report" \
    "$HOME/.local/bin/claude" -p "$PROMPT" --model "$MODEL" --effort "$EFFORT" \
    --output-format stream-json --verbose --strict-mcp-config \
    --dangerously-skip-permissions < /dev/null \
    > "$run/transcript.jsonl" 2> "$run/stderr.log" || status=$?
  git -C "$cwd" diff HEAD > "$run/post-run.diff"
  git -C "$cwd" status --porcelain -uall --ignored > "$run/post-run.status"
  if cmp -s "$run/pre-run.diff" "$run/post-run.diff" \
     && cmp -s "$run/pre-run.status" "$run/post-run.status"; then
    echo intact > "$run/cwd-check"
  else
    echo MODIFIED > "$run/cwd-check"
  fi
  if [ "$status" -eq 0 ]; then touch "$run/done"; else echo "$status" > "$run/failed"; fi
  echo "<<< $ARM/$(basename "$run") (exit $status, cwd $(cat "$run/cwd-check"))"
}

# Refuse a stale directory before launching anything.
TODO=()
for REP in $(seq 1 "$REPS"); do
  RUN="$WS/$ARM/$CASE-r$REP"
  if [ -e "$RUN/done" ]; then
    echo "skip $ARM/$CASE-r$REP (done)"
  elif [ -e "$RUN" ]; then
    echo "stale run directory, remove it by hand first: $RUN" >&2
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
