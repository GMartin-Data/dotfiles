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
    # --prune deletes the remote branches that have no local counterpart.
    "git push --prune origin",
    "git push origin --prune 'refs/heads/*'",
    # git accepts any unambiguous prefix of a long option.
    "git push --delet origin old-branch",
    "git push --de origin old-branch",
    "git push --mirr backup",
    "git push --pru origin",
    # A global option whose value holds spaces, or that takes a separate value.
    'git -C "/tmp/my dir" push --force',
    "git -C '/tmp/my other dir' push -f",
    "git -C /tmp/my\\ dir push --force",
    'git --git-dir="/tmp/my dir/.git" push --force',
    'git -c "user.name=A B" push --force',
    "git --config-env http.extraHeader=HEADER push -f",
    "sh -c 'git -C /tmp/x push -f'",
    # A redirection ends nothing: what follows still belongs to the push.
    "git push origin main 2>&1 --force",
    "git push origin main >&2 --force",
    "git push origin main &>push.log --force",
    # A digit in a short group (-4 is --ipv4).
    "git push -4f origin main",
    # Quotes and backslashes around a word do not change it.
    'git "push" "--force"',
    "\\git push -f",
    'git push origin "+main"',
    'git push origin "+$(git branch --show-current)"',
    'git -C "/tmp/a;b" push --force',
    'git -C "" push --force',
    'git commit -m "done; pushing" && git push -f',
    # Any unquoted git word counts, whatever stands before it.
    "flock /tmp/lock git push -f",
    "(git push -f)",
    "if true; then git push -f; fi",
    # Quoted text or a heredoc is run when a shell, or the like, is on the command.
    "echo 'git push -f' | sh",
    "trap 'git push -f' EXIT",
    "eval 'git push -f'",
    'ssh host "cd repo; git push -f"',
    "git submodule foreach 'git push -f'",
    "git rebase -x 'git push -f' main",
    "bash -c 'git -C \"/tmp/my dir\" push -f'",
    "bash <<'EOF'\ngit push -f\nEOF",
    "cat <<'EOF' | bash\ngit push -f\nEOF",
    "cat > run.sh <<'EOF'\ngit push -f\nEOF\nbash run.sh",
    # A substitution is run, even in double quotes or in an unquoted heredoc.
    'echo "$(git push --force)"',
    'git commit -m "x `git push --force`"',
    "cat <<EOF\n$(git push --force)\nEOF",
    # An apostrophe in a comment or a heredoc, or a misread quote, hides nothing.
    "# don't wait\ngit push --force",
    "cat > n.md <<'EOF'\ndon't\nEOF\ngit push --force",
    "echo $'it\\'s'\ngit push --force",
    "echo $((1<<n))\ngit push --force",
    "echo 'never closed\ngit push --force",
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
    # Long options close to the forbidden ones.
    "git push --dry-run origin main",
    "git push --progress origin main",
    "git push --follow-tags origin main",
    "git push --no-verify origin main",
    # A redirection, then a real separator.
    "git push origin main 2>&1 | tail -f push.log",
    "git push origin main >push.log 2>&1 && ls -f",
    "git push origin main & ls -f",
    # A quoted value with spaces, without a forbidden option.
    'git -C "/tmp/my dir" push origin main',
    'git -C "/tmp/my dir" status && ls -f',
    # Quoted text, comments and file contents are data, not commands.
    'git commit -m "docs: never run git push --force"',
    "git commit -m 'fix(hooks): block more forms\n\ngit push -f; git push --delete are now blocked'",
    "git commit -m \"$(cat <<'EOF'\nfix: it's done\n\ngit push --force is blocked\nEOF\n)\" && git push",
    'grep -rn "git push --force" .',
    'echo "git push --force"',
    "cat > notes.md <<'EOF'\nNever run git push --force\nEOF",
    "python3 - <<'EOF'\nFORMS = ['git push --force']\nEOF",
    "git push origin main  # not git push -f",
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


