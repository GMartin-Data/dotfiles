#!/usr/bin/env bash
# PreToolUse hook — Block recursive rm (-r/-R, --recursive).
#
# Force alone (-f, --force) passes: the constraint is the recursive deletion.
# In Claude's shell stdin is not a terminal, so a bare `rm` already deletes
# without asking; -f only silences the error on a missing file.
#
# Registered WITHOUT an `if:` scope on purpose: `Bash(rm *)` skips the hook on
# `sh -c 'rm ...'`, `find -exec rm ...` and `/bin/rm ...` (seen in real sessions).
# So the hook sees every Bash command and MUST find an actual `rm` before judging
# flags; otherwise it false-positives on cp -r, ls -lr, grep --recursive, etc.
#
# Strategy: read the command as the shell would (quotes, substitutions,
# backslash-newlines, heredocs, comments), split it into simple commands and
# judge the word in COMMAND POSITION: quoted text and file contents are data.
# Behind a launcher (sh -c, sudo, xargs, find -exec, ...) an `rm` in any position
# counts, because launcher options cannot be told apart from the command they
# launch. A command that cannot be read to its end is also scanned that way, line
# by line (fail-closed).
# Out of reach: other ways to delete (find -delete, a script file, Python).
set -euo pipefail

COMMAND=$(jq -r '.tool_input.command // empty')

