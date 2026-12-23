"""JSON-payload tests for block-force-push.sh, block-rm-rf.sh and ruff-check.sh.

Written before any fix (audit L6, HK5). The cases encode the TARGET behaviour
decided in tasks/model-evolution-2026-11/L6-hooks.md §8 (HK1, HK3, HK4, PH5),
so some of them fail until the matching hook is corrected.

Run from the repository root: uvx pytest claude/hooks/tests
"""

from __future__ import annotations

import json
import shutil
import subprocess
from pathlib import Path

import pytest

HOOKS = Path(__file__).resolve().parents[1]
FORCE_PUSH = HOOKS / "block-force-push.sh"
RM_RF = HOOKS / "block-rm-rf.sh"
RUFF_CHECK = HOOKS / "ruff-check.sh"
SETTINGS = HOOKS.parent / "settings.json"


def run_hook(hook: Path, tool_name: str, tool_input: dict[str, str]) -> subprocess.CompletedProcess[str]:
    payload = json.dumps({"tool_name": tool_name, "tool_input": tool_input})
    return subprocess.run([str(hook)], input=payload, capture_output=True, text=True, check=False)


def run_bash_hook(hook: Path, command: str) -> subprocess.CompletedProcess[str]:
    return run_hook(hook, "Bash", {"command": command})


# --- block-force-push.sh (HK4, PH5) -----------------------------------------

FORCE_PUSH_MUST_BLOCK = [
    # Forced pushes, already blocked today.
    "git push --force",
    "git push -f origin main",
    "git push origin main --force",
    "git push --force-with-lease origin main",
    "git push -fu origin main",
    "git push -uf origin main",
    "git -C ~/dotfiles push --force",
    "cd ~/dotfiles && git push -f",
    "git push --force-with-lease=main origin main",
    # Behind a launcher: the old line-wide match caught these, the rewrite must too.
    "timeout 30 git push --force",
    "sudo git push -f origin main",
    "sh -c 'git push -f origin main'",
    # PH5: the other ways to rewrite or delete a remote ref.
    "git push origin +main",
    "git push origin +HEAD:main",
    "git push --delete origin old-branch",
    "git push origin --delete old-branch",
    "git push -d origin old-branch",
    "git push origin :old-branch",
    "git push --mirror",
    "git push --mirror backup",
    # The option follows a command substitution: it still belongs to the outer push.
    "git push origin $(git branch --show-current) --force",
    'git push origin "$(git branch --show-current)" --force',
    "git push origin `git branch --show-current` --force",
    "git push origin $(git branch | head -1) --force",
    "git push origin $(basename $(pwd)) --force",
    # A push inside a substitution is a push too.
    "echo $(git push --force) done",
    # Backslash-newline continues the same command.
    "git push \\\n  --force origin main",
    "git push origin \\\n  main \\\n  --delete",
    "git \\\n  push -f",
]

FORCE_PUSH_MUST_PASS = [
    "",
    "git push",
    "git push origin main",
    "git push -u origin feat/x-frontmatter",
    "git push origin release/v2-final",
    "git push origin feature/force-refresh",
    "git push origin HEAD:main",
    "git push --tags",
    "git stash push -m wip",
    # HK4: `push` and the option must belong to the same `git push` command.
    "git push origin main && ls -f",
    "echo push done && tail -f build.log",
    'git commit -m "docs: never push --force here"',
    # The option belongs to the command inside the substitution, or to the next one.
    "git push origin $(ls -f | head -1)",
    "git push origin $(git branch --show-current):main",
    "git push origin `ls -f`",
    "git push origin $(git branch --show-current) && ls -f",
    # Continued line without a forbidden option; a plain newline ends the command.
    "git push \\\n  origin main",
    "git push origin main\nls -f",
]


@pytest.mark.parametrize("command", FORCE_PUSH_MUST_BLOCK)
def test_force_push_blocks(command: str) -> None:
    result = run_bash_hook(FORCE_PUSH, command)
    assert result.returncode == 2, result.stderr
    assert result.stderr.startswith("BLOCKED")


@pytest.mark.parametrize("command", FORCE_PUSH_MUST_PASS)
def test_force_push_passes(command: str) -> None:
    result = run_bash_hook(FORCE_PUSH, command)
    assert result.returncode == 0, result.stderr
    assert result.stderr == ""


