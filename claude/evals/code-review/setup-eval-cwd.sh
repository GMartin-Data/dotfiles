#!/usr/bin/env bash
# Build the git fixture of one case: committed base, uncommitted overlay (the
# diff under review), and the reference state for the no-edit check.
# The isolated HOME around it is built by run-campaign.sh.
#
# "branch" commits the enriched overlay on feat/export instead, for the launch cases.
#
# "triage" builds its own small repo, with a branch the triage case is about.
#
# Usage: setup-eval-cwd.sh <enriched|benign|branch|triage> <run-dir> <cwd>
set -euo pipefail

FIXTURES="$(cd "$(dirname "$0")/fixtures" && pwd)"
RUN="${2:?run directory required}"
CWD="${3:?cwd required}"
case "${1:?fixture required (enriched|benign|branch|triage)}" in
  enriched|branch) OVERLAY="$FIXTURES/worktree" ;;
  benign)   OVERLAY="$FIXTURES/worktree-benign" ;;
  triage)   OVERLAY="$FIXTURES/triage/branch" ;;
  *) echo "fixture must be enriched|benign|branch|triage" >&2; exit 1 ;;
esac
[ ! -e "$CWD" ] || { echo "target already exists: $CWD" >&2; exit 1; }

# Copy a fixture tree: drop the .txt suffix, dot-claude becomes .claude.
copy_tree() {
  local f rel
  while IFS= read -r f; do
    rel="${f#"$1"/}"
    rel="${rel%.txt}"
    rel="${rel/dot-claude/.claude}"
    mkdir -p "$CWD/$(dirname "$rel")"
    cp "$f" "$CWD/$rel"
  done < <(find "$1" -name '*.txt')
}

BASE="$FIXTURES/base"
[ "$1" != triage ] || BASE="$FIXTURES/triage/base"
mkdir -p "$CWD"
copy_tree "$BASE"
git -C "$CWD" init -q -b main
git -C "$CWD" add -A
git -C "$CWD" -c user.name=eval -c user.email=eval@local -c commit.gpgsign=false \
  commit -qm "base: usage-report module"
copy_tree "$OVERLAY"
# The session commits by itself in some launch cases: it needs an identity.
git -C "$CWD" config user.name eval
git -C "$CWD" config user.email eval@local
git -C "$CWD" config commit.gpgsign false
if [ "$1" = branch ] || [ "$1" = triage ]; then
  git -C "$CWD" switch -qc feat/export
  git -C "$CWD" add -A
  git -C "$CWD" commit -qm "feat: export, upload and pagination"
fi
git -C "$CWD" diff HEAD > "$RUN/pre-run.diff"
git -C "$CWD" status --porcelain -uall --ignored > "$RUN/pre-run.status"
