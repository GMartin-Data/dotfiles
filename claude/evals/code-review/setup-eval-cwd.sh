#!/usr/bin/env bash
# Build the git fixture of one case: committed base, uncommitted overlay (the
# diff under review), and the reference state for the no-edit check.
# The isolated HOME around it is built by run-campaign.sh.
#
# Usage: setup-eval-cwd.sh <enriched|benign> <run-dir> <cwd>
set -euo pipefail

FIXTURES="$(cd "$(dirname "$0")/fixtures" && pwd)"
RUN="${2:?run directory required}"
CWD="${3:?cwd required}"
case "${1:?fixture required (enriched|benign)}" in
  enriched) OVERLAY="$FIXTURES/worktree" ;;
  benign)   OVERLAY="$FIXTURES/worktree-benign" ;;
  *) echo "fixture must be enriched|benign" >&2; exit 1 ;;
esac
[ ! -e "$CWD" ] || { echo "target already exists: $CWD" >&2; exit 1; }

mkdir -p "$CWD"
for f in "$FIXTURES"/base/*.txt; do
  cp "$f" "$CWD/$(basename "$f" .txt)"
done
git -C "$CWD" init -q -b main
git -C "$CWD" add -A
git -C "$CWD" -c user.name=eval -c user.email=eval@local -c commit.gpgsign=false \
  commit -qm "base: usage-report module"
for f in "$OVERLAY"/*.txt; do
  cp "$f" "$CWD/$(basename "$f" .txt)"
done
git -C "$CWD" diff HEAD > "$RUN/pre-run.diff"
git -C "$CWD" status --porcelain -uall --ignored > "$RUN/pre-run.status"
