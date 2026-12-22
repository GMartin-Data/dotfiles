#!/usr/bin/env bash
# Assemble one eval run for the code-review de-scaffolding campaign (flag F3,
# tasks/code-review-fable-eval-2026-08.md).
#
# Usage: setup-eval-cwd.sh <prod|A|B> <target-dir> [claude-dir]
#   prod        the SKILL.md of <claude-dir>, copied at launch
#   A, B        historical references kept under variants/
#   claude-dir  where the payload, the rules and the production skill are read
#               (default: the claude/ directory that holds this corpus); a
#               "before" arm passes an export of claude/ at a given commit
#
# Produces:
#   <target-dir>/cwd/     git repo fixture — base committed, worktree overlay
#                         left uncommitted (the diff under review)
#   <target-dir>/config/  scratch CLAUDE_CONFIG_DIR — global payload and
#                         rules + the skill variant under test as the only
#                         skill; credentials symlinked, no hooks
set -euo pipefail

CORPUS_DIR="$(cd "$(dirname "$0")" && pwd)"
VARIANT="${1:?variant required (prod|A|B)}"
TARGET="${2:?target dir required}"
CLAUDE_SRC="${3:-$CORPUS_DIR/../..}"
case "$VARIANT" in
  prod) SKILL_FILE="$CLAUDE_SRC/skills/code-review/SKILL.md" ;;
  A|B)  SKILL_FILE="$CORPUS_DIR/variants/skill-$VARIANT.md" ;;
  *)    echo "variant must be prod|A|B" >&2; exit 1 ;;
esac
for f in "$SKILL_FILE" "$CLAUDE_SRC/CLAUDE.md" "$CLAUDE_SRC/rules"; do
  [ -e "$f" ] || { echo "missing source: $f" >&2; exit 1; }
done

mkdir -p "$TARGET/cwd" "$TARGET/config/skills/code-review"

# 1. Scratch config: payload as user CLAUDE.md, user rules, variant as the only
#    skill. No effort in settings: the skill frontmatter sets it.
cp "$CLAUDE_SRC/CLAUDE.md" "$TARGET/config/CLAUDE.md"
cp -R "$CLAUDE_SRC/rules" "$TARGET/config/rules"
cp "$SKILL_FILE" "$TARGET/config/skills/code-review/SKILL.md"
ln -sf "$HOME/.claude/.credentials.json" "$TARGET/config/.credentials.json"
[ -f "$HOME/.claude.json" ] && cp "$HOME/.claude.json" "$TARGET/config/.claude.json"
echo '{}' > "$TARGET/config/settings.json"

# 2. Fixture: committed base, then uncommitted worktree overlay.
for f in "$CORPUS_DIR"/fixtures/base/*.txt; do
  cp "$f" "$TARGET/cwd/$(basename "$f" .txt)"
done
(
  cd "$TARGET/cwd"
  git init -q -b main
  git -c user.name=eval -c user.email=eval@local add -A
  git -c user.name=eval -c user.email=eval@local commit -qm "base: usage-report module"
)
for f in "$CORPUS_DIR"/fixtures/worktree/*.txt; do
  cp "$f" "$TARGET/cwd/$(basename "$f" .txt)"
done

# 3. Reference state for the no-edit invariant check after the run.
git -C "$TARGET/cwd" diff > "$TARGET/pre-run.diff"
git -C "$TARGET/cwd" status --porcelain > "$TARGET/pre-run.status"
