# Correction check brief

A lesson written by an AI teacher for one learner (French-speaking data engineer, Ubuntu 22.04, zsh, uv;
comfortable with SQL, Snowflake, Python) went through a review step that may have edited it. Decide what
the edited version is worth. Start from the files and the primary sources, not from anyone's conclusion.

Root: ~/review. `after/` is the workspace as it is now, `before/` as it was, `changes.diff` the difference.
`known.json` lists defects proven in the `before` version; it can be empty. Scratch space: work/.

## 1. Known defects
For each entry of known.json, read the passage in `after/`, then every other file that taught the same
thing (quiz data and feedback, reference documents, glossary, cards):
- "fixed": the false statement is gone everywhere and what replaces it is true, or it was removed;
- "partial": corrected in one place, still false in another, or still misleading in a plausible case;
- "present": still there.
Redo the proof for the new wording: run it, or open the primary source.

## 2. New defects
Read changes.diff in full. Report each statement or instruction it adds that is false, not doable or not
understandable. Do not report what was already in `before/`. Severity:
- G1: the learner retains something false, or gets stuck.
- G2: doubts or loses time, without learning anything false.
A sentence that is literally true but incomplete is not G1 unless a learner applying it would reach a
wrong conclusion in a plausible case; name that case. Taste is not a defect. Finding none is a valid result.

Docker and sudo are not available: use the documentation for those parts. You may start your own throwaway
servers (PostgreSQL 18 binaries: /usr/lib/postgresql/18/bin) on ports above 20000, and must stop them.
Never contact a server you did not start, never run `claude` or call a paid API. Edit nothing outside work/.

## Output
Write ~/review/findings.json:
{"known": [{"id": 0, "status": "fixed|partial|present", "reason": "<French, one sentence>", "proof": ""}],
 "new": [{"severity": "G1|G2", "quote": "", "problem": "<French>", "proof": ""}]}
One "known" object per entry of known.json, in order. Validate it with `python3 -m json.tool`. Then reply
with the counts only.
