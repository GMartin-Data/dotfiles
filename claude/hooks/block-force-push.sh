#!/usr/bin/env bash
# PreToolUse hook — Block a `git push` that forces, deletes or mirrors a remote ref.
#
# Blocked forms: --force, --force-with-lease[=…], short groups with f or d
# (-f, -fu, -d), --delete, --mirror, and the refspecs +ref (forced update) and
# :ref (deletion).
#
# IMPORTANT: the `if: "Bash(git push*)"` scope in settings.json is best-effort
# and FAIL-OPEN, as for block-rm-rf.sh. So the hook MUST tie the option to an
# actual `git … push`; otherwise it false-positives on `git push && ls -f` or
# on a commit message that mentions --force.
#
# Strategy: split the command on shell separators / substitutions, find every
# `git` word in a segment (git or */git, in any position, so that launchers
# such as sudo, timeout or `sh -c` are covered — fail-closed), skip git's
# global options to reach the subcommand, and inspect ONLY the tokens that
# follow `push`.
set -euo pipefail

COMMAND=$(jq -r '.tool_input.command // empty')

verdict=$(printf '%s\n' "$COMMAND" \
    | sed -E 's/\$\(/\n/g; s/`/\n/g; s/[;&|]+/\n/g' \
    | awk '
    function block() { print "BLOCK"; while ((getline rest) > 0) {} exit }   # drain stdin: no SIGPIPE upstream
    function clean(t) { gsub(/^[\042\047(]+|[\042\047)]+$/, "", t); return t }
    {
        n = split($0, tok, /[[:space:]]+/)
        for (i = 1; i <= n; i++) {
            t = clean(tok[i])
            if (t != "git" && t !~ /\/git$/) continue                 # not a git word
            j = i + 1
            while (j <= n) {                                          # git global options
                g = clean(tok[j])
                if (g == "-C" || g == "-c" || g == "--git-dir" || \
                    g == "--work-tree" || g == "--namespace") { j += 2; continue }
                if (g ~ /^-/) { j++; continue }
                break
            }
            if (j > n || clean(tok[j]) != "push") continue            # another subcommand
            for (k = j + 1; k <= n; k++) {
                f = clean(tok[k])
                if (f == "") continue
                if (f ~ /^--force/ || f == "--delete" || f == "--mirror") block()
                if (f ~ /^-[A-Za-z]*[fd][A-Za-z]*$/) block()
                if (f ~ /^[+:]/) block()              # +ref, :ref
            }
        }
    }')

if [ "$verdict" = "BLOCK" ]; then
    echo "BLOCKED: a git push that forces, deletes or mirrors a remote ref is not allowed (--force, --force-with-lease, +ref, --delete, :ref, --mirror). Use a regular push." >&2
    exit 2
fi

exit 0
