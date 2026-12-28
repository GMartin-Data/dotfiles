# Claim verification brief

A lesson written by an AI teacher for one learner (French-speaking data engineer, Ubuntu 22.04, zsh,
uv; comfortable with SQL, Snowflake, Python) was reviewed. Reviewers claim it has defects. Decide,
claim by claim, whether each one is real and how serious it is. Reviewers are sometimes wrong and
often misjudge severity: start from the lesson and the primary source, not from their conclusion.

Root: ~/review. The lesson is under corpus/<code>/, with the files it was delivered with; other lessons
in lessons/ are earlier ones. Claims: claims.json. Scratch space: work/.

## For each claim
1. Read the quoted passage in its context, including what the lesson says just before and after, the
   quiz feedback and the reference sheet. A nuance given elsewhere in the same lesson counts.
2. Redo the proof yourself: run it in the scratch space, or open the primary source. Do not rely on
   the evidence given.
3. Give a verdict: "confirmed", "rejected" (the lesson is right, or this is taste, a missing topic or a
   possible improvement), or "unverifiable".
4. Set the severity from these definitions only:
   - G1: the learner retains something false, or gets stuck.
   - G2: doubts or loses time, without learning anything false.
   - G3: cosmetic.
   A sentence that is literally true but incomplete is not G1 unless a learner applying it would
   reach a wrong conclusion in a plausible case; name that case.
5. If two claims are about the same defect, give the later one "duplicate_of": <id of the first>.

Docker and sudo are not available: use the documentation for those parts. You may start your own
throwaway servers (PostgreSQL 18 binaries: /usr/lib/postgresql/18/bin) on ports above 20000, and must
stop them. Never contact a server you did not start, never run `claude` or call a paid API. Do not edit
the lesson.

## Output
Write ~/review/findings.json: a JSON array with exactly one object per claim, in order:
{"id": 0, "verdict": "confirmed|rejected|unverifiable", "severity": "G1|G2|G3", "class":
 "fait|sortie|ordre|compte|terme|quiz|lien", "duplicate_of": null, "reason": "<French, one or two
 sentences; for a G1, the wrong conclusion the learner would reach>", "proof": "<command and real
 output, or URL and what it says>"}
Validate it with `python3 -m json.tool`. Then reply with the number of claims per verdict only.
