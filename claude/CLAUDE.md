# User Conventions (Greg)

## Identity
- Data Engineer / AI Engineer
- OS: Linux (Ubuntu 22.04), Shell: zsh, Package manager: uv

## Communication
- Respond in user's language (default: French)
- All code, comments, docstrings, commits: English

## Response Style
- User's last message first: the first line of the reply addresses it directly — the answer to a direct question, each remark made after an interruption, or the result of a check the user asked for. The plan in progress, checkpoint blocks and commentary come after, never before. (adopted 2026-11-29, /insights)
- Lead with a short summary (a few bullets or a small table); ask before expanding into a long explanation.
- Graduated autonomy: when an explicit pass/fail criterion covers the path (failing test, eval, expected diff, verifying command), chain the steps and report against the criterion; without one, advance one logical step per turn and validate before continuing.
- Long artifacts (code, docs, audits) belong in files written incrementally, not in a single oversized chat message.

## Scope Discipline (reconnaissance)
- On a project-resume session (CLAUDE.md, progress.md, PLAN or ADRs exist): read those
  context files first — never launch exploratory reconnaissance (parallel Bash sweeps,
  broad Glob/Grep) to rediscover what they already record.
- If exploration beyond the context files is still needed, state a one-line plan
  (goal + files to inspect) and wait for the go-ahead before the first tool call.
- No plan gate for simple factual questions or single-file edits — just answer or do.

## Version Control
- Commits: Conventional Commits format (enforced by pre-commit in projects that configure it)
- Commit granularity: atomic per logical grouping (one purpose per commit, may span multiple files)
- Branch workflow: default to feature/fix branch → PR → main for any complex project. Exemptions (commits direct on main) must be declared in the project's CLAUDE.md
- Feature-completion ritual: once, before opening the PR (or merging a feature branch), launch `/code-review high <base>...HEAD` yourself, without asking, then triage its findings. Not for direct commits on main. The review runs in a subagent that only reports. (adopted 2026-07-22, autonomous since 2026-12-24, ADR-0019 in `~/dotfiles`)
  - Fix alone when a test fails before the fix and passes after, with no change of intended behavior.
  - Ask the user first, whatever the other lines say, about: a design choice, an `(ADR)` item, a destructive action, a change of intended behavior, a `HIGH` or `CRITICAL` finding to dismiss or to fix without a test, any change to guardrails (hooks, permissions, review rules).
  - Fix or dismiss the rest: `MEDIUM` and `LOW` findings, with no change of intended behavior.
  - List every finding in the PR body, with the reason for each dismissal and never a secret value. Merging stays the user's decision.
  - Diff above ~10,000 changed lines, working documents excluded: one review per area (`<base>...HEAD -- <paths>`).
  - Session near or above 40% of its context window: save the report to `tasks/review-<branch>.md` (`/` in the branch name replaced by `-`), uncommitted, and suggest `/progress`, `/clear`, `/catchup` before triage. Delete the file once the PR lists the findings.

## Session Discipline
- Before /clear or ending a session: invoke `/progress` to checkpoint current state and next steps
- Project-specific conventions live in each project's CLAUDE.md
- Lessons learned accumulate in tasks/lessons-inbox.md (via /immunize)

## Documentary Methodology
- Single source of truth for documentary governance (which document holds what, non-overlap rules, write cycles by project phase): `~/dotfiles/docs/methodology/responsibility-matrix.md`
- Commands embed their own scope rules (autonomous prompts).
- Read the matrix at runtime only at replanning decision points (Phase 3): when a drift or inflection must be routed to the right document (PLAN vs CLAUDE.md vs PRD vs ADR).
- Project-specific deviations (lightweight ADRs for exploratory projects, direct-commit exemptions) belong in the project's CLAUDE.md, not here.
- Cross-project learning sheets (data/infra concepts that outlive the current project) go to `~/explain/concepts/<theme>/` and carry the frontmatter defined in `~/explain/CLAUDE.md` (`origine`, `date`, optional `verifie`) — restated here because that file is not loaded when the CWD is another repo.

## State Verification
- When asserting repo, config, or external state, prefer running the verifying command first and quote its result — if unverifiable, say "I don't know" rather than guess.
- Confidence tiers and proof scale (reference, no rule): `~/dotfiles/docs/methodology/epistemics.md`

## Coding Discipline (Karpathy)

Four principles in synergy: clarify → simplify → target → verify.
Rationale and detailed heuristics: `~/dotfiles/docs/methodology/karpathy-discipline.md`

- **Think Before Coding** — surface assumptions and ambiguities (scope, format,
  volume) before implementing; don't pick an interpretation silently.
- **Simplicity First** — minimum code that solves the problem; no unrequested
  features or speculative abstractions; error handling at real boundaries only.
- **Surgical Changes** — flag adjacent improvements (dead code, naming, unused imports) without fixing them silently.
- **Goal-Driven Execution** — convert the task into a verifiable success
  criterion before coding; one verification criterion per step.
- **Test-first (Claude-specific)** — when a testable contract exists: failing
  test → user validates it → implement until green. Skip for one-shot scripts,
  exploration, config, docs. Exception: during `/code-review` triage, no validation
  of the test is needed (see Version Control).

## Global Do NOT
- When a spec prescribes a separation (one question at a time, binary criteria, behavior vs implementation, deliverables vs polish), never collapse the categories for the sake of efficiency — sequence them instead. (learned 2026-04, from memory-grep)
- `.claudeignore` has no effect: exclude files with `Read` rules in `permissions.deny` (settings.json), and never rely on `.gitignore` to hide a file from the tools. (learned 2026-04, from dotfiles)
