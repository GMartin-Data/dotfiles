#!/usr/bin/env bash
# PostToolUse hook — Ruff linting feedback to Claude
set -euo pipefail

FILE_PATH=$(jq -r '.tool_input.file_path // empty')

# Only process Python files. Decide on ruff's exit code, not on its output:
# ruff prints "All checks passed!" on success, so the output is never empty.
if [[ "$FILE_PATH" == *.py ]]; then
    if ! OUTPUT=$(ruff check "$FILE_PATH" 2>&1); then
        echo "$OUTPUT" >&2
        exit 2
    fi
fi

exit 0