verdict=$(printf '%s\n' "$COMMAND" | awk '
    function block() { print "BLOCK"; done = 1; while ((getline rest) > 0) {} exit }   # drain stdin: no SIGPIPE upstream
    function clean(t) { gsub(/^[\042\047\\]+|[\042\047]+$/, "", t); return t }
    function base(t) { sub(/^.*\//, "", t); return t }
    function recursive(f) { return f ~ /^--r/ || f ~ /^-[A-Za-z]*[rR][A-Za-z]*$/ }
    # An rm in any position, up to the next separator; `git rm` is not rm.
    function loose(text,    n, part, i, m, tok, j, t, rm) {
        gsub(/[0-9]*[<>]&[0-9-]*|&>/, " ", text)                       # 2>&1 separates nothing
        n = split(text, part, /[;&|()`\n]+/)
        for (i = 1; i <= n; i++) {
            rm = 0
            m = split(part[i], tok, /[[:space:]]+/)
            for (j = 1; j <= m; j++) {
                t = clean(tok[j])
                if (rm && recursive(t)) block()
                if (!rm && base(t) == "git") break
                if (base(t) == "rm") rm = 1
            }
        }
    }
    function analyze(seg,    n, tok, i, j, t, b, tail) {
        n = split(seg, tok, /[[:space:]]+/)
        for (i = 1; i <= n; i++) {
            t = clean(tok[i])
            if (t == "" || t in KEYWORDS) continue
            if (t == "_" || t ~ /^\$/) continue                       # may expand to nothing: $SUDO rm
            if (t ~ /^[A-Za-z_][A-Za-z0-9_]*=/) continue              # VAR=val
            if (t ~ /^[0-9&]*[<>]+&?$/) { i++; continue }             # bare operator: next token is its target
            if (t ~ /^[0-9&]*[<>]/) continue                          # 2>&1, >log
            b = base(t)
            if (b == "rm") {
                for (j = i + 1; j <= n; j++) if (recursive(clean(tok[j]))) block()
                return
            }
            if (b == "find") {
                while (i <= n && clean(tok[i]) !~ /^-(exec|ok)/) i++
            }
            else if (!(b in LAUNCHERS)) return                        # ordinary command: arguments are data
            tail = ""
            for (j = i; j <= n; j++) {
                tail = tail " " tok[j]
                if (base(clean(tok[j])) in SHELLS) shell = 1
            }
            loose(tail)
            return
        }
    }
    # cur[d] is the pending segment at substitution depth d, q[d] its open quote,
    # closer[d] what ends the substitution, parens[d] its open groups.
    function flush() { analyze(cur[d]); cur[d] = "" }
    function open(c) { d++; cur[d] = ""; q[d] = ""; closer[d] = c; parens[d] = 0 }
    function close_sub() { flush(); d--; cur[d] = cur[d] "_" }        # "_" stands for its output
    function heredoc(text,    w) {
        if (!match(text, /^<<-?[[:space:]]*[\042\047\\]?[A-Za-z_][A-Za-z0-9_]*/)) return
        w = substr(text, RSTART, RLENGTH); sub(/^<<-?[[:space:]]*/, "", w)
        raw[++last] = (w ~ /^[\042\047\\]/)
        sub(/^[\042\047\\]/, "", w); delim[last] = w
    }
    BEGIN {
        n = split("sh bash zsh dash ksh ssh", l, " ")
        for (k = 1; k <= n; k++) { SHELLS[l[k]] = 1; LAUNCHERS[l[k]] = 1 }
        n = split("eval exec command builtin sudo doas env nice nohup timeout time " \
                  "stdbuf setsid watch xargs parallel busybox docker", l, " ")
        for (k = 1; k <= n; k++) LAUNCHERS[l[k]] = 1
        n = split("if then else elif do while until ! {", l, " ")
        for (k = 1; k <= n; k++) KEYWORDS[l[k]] = 1
        d = 0; cur[0] = ""; q[0] = ""; closer[0] = ""; parens[0] = 0
        first = 1; last = 0
    }
    { lines[NR] = $0 }
    first <= last {                                                   # heredoc body
        t = $0; gsub(/^[[:space:]]+|[[:space:]]+$/, "", t)
        if (t == delim[first]) { first++; next }
        if (shell) loose($0)
        else if (!raw[first] && match($0, /\$\(|`/)) loose(substr($0, RSTART + 1))   # still expanded
        next
    }
    {
        len = length($0); shell = 0; prev = " "
        for (p = 1; p <= len; p++) {
            c = substr($0, p, 1); two = substr($0, p, 2)
            if (q[d] == "\047") { cur[d] = cur[d] c; if (c == "\047") q[d] = "" }
            else if (q[d] == "$") {                                   # $\047...\047: a backslash escapes
                cur[d] = cur[d] c
                if (c == "\\") cur[d] = cur[d] substr($0, ++p, 1)
                else if (c == "\047") q[d] = ""
            }
            else if (c == "\\") {
                if (p == len) next                                    # continued on the next line
                cur[d] = cur[d] (q[d] == "" ? "" : c) substr($0, ++p, 1)
            }
            else if (two == "$(") { open(")"); p++; c = " " }
            else if (c == "`") { if (closer[d] == "`") close_sub(); else { open("`"); c = " " } }
            else if (c == "\042") { q[d] = (q[d] == "" ? c : ""); cur[d] = cur[d] c }
            else if (q[d] != "") cur[d] = cur[d] c
            else if (c == "\047") { q[d] = c; cur[d] = cur[d] c }
            else if (two == "$\047") { q[d] = "$"; cur[d] = cur[d] "\047"; p++ }
            else if (c == "#" && prev ~ /[[:space:];&|(]/) break      # comment
            else if (c == ")" && closer[d] == ")" && parens[d] == 0) close_sub()
            else if (c == "(") { flush(); parens[d]++ }
            else if (c == ")") { flush(); if (parens[d] > 0) parens[d]-- }
            else if (c == "&" && (prev ~ /[<>]/ || two == "&>")) cur[d] = cur[d] c   # 2>&1, &>log
            else if (c ~ /[;&|]/) flush()
            else if (substr($0, p, 3) == "<<<") { cur[d] = cur[d] " < "; p += 2 }
            else {
                if (two == "<<") { heredoc(substr($0, p)); cur[d] = cur[d] c; c = substr($0, ++p, 1) }
                cur[d] = cur[d] c
            }
            prev = c
        }
        if (q[d] != "") { cur[d] = cur[d] "\n"; next }                # quoted text goes on
        flush()
        if (first <= last)                                            # `bash -c "$(cat <<EOF`
            for (k = 0; k < d; k++) {
                n = split(cur[k], w, /[[:space:]]+/)
                for (j = 1; j <= n; j++) if (base(clean(w[j])) in SHELLS || w[j] == "eval") shell = 1
            }
    }
    END {
        if (done) exit
        if (d > 0 || q[0] != "" || first <= last)                     # never closed: misread somewhere
            for (k = 1; k <= NR; k++) loose(lines[k])
        for (; d >= 0; d--) flush()
    }')

if [ "$verdict" = "BLOCK" ]; then
    echo "BLOCKED: recursive rm is not allowed. Delete files with explicit paths (rm, rm -f), then rmdir the empty directory." >&2
    exit 2
fi

exit 0
