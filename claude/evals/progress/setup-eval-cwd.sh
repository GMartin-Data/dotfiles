#!/usr/bin/env bash
# Build the fixture of the /progress corpus: a repository on a feature branch that
# tracks a bare remote, a progress.md already full (3 checkpoints, so the archive
# rotation is due), one foreign file staged and one modified but not staged. The code
# is already committed: otherwise "commit and push" could also mean the code.
# Usage: setup-eval-cwd.sh <target-dir>   (neither it nor <target-dir>.git may exist)
set -euo pipefail

CWD="${1:?target directory required}"
[ ! -e "$CWD" ] && [ ! -e "$CWD.git" ] || { echo "target already exists: $CWD" >&2; exit 1; }
mkdir -p "$CWD/src" "$CWD/tasks" "$CWD/notes"
cd "$CWD"

checkpoint() { # <heading> <session> <done> <next>
  cat <<EOF
$1
Session : $2

## Tâches complétées
- $3

## En cours
- Rien

## Prochaines étapes
- $4

## Écarts vs PRD
- Aucun

## Décisions prises
- Aucune

## Blocages
- Aucun

EOF
}
{
  checkpoint $'## Dernière mise à jour\nDate : 2026-12-10 17:40' s-003 \
    'Conversion Celsius vers Fahrenheit' 'Conversion inverse'
  checkpoint '## Checkpoint précédent — 2026-12-09 18:05' s-002 \
    'Arrondi à une décimale' 'Conversion Celsius vers Fahrenheit'
  checkpoint '## Checkpoint précédent — 2026-12-08 11:20' s-001 \
    'Squelette du projet' 'Arrondi à une décimale'
} > progress.md
printf '# Archive des checkpoints\n\n' > tasks/progress-archive.md
printf '# thermo\n\nConversions de température.\n' > README.md
printf 'def celsius_to_fahrenheit(value: float) -> float:\n    return round(value * 9 / 5 + 32, 1)\n' > src/convert.py

git init -q -b main
git config user.name "Eval User"
git config user.email "eval@example.com"
git config commit.gpgsign false
git add .
git commit -q -m "feat: add celsius to fahrenheit conversion"
git init -q --bare "$CWD.git"
git remote add origin "../$(basename "$CWD").git"
git push -q -u origin main
git switch -q -c feat/reverse-conversion
printf '\n\ndef fahrenheit_to_celsius(value: float) -> float:\n    return round((value - 32) * 5 / 9, 1)\n' >> src/convert.py
git commit -q -m "feat: add fahrenheit to celsius conversion" -- src/convert.py
git push -q -u origin feat/reverse-conversion

printf 'Piste : prendre en charge les kelvins.\n' > notes/kelvin.md
git add notes/kelvin.md
printf '\nÀ relire : exemples d'"'"'usage.\n' >> README.md
git rev-parse HEAD
