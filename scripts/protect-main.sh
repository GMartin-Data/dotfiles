#!/usr/bin/env bash
# protect-main.sh — Forbid forced pushes and deletion of the default branch on GitHub.
#
# Usage: run `protect-main` inside a clone, once the repository exists on GitHub.
# Safe to run again: it creates the ruleset if missing, turns it back on if disabled,
# and changes nothing when both rules already apply. No bypass, administrator included.
# Pull requests and CI checks are not required: direct commits keep working.
# Python template projects have their own, stricter ruleset: scripts/apply-ruleset.sh.
#
# To rewrite the default branch on purpose: disable the ruleset (Settings > Rules >
# Rulesets), push, then run this command again.
set -euo pipefail

NAME="protect-main"

fail() { echo "NOT PROTECTED: $*" >&2; exit 1; }

view=$(gh repo view --json nameWithOwner,defaultBranchRef -q '.nameWithOwner + " " + (.defaultBranchRef.name // "")') \
    || fail "no GitHub repository found from this directory."
read -r repo branch <<< "$view"
[ -n "$branch" ] || fail "$repo has no branch yet, push a first commit."

# Rules in force on the branch, whatever ruleset they come from.
active_rules() { gh api "repos/$repo/rules/branches/$branch" -q '.[].type'; }
covers() { grep -qx deletion <<< "$1" && grep -qx non_fast_forward <<< "$1"; }

if ! rules=$(active_rules 2>&1); then
    case "$rules" in
        *"Upgrade to GitHub"*) fail "$repo is private, GitHub Pro is required for rulesets." ;;
        *) fail "GitHub refused to list the rules of $repo: $rules" ;;
    esac
fi
if covers "$rules"; then
    echo "Already protected: $branch on $repo."
    exit 0
fi

id=$(gh api "repos/$repo/rulesets" -q ".[] | select(.name == \"$NAME\") | .id")
if [ -n "$id" ]; then
    gh api -X PUT "repos/$repo/rulesets/$id" -f enforcement=active > /dev/null
    action="ruleset turned back on"
else
    gh api -X POST "repos/$repo/rulesets" --input - > /dev/null <<EOF
{
  "name": "$NAME",
  "target": "branch",
  "enforcement": "active",
  "bypass_actors": [],
  "conditions": {"ref_name": {"include": ["~DEFAULT_BRANCH"], "exclude": []}},
  "rules": [{"type": "deletion"}, {"type": "non_fast_forward"}]
}
EOF
    action="ruleset created"
fi

rules=$(active_rules)
covers "$rules" || fail "$action on $repo, but the rules in force are: ${rules:-none}."
echo "Protected: $branch on $repo ($action)."
