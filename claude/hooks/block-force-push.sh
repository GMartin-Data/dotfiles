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
# quotes the command.
#
# Strategy: split the command into simple commands, every substitution being one of
# its own, find every `git` word in each (git or */git, in any position, so that
# launchers such as sudo or timeout are covered — fail-closed), skip git's global
# options to reach the subcommand, and inspect ONLY the tokens that follow `push`.
# The command is read in one or two passes:
#   1. as the shell would: quoted text, comments and heredoc bodies are data;
#   2. without regard to quotes, so that this data is inspected too. Only when it may
#      be run (a word of RUNNERS on the command: `sh -c`, `trap`, `… | bash`), or when
#      pass 1 did not reach the end of the command (fail-closed).
# The reading code is the same as in block-rm-rf.sh: fix both together.
# Out of reach: a push from a script file, a git alias or another language.
set -euo pipefail

COMMAND=$(jq -r '.tool_input.command // empty')

verdict=$(printf '%s\n' "$COMMAND" | awk '
    function block() { print "BLOCK"; exit }
    function clean(t) { gsub(/^[\042\047(]+|[\042\047)]+$/, "", t); return t }
    function base(t) { sub(/^.*\//, "", t); return t }
    # Last token of the shell word that starts at token j: a quoted value or an
    # escaped space spans several tokens. A quote that never closes was opened
    # before j (sh -c): the word is then the token alone. Pass 1 needs none of this.
    function word_end(tok, j, n,    k, m, c, q, esc) {
        if (pass == 1) return j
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
            if (base(t) in RUNNERS) again = 1
            if (base(t) != "git") continue                            # not a git word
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
    # cur[d] is the pending segment at substitution depth d, closer[d] what ends it,
    # parens[d] its open groups, q[d] its open quote, start[d] where that one began.
    function reset() { d = 0; cur[0] = ""; closer[0] = ""; parens[0] = 0; q[0] = "" }
    function flush() { analyze(cur[d]); cur[d] = "" }
    function open(c) { d++; cur[d] = ""; closer[d] = c; parens[d] = 0; q[d] = "" }
    function close_sub() { flush(); d--; cur[d] = cur[d] "_" }        # "_" stands for its output
    function is_redirection(line, p) { return substr(line, p - 1, 1) ~ /[<>]/ || substr(line, p + 1, 1) == ">" }   # 2>&1, &>log

    # Pass 1. A quoted string stays one token: cut at its first blank or separator.
    function quote(c) { q[d] = c; start[d] = length(cur[d]) }
    function unquote(    s) {
        q[d] = ""; s = substr(cur[d], start[d] + 1)
        if (s == "") cur[d] = cur[d] "_"
        else if (match(s, /[[:space:];&|]/)) cur[d] = substr(cur[d], 1, start[d]) substr(s, 1, RSTART - 1) "_"
    }
    function heredoc(text,    w) {
        if (!match(text, /^<<-?[[:space:]]*[\042\047\\]?[A-Za-z_][A-Za-z0-9_]*/)) return
        w = substr(text, RSTART, RLENGTH); sub(/^<<-?[[:space:]]*/, "", w)
        raw[++last] = (w ~ /^[\042\047\\]/)
        sub(/^[\042\047\\]/, "", w); delim[last] = w
    }
    function read_as_shell(line,    len, p, c, two, prev, t) {
        if (first <= last) {                                          # heredoc body
            t = line; gsub(/^[[:space:]]+|[[:space:]]+$/, "", t)
            if (t == delim[first]) first++
            else if (!raw[first] && line ~ /\$\(|`/) again = 1        # still expanded
            return
        }
        len = length(line); prev = " "
        for (p = 1; p <= len; p++) {
            c = substr(line, p, 1); two = substr(line, p, 2)
            if (q[d] == "\047") { if (c == "\047") unquote(); else cur[d] = cur[d] c }
            else if (q[d] == "$") {                                   # $\047...\047: a backslash escapes
                if (c == "\047") unquote()
                else if (c == "\\") cur[d] = cur[d] substr(line, ++p, 1)
                else cur[d] = cur[d] c
            }
            else if (c == "\\") {
                if (p == len) return                                  # continued on the next line
                c = substr(line, ++p, 1)
                cur[d] = cur[d] (c ~ /[[:space:];&|]/ ? "_" : c)
            }
            else if (two == "$(") { open(")"); p++; c = " " }
            else if (c == "`") { if (closer[d] == "`") close_sub(); else { open("`"); c = " " } }
            else if (c == "\042") { if (q[d] == "") quote(c); else unquote() }
            else if (q[d] != "") cur[d] = cur[d] c
            else if (c == "\047") quote(c)
            else if (two == "$\047") { quote("$"); p++ }
            else if (c == "#" && prev ~ /[[:space:];&|(]/) break      # comment
            else if (c == ")" && closer[d] == ")" && parens[d] == 0) close_sub()
            else if (c == "(") { flush(); parens[d]++ }
            else if (c == ")") { flush(); if (parens[d] > 0) parens[d]-- }
            else if (c == "&" && is_redirection(line, p)) cur[d] = cur[d] c
            else if (c ~ /[;&|]/) flush()
            else if (substr(line, p, 3) == "<<<") { cur[d] = cur[d] " < "; p += 2 }
            else {
                if (two == "<<") { heredoc(substr(line, p)); cur[d] = cur[d] c; p++ }
                cur[d] = cur[d] c
            }
            prev = c
        }
        if (q[d] != "") cur[d] = cur[d] "\n"                          # quoted text goes on
        else flush()
    }

    # Pass 2. Quotes are plain characters.
    function read_loosely(line,    len, p, c) {
        len = length(line)
        for (p = 1; p <= len; p++) {
            c = substr(line, p, 1)
            if (c == "\\") {
                if (p == len) return                                  # continued on the next line
                cur[d] = cur[d] c substr(line, ++p, 1)
            }
            else if (c == "$" && substr(line, p + 1, 1) == "(") { open(")"); p++ }
            else if (c == "`") { if (closer[d] == "`") close_sub(); else open("`") }
            else if (c == ")" && closer[d] == ")" && parens[d] == 0) close_sub()
            else if (c == "&" && is_redirection(line, p)) cur[d] = cur[d] c
            else if (c ~ /[;&|]/) flush()
            else {
                if (c == "(") parens[d]++
                if (c == ")" && parens[d] > 0) parens[d]--
                cur[d] = cur[d] c
            }
        }
        flush()
    }
    BEGIN {
        n = split("sh bash zsh dash ksh fish ssh su eval trap xargs parallel watch " \
                  "tmux screen at foreach rebase", l, " ")
        for (k = 1; k <= n; k++) RUNNERS[l[k]] = 1
        again = 0; first = 1; last = 0
    }
    { lines[NR] = $0 }
    END {
        pass = 1; reset()
        for (k = 1; k <= NR; k++) read_as_shell(lines[k])
        if (d > 0 || q[0] != "" || first <= last) again = 1           # never closed: misread somewhere
        for (; d >= 0; d--) flush()
        if (!again) exit
        pass = 2; reset()
        for (k = 1; k <= NR; k++) read_loosely(lines[k])
        for (; d >= 0; d--) flush()
    }')

if [ "$verdict" = "BLOCK" ]; then
    echo "BLOCKED: a git push that forces, deletes or mirrors a remote ref is not allowed (--force, --force-with-lease, +ref, --delete, :ref, --mirror, --prune). Use a regular push." >&2
    echo "If you were not pushing: quoted text is inspected too when the command holds a shell or the like (sh, bash, trap, xargs, ...). Run that part in a separate call, or write the text to a file with the Write tool." >&2
    exit 2
fi

exit 0
