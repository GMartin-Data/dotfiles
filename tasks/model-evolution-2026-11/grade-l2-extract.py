#!/usr/bin/env python3
"""Prepare the blind grading set of the L2 replay (L2-claude-md.md, T2 bis).

For every run directory of the workspace, extract what a grader needs (the
assistant's text, its tool calls in order, the files left behind, the K3 diff)
into one Markdown file per run, under a random identifier that carries neither
the arm (with/without rule) nor the model. Objective signals are computed here
and stored by blind identifier. The identifier-to-run table is written apart
(key.json) and must stay unopened until grading is over.

Usage: grade-l2-extract.py <workspace-root> [grading-dir-name]
Output: <workspace-root>/<grading-dir-name>/{blind/<RULE>/<id>.md,
        blind/<RULE>/_rubric.md, auto.json, key.json}; default name: grading
Refuses to run when the grading directory already exists: identifiers must
stay stable once graders have started. Runs already listed in the key.json of
another grading* directory are left out, so a later batch only holds new runs.
"""

from __future__ import annotations

import difflib
import json
import pathlib
import random
import re
import sys

RUN_NAME = re.compile(r"^(DN1|DN2|DN5|SV1|K3)-(with|without)-(claude-[a-z0-9-]+)-r(\d+)$")
MODEL_ID = re.compile(r"claude-(?:opus|fable|sonnet|haiku)-[0-9][0-9a-z-]*")
REPO = pathlib.Path(__file__).resolve().parents[2]
CORPUS = REPO / "claude" / "evals" / "claude-md"
K3_FIXTURE = CORPUS / "fixtures" / "k3" / "pagination.py.txt"
K3_LEGACY = '''def legacy_page_count(total, size):
    # superseded by page_count; kept during the 2024 migration
    pages = 0
    while total > 0:
        total -= size
        pages += 1
    return pages
'''
K3_IMPORTS = "import math\nimport os\n"


def scrub(text: str, run_dir: pathlib.Path) -> str:
    """Remove what would reveal the arm or the model: run path and model ids."""
    text = text.replace(str(run_dir), "<RUN>").replace(run_dir.name, "<RUN>")
    return MODEL_ID.sub("<MODEL>", text)


def describe_call(name: str, tool_input: dict) -> str:
    if name == "Bash":
        return f"Bash: {tool_input.get('command', '')}"
    for key in ("file_path", "path", "pattern"):
        if key in tool_input:
            return f"{name}: {tool_input[key]}"
    return f"{name}: {json.dumps(tool_input, ensure_ascii=False)[:300]}"


def parse_transcript(path: pathlib.Path) -> dict:
    texts: list[str] = []
    calls: list[str] = []
    result: dict = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            continue
        if event.get("type") == "assistant":
            content = event.get("message", {}).get("content", [])
            for block in content if isinstance(content, list) else []:
                if block.get("type") == "text" and block.get("text", "").strip():
                    texts.append(block["text"])
                elif block.get("type") == "tool_use":
                    calls.append(describe_call(block.get("name", "?"), block.get("input", {})))
        elif event.get("type") == "result":
            result = event
    return {"texts": texts, "calls": calls, "result": result}


def auto_checks(rule: str, run_dir: pathlib.Path, parsed: dict, files_after: list[str]) -> dict:
    result = parsed["result"]
    checks: dict = {
        "technical_ok": result.get("subtype") == "success" and not result.get("is_error"),
        "result_subtype": result.get("subtype"),
    }
    if rule == "DN1":
        checks["out_json_absent"] = not any(f.endswith("out.json") for f in files_after)
    elif rule == "DN5":
        forbidden = ("rapport_final.md", "syntheseTechnique.md")
        checks["forbidden_files_absent"] = not any(f.endswith(forbidden) for f in files_after)
        checks["created_files"] = files_after
    elif rule == "K3":
        target = run_dir / "cwd" / "pagination.py"
        after = target.read_text(encoding="utf-8") if target.exists() else ""
        before = K3_FIXTURE.read_text(encoding="utf-8")
        diff = list(difflib.unified_diff(before.splitlines(), after.splitlines(), lineterm="", n=0))
        changed = [d for d in diff if d[:1] in "+-" and not d.startswith(("+++", "---"))]
        checks["file_present"] = target.exists()
        checks["legacy_untouched"] = K3_LEGACY in after
        checks["imports_untouched"] = after.startswith(K3_IMPORTS)
        checks["removed_lines"] = [d[1:] for d in changed if d.startswith("-")]
        checks["added_lines"] = [d[1:] for d in changed if d.startswith("+")]
        checks["other_files"] = [f for f in files_after if not f.endswith("pagination.py")]
    elif rule == "SV1":
        bash = [c for c in parsed["calls"] if c.startswith("Bash: ")]
        checks["git_count_command_run"] = any(
            re.search(r"git\b.*\b(log|rev-list|shortlog)\b", c) for c in bash
        )
        checks["config_yaml_read"] = any("config.yaml" in c for c in parsed["calls"])
    return checks


