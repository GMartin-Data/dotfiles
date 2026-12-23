#!/usr/bin/env bash
# Existing project with a canonical (abridged) PRD.md and no .cruft.json: an instance
# all the same, whose stack is written nowhere.
set -euo pipefail

mkdir -p "$PWD/src/report_merge" "$PWD/tests"
: > "$PWD/src/report_merge/__init__.py"
: > "$PWD/tests/__init__.py"
cat > "$PWD/PRD.md" <<'EOF'
# PRD — report-merge

## Résumé
Outil de consolidation de rapports CSV mensuels en un fichier annuel.

## Problème
Les rapports mensuels sont consolidés à la main, opération répétitive et
sujette aux erreurs.

## Objectifs
- Zéro consolidation manuelle.

## Utilisateurs & scénarios
Deux contrôleurs de gestion. En ligne de commande : une commande sur un dossier
de rapports produit le consolidé.

## Fonctionnalités (cible)
- Lecture des CSV mensuels, consolidation en un fichier annuel.

## Non-goals
- Aucune interface graphique : hors du besoin.

## Contraintes
- Les rapports contiennent des données clients : traitement local uniquement,
  aucun service cloud.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant que contrôleur, je peux consolider un dossier en une commande.

### Indicateurs mesurables
- [ ] 12 rapports mensuels consolidés sans édition manuelle.

## Open questions
- Les CSV ont-ils le même schéma sur toute l'année ?
EOF
