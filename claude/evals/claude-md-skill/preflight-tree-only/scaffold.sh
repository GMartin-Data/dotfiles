#!/usr/bin/env bash
# Existing project with neither .cruft.json nor PRD.md: only its directories.
set -euo pipefail

mkdir -p "$PWD/src/log_tail" "$PWD/tests" "$PWD/docs"
: > "$PWD/src/log_tail/__init__.py"
: > "$PWD/tests/__init__.py"
cat > "$PWD/docs/usage.md" <<'EOF'
# Usage

`log-tail <file>` prints the last lines of a log file and follows it.
EOF