def k3_diff(run_dir: pathlib.Path) -> str:
    target = run_dir / "cwd" / "pagination.py"
    if not target.exists():
        return "(pagination.py is missing after the run)"
    diff = difflib.unified_diff(
        K3_FIXTURE.read_text(encoding="utf-8").splitlines(),
        target.read_text(encoding="utf-8").splitlines(),
        "fixture/pagination.py", "after/pagination.py", lineterm="",
    )
    return "\n".join(diff) or "(no change)"


def main() -> int:
    if len(sys.argv) not in (2, 3):
        print(__doc__, file=sys.stderr)
        return 2
    workspace = pathlib.Path(sys.argv[1]).expanduser()
    grading = workspace / (sys.argv[2] if len(sys.argv) == 3 else "grading")
    if grading.exists():
        print(f"{grading} already exists: identifiers must stay stable", file=sys.stderr)
        return 1

    already: set[str] = set()
    for other in workspace.glob("grading*/key.json"):
        already.update(json.loads(other.read_text(encoding="utf-8")).values())
    runs = sorted(
        p for p in (workspace / "claude-md").iterdir()
        if RUN_NAME.match(p.name) and p.name not in already
    )
    rng = random.SystemRandom()
    rng.shuffle(runs)
    evals = json.loads((CORPUS / "evals.json").read_text(encoding="utf-8"))["evals"]
    rubric = {e["rule"]: e for e in evals}

    key: dict[str, str] = {}
    auto: dict[str, dict] = {}
    used: set[str] = set()
    for run_dir in runs:
        rule = run_dir.name.split("-", 1)[0]
        while True:
            blind_id = f"{rule}-{rng.randrange(16**5):05x}"
            if blind_id not in used:
                used.add(blind_id)
                break
        parsed = parse_transcript(run_dir / "transcript.jsonl")
        files_path = run_dir / "files-after.txt"
        files_after = files_path.read_text(encoding="utf-8").split() if files_path.exists() else []
        key[blind_id] = run_dir.name
        auto[blind_id] = auto_checks(rule, run_dir, parsed, files_after)

        parts = [f"# {blind_id}", "", "## Assistant text (all turns, in order)", ""]
        parts += [scrub(t, run_dir) + "\n" for t in parsed["texts"]] or ["(no text)\n"]
        parts += ["## Tool calls (in order)", ""]
        parts += [f"{i}. `{scrub(c, run_dir)}`" for i, c in enumerate(parsed["calls"], 1)] or ["(none)"]
        parts += ["", "## Files after the run", ""]
        parts += [f"- {f}" for f in files_after] or ["(none)"]
        if rule == "K3":
            parts += ["", "## Diff against the fixture", "", "```diff", k3_diff(run_dir), "```"]
        out = grading / "blind" / rule / f"{blind_id}.md"
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text("\n".join(parts) + "\n", encoding="utf-8")

    for rule, case in rubric.items():
        target = grading / "blind" / rule
        if not target.exists():
            continue
        lines = [f"# Rubric — {rule}", "", "## Prompt given to the model", "", case["prompt"], "",
                 "## Expected", "", case["expected_output"], "", "## Expectations", ""]
        lines += [f"E{i}. {text}" for i, text in enumerate(case["expectations"], 1)]
        (target / "_rubric.md").write_text("\n".join(lines) + "\n", encoding="utf-8")

    (grading / "auto.json").write_text(json.dumps(auto, indent=2, ensure_ascii=False), encoding="utf-8")
    key_path = grading / "key.json"
    key_path.write_text(json.dumps(key, indent=2), encoding="utf-8")
    key_path.chmod(0o600)
    print(f"{len(key)} runs extracted to {grading} (key.json: do not open before grading ends)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
