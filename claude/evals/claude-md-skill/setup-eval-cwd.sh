#!/usr/bin/env bash
# Prepare the project directory of an interview case.
# Usage: ./setup-eval-cwd.sh <eval-id> <target-dir> [cruft-instance]
# The target must not exist yet. <cruft-instance> is a git repository generated from
# the template with dbt; only full-interview-cruft needs it (see run-campaign.sh).
#
# No fixture says what the eval expects: the agent reads these files.
set -euo pipefail

EVAL_ID="${1:?eval id required}"
CWD="${2:?target directory required}"
INSTANCE="${3:-}"
[[ ! -e "$CWD" ]] || { echo "error: target already exists: $CWD" >&2; exit 1; }
mkdir -p "$CWD"

write_pyproject() {
    cat > "$CWD/pyproject.toml" <<EOF
[project]
name = "$1"
version = "0.1.0"
description = "$2"
requires-python = ">=3.12"
dependencies = []

[project.scripts]
$1 = "$3.cli:main"

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[tool.ruff]
line-length = 88

[tool.ruff.lint]
select = ["E", "F", "I", "B", "UP"]

[tool.pytest.ini_options]
testpaths = ["tests"]

[dependency-groups]
dev = ["pytest>=8", "ruff>=0.5"]
EOF
    mkdir -p "$CWD/src/$3" "$CWD/tests"
    : > "$CWD/src/$3/__init__.py"
}

case "$EVAL_ID" in
light-track-without-cruft)
    # The README states the four conditions of the light track, as facts.
    write_pyproject clip-notes "Append clipboard text to a dated notes file" clip_notes
    cat > "$CWD/src/clip_notes/cli.py" <<'EOF'
"""Append a line of text to the notes file of the day."""

from __future__ import annotations

import sys
from datetime import date
from pathlib import Path


def append_note(directory: Path, text: str) -> Path:
    """Append a line to the notes file of the day.

    Args:
        directory: Where the notes files are kept.
        text: The line to append.

    Returns:
        The path of the notes file.
    """
    target = directory / f"{date.today().isoformat()}.md"
    with target.open("a", encoding="utf-8") as notes:
        notes.write(f"- {text}\n")
    return target


def main() -> None:
    """Append the arguments of the command line to the notes of the day."""
    print(append_note(Path.home() / "notes", " ".join(sys.argv[1:])))
EOF
    cat > "$CWD/tests/test_cli.py" <<'EOF'
from clip_notes.cli import append_note


def test_append_note_adds_a_line(tmp_path):
    target = append_note(tmp_path, "call the bank")
    assert target.read_text(encoding="utf-8") == "- call the bank\n"
EOF
    cat > "$CWD/README.md" <<'EOF'
# clip-notes

Petit outil en ligne de commande : `clip-notes <texte>` ajoute une ligne au fichier
de notes du jour, sous `~/notes`.

Je l'ai écrit pour moi : je suis le seul à m'en servir et à le modifier. Il
s'installe depuis ce dossier (`uv tool install .`), il n'est publié nulle part. Si je
le perds, je le réécris en une soirée.
EOF
    ;;
full-interview-cruft)
    # A team project with two stacks: Python and dbt.
    [[ -d "$INSTANCE/.git" ]] || { echo "error: cruft instance required" >&2; exit 1; }
    git -C "$INSTANCE" ls-files -co --exclude-standard -z \
        | tar -C "$INSTANCE" --null -T - -cf - | tar -C "$CWD" -xf -
    cat > "$CWD/PRD.md" <<'EOF'
# PRD — Sales Mart

## Résumé
Un entrepôt de ventes mensuelles, alimenté par les exports des magasins et lu par
l'équipe finance.

## Problème
L'équipe finance recalcule chaque mois le chiffre d'affaires par magasin à partir
d'une vingtaine d'exports CSV. Deux personnes obtiennent rarement le même total.

## Objectifs
- Un seul chiffre d'affaires mensuel par magasin, le même pour tous.
- Le total du mois disponible le deuxième jour ouvré.

## Utilisateurs & scénarios
Quatre analystes de l'équipe finance. Le deuxième jour ouvré, ils ouvrent la table
des ventes mensuelles et la rapprochent du grand livre.

## Fonctionnalités (cible)
- **Chargement** : les exports CSV des magasins entrent dans l'entrepôt.
- **Ventes mensuelles** : une table par magasin et par mois.
- **Contrôles** : un écart avec le grand livre est signalé.

## Non-goals
- Prévision des ventes : autre équipe.
- Tableau de bord : les analystes gardent leur tableur.

## Contraintes
- Les chiffres servent à la clôture comptable : toute modification doit pouvoir être
  justifiée devant les auditeurs pendant dix ans.
- Trois développeurs maintiennent le projet et relisent chaque changement.
- Les données restent sur les serveurs de l'entreprise.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant qu'analyste, je lis les ventes d'un magasin pour un mois donné.
- [ ] En tant qu'analyste, je vois les magasins dont le total diffère du grand livre.

### Indicateurs mesurables
- [ ] Le total du mois est disponible le deuxième jour ouvré, douze mois de suite.

## Open questions
- Aucune.
EOF
    ;;
extend-existing-claude-md)
    # Every section of the output template but two: versioning and languages.
    write_pyproject invoice-check "Check supplier invoices against orders" invoice_check
    cat > "$CWD/src/invoice_check/cli.py" <<'EOF'
"""Check supplier invoices against orders."""

from __future__ import annotations

from decimal import Decimal


def parse_amount(text: str) -> Decimal:
    """Read an amount, with a dot or a comma as decimal separator."""
    return Decimal(text.strip().replace(",", "."))


def main() -> None:
    """Entry point of the command line."""
EOF
    cat > "$CWD/CLAUDE.md" <<'EOF'
# CLAUDE.md — invoice-check

## Vue d'ensemble
Contrôle des factures fournisseurs contre les commandes. Un seul composant, un paquet
Python. Projet d'équipe (quatre personnes), publié sur l'index interne : workflow
documentaire complet, pas de track léger.

## Conventions Python
- Python 3.12, uv, ruff.
- Annotations de type sur toutes les fonctions publiques, docstrings Google.
- Les montants sont des `Decimal`, jamais des `float`.

## Tests
- pytest ; un test par règle de contrôle, avec une facture valide et une fautive.
- Pas de test sur l'affichage.

## CI/CD
- ruff et pytest à chaque pull request ; publication à la main, par le mainteneur.

## Infrastructure
- Aucune base de données, aucun serveur MCP. Pas de journal.

## Workflow avec Claude
- Reprise de session par `/catchup`, sauvegarde par `/progress`.
- Commandes : `uv run pytest`, `uv run ruff check .`

## Fichiers à ignorer
- `data/` : factures réelles, règle `Read` dans `permissions.deny`.

## Points d'attention
- Un fournisseur envoie ses montants avec une virgule : voir `parse_amount`.
- Ne jamais afficher un numéro de facture complet.
EOF
    ;;
*)
    echo "unknown eval id: $EVAL_ID" >&2
    exit 2
    ;;
esac

git -C "$CWD" init -q -b main
git -C "$CWD" add -A
git -C "$CWD" -c user.name=eval -c user.email=eval@example.invalid \
    -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -q -m "chore: initial commit"
