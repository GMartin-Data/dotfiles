#!/usr/bin/env bash
# PreToolUse hook — Block a `git push` that forces, deletes or mirrors a remote ref.
#
# Blocked forms: --force, --force-with-lease[=…], short groups with f or d
# (-f, -fu, -d), --delete, --mirror, --prune, and the refspecs +ref (forced
# update) and :ref (deletion). git accepts a long option cut short (--delet), so
# every prefix that only a forbidden option can have is blocked too.
#
# Registered WITHOUT an `if:` scope on purpose: `Bash(git push*)` skips the hook
# on `git -C <dir> push` and `git -c <key> push` (seen in real sessions). So the
# hook sees every Bash command and MUST tie the option to an actual `git … push`;
# otherwise it false-positives on `git push && ls -f` or on a commit message that
# mentions --force.
#
# Strategy: split the command on shell separators, join backslash-newlines, and
# set every substitution aside as a segment of its own, so that the tokens after
# it stay with the outer command. Then find every `git` word in a segment (git or
# */git, in any position, so that launchers such as sudo, timeout or `sh -c` are
# covered — fail-closed), skip git's global options to reach the subcommand, and
# inspect ONLY the tokens that follow `push`.
set -euo pipefail

COMMAND=$(jq -r '.tool_input.command // empty')

verdict=$(printf '%s\n' "$COMMAND" | awk '
    function block() { print "BLOCK"; done = 1; while ((getline rest) > 0) {} exit }   # drain stdin: no SIGPIPE upstream
    function clean(t) { gsub(/^[\042\047(]+|[\042\047)]+$/, "", t); return t }
    # Last token of the shell word that starts at token j: a quoted value or an
    # escaped space spans several tokens. A quote that never closes was opened
    # before j (sh -c): the word is then the token alone.
    function word_end(tok, j, n,    k, m, c, q, esc) {
        q = ""
        for (k = j; k <= n; k++) {
            esc = 0
            for (m = 1; m <= length(tok[k]); m++) {
                c = substr(tok[k], m, 1)
                if (c == "\\" && q != "\047") {
                    esc = (m == length(tok[k]))
                    if (substr(tok[k], m + 1, 1) !~ /[\042\047]/) m++     # an escaped quote still quotes, in sh -c
                }
                else if (q == "" && c ~ /[\042\047]/) q = c
                else if (c == q) q = ""
            }
            if (q == "" && !esc) return k
        }
        return j
    }
    function analyze(seg,    n, tok, i, j, k, t, g, f) {
        n = split(seg, tok, /[[:space:]]+/)
        for (i = 1; i <= n; i++) {
            t = clean(tok[i])
            if (t != "git" && t !~ /\/git$/) continue                 # not a git word
            j = i + 1
            while (j <= n) {                                          # git global options
                g = clean(tok[j])
                if (g == "-C" || g == "-c" || g == "--git-dir" || \
                    g == "--work-tree" || g == "--namespace" || \
                    g == "--config-env" || g == "--attr-source") { j = word_end(tok, j + 1, n) + 1; continue }
                if (g ~ /^-/) { j = word_end(tok, j, n) + 1; continue }
                break
            }
            if (j > n || clean(tok[j]) != "push") continue            # another subcommand
            for (k = j + 1; k <= n; k++) {
                f = clean(tok[k])
                if (f == "") continue
                if (f ~ /^--(force|de|m|pru)/) block()   # --delete, --mirror, --prune, whole or cut short
                if (f ~ /^-[A-Za-z0-9]*[fd][A-Za-z0-9]*$/) block()
                if (f ~ /^[+:]/) block()              # +ref, :ref
            }
        }
    }
    # cur[d] is the pending segment at substitution depth d, closer[d] what ends it.
    function flush() { analyze(cur[d]); cur[d] = "" }
    function open(c) { d++; cur[d] = ""; closer[d] = c; parens[d] = 0 }
    function close_sub() { flush(); d--; cur[d] = cur[d] "_" }        # "_" stands for its output
    BEGIN { d = 0; cur[0] = ""; closer[0] = ""; parens[0] = 0 }
    {
        len = length($0)
        for (p = 1; p <= len; p++) {
            c = substr($0, p, 1)
            if (c == "\\") {
                if (p == len) next                                    # continued on the next line
                cur[d] = cur[d] c substr($0, ++p, 1)
            }
            else if (c == "$" && substr($0, p + 1, 1) == "(") { open(")"); p++ }
            else if (c == "`") { if (closer[d] == "`") close_sub(); else open("`") }
            else if (c == ")" && closer[d] == ")" && parens[d] == 0) close_sub()
            else if (c == "&" && (substr($0, p - 1, 1) ~ /[<>]/ || substr($0, p + 1, 1) == ">"))
                cur[d] = cur[d] c                                     # 2>&1, &>log
            else if (c ~ /[;&|]/) flush()
            else {
                if (c == "(") parens[d]++
                if (c == ")" && parens[d] > 0) parens[d]--
                cur[d] = cur[d] c
            }
        }
        flush()
    }
    END { if (!done) for (; d >= 0; d--) flush() }')

if [ "$verdict" = "BLOCK" ]; then
    echo "BLOCKED: a git push that forces, deletes or mirrors a remote ref is not allowed (--force, --force-with-lease, +ref, --delete, :ref, --mirror, --prune). Use a regular push." >&2
    exit 2
fi

exit 0
