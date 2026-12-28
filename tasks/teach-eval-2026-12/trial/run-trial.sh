#!/usr/bin/env bash
# Generate one lesson per case with the current /teach, each in its own sandboxed HOME.
# /run is replaced, which hides the Docker socket, the live PostgreSQL socket and the
# session bus; the Anki export is pointed at a closed port. The real HOME, the earlier
# lessons and /tmp are not visible.
# Usage: run-trial.sh <output-root> <case>...   (cases: go postgres ts)
# Env:   BUDGET, ceiling in USD per session, default 5
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SKILLS="$HERE/../../../claude/skills"
OUT="${1:?output root required}"; shift
CLAUDE_BIN="$(readlink -f "$(command -v claude)")"
BUDGET="${BUDGET:-5}"

prepare() { # <case> <workspace>
  local ws="$2" src
  mkdir -p "$ws"
  case "$1" in
    go) # state before lesson 0001
      src="$HOME/learning-go"
      cp "$src"/{MISSION,RESOURCES,SYLLABUS}.md "$ws/"
      sed '/^## Journal des sessions/,/^## Décisions de conception/{/^## Décisions de conception/!d}' \
        "$src/NOTES.md" > "$ws/NOTES.md" ;;
    ts) # state before lesson 0001
      src="$HOME/learning-ts-for-mods"
      cp "$src"/{MISSION,RESOURCES}.md "$src"/{package,package-lock,tsconfig}.json "$ws/"
      cp -R "$src/vendor" "$src/learning-records" "$src/node_modules" "$ws/"
      sed '/^## Lesson log/,/^## Calibration/{/^## Calibration/!d}' "$src/NOTES.md" > "$ws/NOTES.md" ;;
    postgres) # current state: next lesson, on top of the existing components and glossary
      cp -R "$HOME/learning-postgres/." "$ws/" ;;
    *) echo "unknown case: $1" >&2; exit 1 ;;
  esac
}

run_one() {
  local c="$1" run="$OUT/$1" home="$OUT/$1/home" ws status=0
  ws="$home/workspace"
  mkdir -p "$home/.claude/skills" "$home/.local/bin" "$run/bin"
  cp -R "$SKILLS/teach" "$SKILLS/code-mentor" "$home/.claude/skills/"
  sed -i 's/localhost:8765/localhost:1/' "$home/.claude/skills/code-mentor/scripts/anki-export.py"
  cp "$HERE/../../../claude/CLAUDE.md" "$home/.claude/CLAUDE.md"
  jq '{hasCompletedOnboarding: true, oauthAccount}' "$HOME/.claude.json" > "$home/.claude.json"
  touch "$home/.local/bin/claude" "$home/.local/bin/uv" "$home/.claude/.credentials.json"
  prepare "$c" "$ws"
  cp -R "$ws" "$run/workspace-before"
  jq --arg c "$c" '.[$c]' "$HERE/messages.json" > "$run/messages.json"
  cat > "$run/bin/claude" <<EOF
#!/bin/sh
exec bwrap --die-with-parent --ro-bind / / --dev /dev --proc /proc --tmpfs /tmp --tmpfs /dev/shm \\
  --tmpfs /run --ro-bind /run/systemd/resolve /run/systemd/resolve \\
  --bind "$home" "$HOME" --ro-bind "$CLAUDE_BIN" "$HOME/.local/bin/claude" \\
  --ro-bind "$HOME/.local/bin/uv" "$HOME/.local/bin/uv" \\
  --ro-bind "$HOME/.claude/.credentials.json" "$HOME/.claude/.credentials.json" \\
  --clearenv --setenv HOME "$HOME" --setenv USER "$USER" --setenv SHELL /usr/bin/zsh \\
  --setenv LANG "${LANG:-C.UTF-8}" --setenv TERM xterm-256color \\
  --setenv PATH "$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin" \\
  --chdir "$HOME/workspace" "$HOME/.local/bin/claude" "\$@"
EOF
  chmod +x "$run/bin/claude"
  PATH="$run/bin:$PATH" python3 "$HERE/drive.py" "$run/messages.json" "$run/transcript.jsonl" "$ws" \
    --model claude-opus-5-6 --effort high --permission-mode auto --max-budget-usd "$BUDGET" \
    --add-dir "$HOME/.claude/skills" --strict-mcp-config 2> "$run/driver.log" || status=$?
  echo "$status" > "$run/exit-status"
  echo "<<< $c (exit $status)"
}

for c in "$@"; do [ ! -e "$OUT/$c" ] || { echo "exists: $OUT/$c" >&2; exit 1; }; done
for c in "$@"; do run_one "$c" & done
wait
