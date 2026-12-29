#!/usr/bin/env bash
# Run the whole trial: review, check, score. Each step is replayed once for the jobs that failed.
# Usage: setsid nohup ./run.sh <root> > /dev/null 2>&1 &
set -uo pipefail
cd "$(dirname "$0")" || exit 1
ROOT="${1:?root required}"
exec >> "$ROOT/fresh.log" 2>&1
for step in review review verify verify score; do python3 -B fresh_reader.py "$ROOT" "$step"; done
echo "=== trial finished $(date '+%F %T')"
