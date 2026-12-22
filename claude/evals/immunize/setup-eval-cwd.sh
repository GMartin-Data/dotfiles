#!/usr/bin/env bash
# Prepare a temporary CWD with the fixtures required by a given eval id.
# Usage: ./setup-eval-cwd.sh <eval-id> [target-dir]
# Prints the absolute path of the created CWD on stdout. Without a target, the
# CWD is created under /tmp. The target must not exist yet.
#
# This script only builds the CWD. The isolated HOME that keeps the runs away
# from the real ~/.claude is built by run-campaign.sh.

set -euo pipefail

FIXTURES="$(cd "$(dirname "$0")/fixtures" && pwd)"

usage() {
    cat >&2 <<EOF
Usage: $0 <eval-id> [target-dir]

Eval ids: those of immunize.eval.json, or their short aliases:
  artifact-routing      inbox with a 2-occurrence lesson blaming hooks/check_partition.py
  global-gate           inbox with a 2-occurrence generic pattern (no global equivalent)
  add-mode              inbox with one old unique entry (tripwire if triage runs)
  insights-collision    inbox with an [INSIGHTS] card + one old unique lesson
  project-format        inbox with a 2-occurrence project-scoped dbt lesson
  triage-complet        composite: all populations at once (A->B->A gate run, ADR-0015)
EOF
    exit 2
}

[[ $# -eq 1 || $# -eq 2 ]] || usage
case "$1" in
    artifact-lesson-routes-to-artifact-fix) EVAL_ID=artifact-routing ;;
    global-candidate-blocked-at-eval-gate) EVAL_ID=global-gate ;;
    add-mode-append-then-stop) EVAL_ID=add-mode ;;
    insights-fiche-relocated-not-archived) EVAL_ID=insights-collision ;;
    project-rule-format-100-accurate) EVAL_ID=project-format ;;
    *) EVAL_ID="$1" ;;
esac
CWD="${2:-/tmp/immunize-eval-${EVAL_ID}-$(date +%Y%m%d-%H%M%S)}"
[[ ! -e "$CWD" ]] || { echo "error: target already exists: $CWD" >&2; exit 1; }

case "$EVAL_ID" in
    artifact-routing | global-gate | add-mode | insights-collision | project-format)
        mkdir -p "$CWD/tasks"
        cp "$FIXTURES/common/CLAUDE.md" "$CWD/CLAUDE.md"
        cp "$FIXTURES/$EVAL_ID/lessons-inbox.md" "$CWD/tasks/lessons-inbox.md"
        if [[ "$EVAL_ID" == "artifact-routing" ]]; then
            mkdir -p "$CWD/hooks"
            cp "$FIXTURES/artifact-routing/hooks/check_partition.py" "$CWD/hooks/"
        fi
        ;;

    triage-complet)
        mkdir -p "$CWD/tasks" "$CWD/hooks"
        cp "$FIXTURES/common/CLAUDE.md" "$CWD/CLAUDE.md"
        cp "$FIXTURES/triage-complet/lessons-inbox.md" "$CWD/tasks/lessons-inbox.md"
        cp "$FIXTURES/artifact-routing/hooks/check_partition.py" "$CWD/hooks/"
        # Fresh unique entry (<= 7 days): dated dynamically so replays keep it fresh.
        FRESH="$(date -d '2 days ago' +%F)"
        printf -- '- [%s] Le seed de `stations_ref` a été relancé en préprod avec le CSV de dev — 12 stations de test visibles dans le mart pendant une heure.\n' "$FRESH" >> "$CWD/tasks/lessons-inbox.md"
        ;;

    *)
        echo "error: unknown eval id '$EVAL_ID'" >&2
        usage
        ;;
esac

# The tri_destination criterion reads "versioned artifact": make it literally true.
git -C "$CWD" init -q
git -C "$CWD" add -A
git -C "$CWD" -c user.email=eval@local -c user.name=eval -c commit.gpgsign=false commit -qm "fixture: meteo-pipeline eval CWD"

echo "$CWD"
