#!/usr/bin/env bash
# backup-home.sh — Encrypted, versioned backup of the home directory, with restic.
#
# Usage: backup-home.sh             back up, then drop the versions past retention
#        backup-home.sh --dry-run   show what would be sent, change nothing
#
# This repository is public: the destination and the password stay outside of it, in
#   ~/.config/restic/home.conf   RESTIC_REPOSITORY=…  and  RESTIC_PASSWORD_FILE=…  (mode 600)
# Keep the password somewhere else than on this machine too: without it, nothing can be
# restored. To restore: load home.conf, then
#   restic snapshots
#   restic restore latest --target <empty folder> --include <absolute path>
set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
CONF="${BACKUP_CONF:-$HOME/.config/restic/home.conf}"

fail() {
    echo "BACKUP FAILED: $*" >&2
    notify-send -u critical "Sauvegarde en échec" "$*" 2> /dev/null || true
    exit 1
}

[ -r "$CONF" ] || fail "$CONF is missing."
set -a
# shellcheck source=/dev/null
. "$CONF"
set +a

args=(
    "$HOME" --one-file-system --tag home
    --exclude-file "$HERE/excludes.txt"
    --exclude-if-present pyvenv.cfg    # Python environments, whatever their name
    --exclude-caches                   # folders that declare themselves as caches
)

if [ "${1:-}" = "--dry-run" ]; then
    exec restic backup --dry-run "${args[@]}"
fi

restic unlock > /dev/null || fail "cannot open the backup repository."    # stale locks only

# 3: the version is saved, but some files could not be read (listed above by restic).
status=0
restic backup "${args[@]}" || status=$?
case "$status" in
    0 | 3) ;;
    *) fail "restic backup stopped with code $status." ;;
esac

restic forget --tag home --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune \
    || fail "the new version is saved, but old ones could not be removed."

[ "$status" -eq 0 ] || fail "the new version is saved, but some files could not be read."
echo "Backup complete."