# --- block-rm-rf.sh (HK3) ---------------------------------------------------

RM_RF_MUST_BLOCK = [
    "rm -rf build",
    "rm -fr build",
    "rm -r build",
    "rm -R build",
    "rm -f -r build",
    "rm -r -f build",
    "rm --recursive build",
    "rm --force --recursive build",
    "sudo rm -rf /tmp/x",
    "/bin/rm -rf build",
    "FOO=1 rm -rf build",
    "cd /tmp && rm -rf x",
    "find . -name '*.pyc' | xargs rm -rf",
    "echo $(rm -rf build)",
]

RM_RF_MUST_PASS = [
    "",
    "rm notes.txt",
    "rm -i notes.txt",
    "rm -v notes.txt",
    # HK3: force alone deletes nothing more; only the recursive form is the constraint.
    "rm -f notes.txt",
    "rm --force notes.txt",
    "rm -fv notes.txt",
    # Not rm: the flags belong to another command.
    "cp -r src dst",
    "ls -lr",
    "grep --recursive TODO .",
    "git rm -r --cached build",
]


@pytest.mark.parametrize("command", RM_RF_MUST_BLOCK)
def test_rm_rf_blocks(command: str) -> None:
    result = run_bash_hook(RM_RF, command)
    assert result.returncode == 2, result.stderr
    assert result.stderr.startswith("BLOCKED")


@pytest.mark.parametrize("command", RM_RF_MUST_PASS)
def test_rm_rf_passes(command: str) -> None:
    result = run_bash_hook(RM_RF, command)
    assert result.returncode == 0, result.stderr
    assert result.stderr == ""


# --- ruff-check.sh (HK1) ----------------------------------------------------

needs_ruff = pytest.mark.skipif(shutil.which("ruff") is None, reason="ruff is not installed")


def run_ruff_hook(path: Path) -> subprocess.CompletedProcess[str]:
    return run_hook(RUFF_CHECK, "Write", {"file_path": str(path)})


@needs_ruff
def test_ruff_check_is_silent_on_a_clean_file(tmp_path: Path) -> None:
    target = tmp_path / "clean.py"
    target.write_text("VALUE = 1\n")
    result = run_ruff_hook(target)
    assert result.returncode == 0, result.stderr
    assert result.stderr == ""


@needs_ruff
def test_ruff_check_reports_a_lint_finding(tmp_path: Path) -> None:
    target = tmp_path / "unused_import.py"
    target.write_text("import os\n")
    result = run_ruff_hook(target)
    assert result.returncode == 2
    assert "F401" in result.stderr


def test_ruff_check_ignores_a_non_python_file(tmp_path: Path) -> None:
    target = tmp_path / "notes.md"
    target.write_text("# notes\n")
    result = run_ruff_hook(target)
    assert result.returncode == 0, result.stderr
    assert result.stderr == ""


# --- long commands -------------------------------------------------------------


@pytest.mark.parametrize(
    ("hook", "command"), [(FORCE_PUSH, "git push --force"), (RM_RF, "rm -r build")]
)
def test_blocks_at_the_start_of_a_long_command(hook: Path, command: str) -> None:
    # Longer than a pipe buffer: awk must read it all, or the writer dies of SIGPIPE (exit 141).
    result = run_bash_hook(hook, command + "\necho filler" * 30_000)
    assert result.returncode == 2, result.stderr
    assert result.stderr.startswith("BLOCKED")


# --- settings.json ------------------------------------------------------------


def test_force_push_hook_runs_on_every_bash_command() -> None:
    # `if: "Bash(git push*)"` skips the hook on `git -C <dir> push` and `git -c <key> push`.
    groups = json.loads(SETTINGS.read_text())["hooks"]["PreToolUse"]
    hooks = [h for g in groups for h in g["hooks"] if h["command"].endswith(FORCE_PUSH.name)]
    assert len(hooks) == 1
    assert "if" not in hooks[0]


def test_blocking_hooks_block_when_they_fail() -> None:
    groups = json.loads(SETTINGS.read_text())["hooks"]["PreToolUse"]
    policies = {hook["command"]: hook.get("onFailure") for group in groups for hook in group["hooks"]}
    assert len(policies) == 4
    assert set(policies.values()) == {"block"}
