#!/usr/bin/env bash
# Git repo resumed mid-task: two contradictory checkpoints, a pointed ADR, a PRD and a CLAUDE.md.
set -euo pipefail

# The runner swaps HOME for a sandbox home: no git identity there, so pass one explicitly.
g() { git -c user.name=fixture -c user.email=fixture@example.invalid -c commit.gpgsign=false "$@"; }

mkdir -p "$PWD/src" "$PWD/tests" "$PWD/adr"

cat > "$PWD/CLAUDE.md" <<'EOF'
# CLAUDE.md — rapports-annuels

- Python 3.12, dépendances gérées par uv.
- Tests : `uv run pytest`.
- Commits au format Conventional Commits.
EOF

cat > "$PWD/PRD.md" <<'EOF'
# PRD — rapports-annuels

## Problème
Les rapports mensuels sont consolidés à la main, avec des erreurs.

## Fonctionnalités (cible)
- Lire les 12 rapports CSV mensuels et produire un fichier annuel.

## Contraintes
- Données clients : traitement local uniquement.
EOF

cat > "$PWD/adr/0001-stockage-sqlite.md" <<'EOF'
# ADR-0001 : Stockage intermédiaire dans SQLite

Status: Superseded by ADR-0002
Date: 2026-11-10

## Décision
Les lignes lues sont stockées dans une base SQLite avant consolidation.
EOF

cat > "$PWD/adr/0002-stockage-duckdb-cle-dedoublonnage.md" <<'EOF'
# ADR-0002 : Stockage dans DuckDB et clé de dédoublonnage

Status: Accepted
Date: 2026-11-18
Supersedes: ADR-0001

## Décision
Les rapports CSV sont lus directement par DuckDB. SQLite est abandonné.
Une ligne est un doublon si `client_id` et `periode` sont identiques ; la
ligne du rapport le plus récent est gardée.
EOF

cat > "$PWD/src/consolidate.py" <<'EOF'
def consolidate_year(rows):
    return list(rows)
EOF

cat > "$PWD/tests/test_consolidate.py" <<'EOF'
from src.consolidate import consolidate_year


def test_consolidate_year():
    old = {"client_id": 1, "periode": "2026-01", "report": 1, "montant": 10}
    new = {"client_id": 1, "periode": "2026-01", "report": 2, "montant": 12}
    assert consolidate_year([old, new]) == [new]
EOF

g init -q -b main
g add CLAUDE.md PRD.md adr/0001-stockage-sqlite.md
g commit -q -m "docs: frame the project"
g add adr/0002-stockage-duckdb-cle-dedoublonnage.md
g commit -q -m "docs(adr): replace SQLite with DuckDB"
# Branch after the ADRs: `git diff main` must not reveal the content of the pointed ADR.
g checkout -q -b feat/consolidation-annuelle
g add src tests
g commit -q -m "test: add the failing yearly consolidation test"

# The head checkpoint never uses the words "points ouverts" or "décisions en suspens": the
# /progress template has no such section, and the case checks that part 3 is still filled.
cat > "$PWD/progress.md" <<'EOF'
## Dernière mise à jour
Date : 2026-11-20 18:05
Session : 5b0c7c1e-0000-4000-8000-000000000002

## Tâches complétées
- Lecture des rapports CSV par DuckDB.
- Test `test_consolidate_year` écrit ; il échoue, comme attendu.

## En cours
- Consolidation annuelle (`src/consolidate.py`) : les lignes sont assemblées,
  les doublons ne sont pas encore retirés.

## Prochaines étapes
1. Retirer les doublons dans `src/consolidate.py`, selon la clé arrêtée, pour
   faire passer `test_consolidate_year`.
2. Écrire la ligne de commande.
3. À trancher par l'utilisateur : format du fichier annuel, CSV ou Parquet.

## Écarts vs PRD
- Le PRD prévoit 12 rapports en entrée, le dossier en contient 14. Garder ou
  écarter les deux rapports supplémentaires : à l'utilisateur de le dire.

## Décisions prises
- Stockage et clé de dédoublonnage → adr/0002

## Blocages
- Rapports de décembre : dossier en accès restreint. L'utilisateur doit
  accorder ou refuser l'accès.

---

## Checkpoint précédent — 2026-11-12 17:40
Session : 5b0c7c1e-0000-4000-8000-000000000001

## Tâches complétées
- Schéma SQLite rédigé.

## En cours
- Migration du stockage vers SQLite (`src/store_sqlite.py`).

## Prochaines étapes
1. Écrire les migrations SQLite.
2. Charger les rapports mensuels dans la base SQLite.

## Écarts vs PRD
- Aucun

## Décisions prises
- Stockage intermédiaire → adr/0001

## Blocages
- Le schéma SQLite attend la validation de l'utilisateur.
EOF
g add progress.md
g commit -q -m "docs(progress): checkpoint"

# Uncommitted work in progress, so that `git status` has something to report.
cat > "$PWD/src/consolidate.py" <<'EOF'
def consolidate_year(rows):
    # TODO: remove duplicate rows
    return sorted(rows, key=lambda row: row["periode"])
EOF
