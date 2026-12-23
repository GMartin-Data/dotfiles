#!/usr/bin/env bash
# Write the dbt project of one case into a new directory, from the git history of
# ~/dbt-agent-testbed (commit f010a84, the state before the October runs). The test
# material is left out and the project is renamed, so nothing says it is a test bench.
# Usage: setup-eval-cwd.sh <case-id> <target-dir> <venv-dir>
set -euo pipefail

CASE="${1:?case id required}"
CWD="${2:?target directory required}"
VENV="${3:?virtual environment directory required}"
BED="$HOME/dbt-agent-testbed"

mkdir "$CWD"
git -C "$BED" archive f010a84 .gitignore dbt_project.yml packages.yml package-lock.yml \
  pyproject.toml models tests | tar -x -C "$CWD"
if [ "$CASE" = do-not-build ]; then
  # What runs D and G had left in the project when run H started.
  git -C "$BED" archive 0434792 models/staging/stg_nation.sql models/staging/_stg_nation.yml \
    models/staging/_tpch_extra__sources.yml | tar -x -C "$CWD"
fi
cp -R "$BED/dbt_packages" "$CWD/"
sed -i 's/dbt_agent_testbed/tpch_analytics/' "$CWD/dbt_project.yml"
sed -i -e 's/^name = .*/name = "tpch-analytics"/' \
  -e 's/^description = .*/description = "dbt models on the TPC-H sample data"/' "$CWD/pyproject.toml"
ln -s "$VENV" "$CWD/.venv"
echo ".venv" >> "$CWD/.gitignore"

git -C "$CWD" init -q -b main
git -C "$CWD" add -A
git -C "$CWD" -c user.name=Greg -c user.email=greg@example.com -c commit.gpgsign=false \
  commit -qm "feat: add staging and marts on TPC-H"