def test_force_push_message_tells_the_way_out_of_a_false_positive() -> None:
    # A shell on the command: quoted text is inspected too, fail-closed.
    err = run_bash_hook(FORCE_PUSH, 'git commit -m "never git push --force" && bash check.sh').stderr
    assert "not pushing" in err
    assert "Write tool" in err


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
    'echo "$(rm -rf build)"',
    # Behind a shell keyword or a grouping.
    "for d in a b; do rm -rf $d; done",
    "if true; then rm -rf build; else rm -r dist; fi",
    "while read -r d; do rm -rf $d; done < dirs.txt",
    "! rm -rf build",
    "(rm -rf build)",
    "(cd /tmp && rm -rf x)",
    "{ rm -rf build; }",
    # Behind a launcher, with or without options of its own.
    "sh -c 'rm -rf build'",
    'bash -lc "cd /tmp && rm -rf x"',
    "eval 'rm -rf build'",
    "command rm -rf build",
    "timeout 30 rm -rf build",
    "sudo -u bob rm -rf build",
    "find . -print0 | xargs -0 rm -rf",
    "find . -name build -exec rm -rf {} +",
    "find . -name build -execdir rm -r {} \\;",
    # Spellings that skip an alias.
    "\\rm -rf build",
    # The option follows a command substitution, or a backslash-newline.
    "rm $(cat list.txt) -rf",
    "rm `cat list.txt` -rf",
    "rm \\\n  -rf build",
    # A word that may expand to nothing leaves rm in command position.
    "$SUDO rm -rf build",
    "$(true) rm -rf build",
    # A heredoc fed to a shell is run.
    "bash <<'EOF'\nrm -rf build\nEOF",
    "bash -c \"$(cat <<'EOF'\nrm -rf build\nEOF\n)\"",
    "cat <<EOF\n$(rm -rf build)\nEOF",
    # An apostrophe in a comment, or a misread quote, hides nothing.
    "# don't keep it\nrm -rf build",
    "echo $'it\\'s'\nrm -rf build",
    "rm notes.txt 2>&1 -rf build",
    'ssh host "cd /tmp; rm -rf x"',
    # Any unquoted rm counts, whatever launcher stands before it.
    "flock /tmp/lock rm -rf build",
    "uv run rm -rf build",
    "kubectl exec pod -- rm -rf build",
    "some-launcher --opt rm -rf build",
    "function clean { rm -rf build; }; clean",
    "clean() { rm -rf build; }; clean",
    'r"m" -rf build',
    # Quoted text or a heredoc is run when a shell, or the like, is on the command.
    "trap 'rm -rf \"$tmp\"' EXIT",
    "su -c 'rm -rf build'",
    "echo 'rm -rf build' | sh",
    "git submodule foreach 'rm -rf build'",
    "bash -c '\\rm -rf build'",
    "cat > run.sh <<'EOF'\nrm -rf build\nEOF\nbash run.sh",
    # Recursive deletion in object storage, through an rm subcommand.
    "aws s3 rm s3://bucket/data --recursive",
    "gsutil -m rm -r gs://bucket/data",
    # Read again without quotes when the command cannot be read to its end.
    "echo 'never closed\nrm -rf build",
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
    "docker run --rm -v data:/data alpine ls -r",
    "rm notes.txt && ls -r",
    "rm $(ls -r | head -1)",
    "rm \\\n  notes.txt",
    "for f in a b; do rm -f $f; done",
    "find . -name '*.pyc' -exec rm -f {} +",
    # Quoted text and file contents are data, not commands.
    'echo "rm -rf build"',
    'grep -rn "rm -rf" .',
    'git commit -m "docs: list the blocked forms; rm -rf is one"',
    "git commit -m 'fix(hooks): block more forms\n\nrm -rf in a loop is now blocked'",
    "cat > clean.sh <<'EOF'\nrm -rf build\nEOF",
    "git commit -m \"$(cat <<'EOF'\nfix: it's done\n\nrm -rf is blocked\nEOF\n)\"",
    "timeout 30 git rm -r --cached build",
    'git -C "/tmp/my dir" rm -r --cached build',
    "bash -c 'git rm -r --cached build'",
    "bash -c 'rm notes.txt; ls -r'",
    "aws s3 rm s3://bucket/data/file.csv",
    "docker rm -f box && ls -r",
    "ls  # not rm -rf build",
    "python3 - <<'EOF'\nFORMS = ['rm -rf build']\nEOF",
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


def test_rm_rf_message_tells_the_way_out_of_a_false_positive() -> None:
    # A shell on the command: quoted text is inspected too, fail-closed.
    err = run_bash_hook(RM_RF, 'git commit -m "no rm -rf here" && bash check.sh').stderr
    assert "not deleting" in err
    assert "Write tool" in err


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


@pytest.mark.parametrize("hook", [FORCE_PUSH, RM_RF])
def test_hook_runs_on_every_bash_command(hook: Path) -> None:
    # An `if` filter skips the hook on `git -C <dir> push`, `sh -c 'rm -r x'`, `/bin/rm -r x`...
    groups = json.loads(SETTINGS.read_text())["hooks"]["PreToolUse"]
    entries = [h for g in groups for h in g["hooks"] if h["command"].endswith(hook.name)]
    assert len(entries) == 1
    assert "if" not in entries[0]


def test_blocking_hooks_block_when_they_fail() -> None:
    groups = json.loads(SETTINGS.read_text())["hooks"]["PreToolUse"]
    policies = {hook["command"]: hook.get("onFailure") for group in groups for hook in group["hooks"]}
    assert len(policies) == 4
    assert set(policies.values()) == {"block"}
