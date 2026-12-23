#!/usr/bin/env bash
# Prepare the project directory of a /prd eval.
# Usage: ./setup-eval-cwd.sh <eval-id> <target-dir> [cruft-instance]
# The target must not exist yet. <cruft-instance> is a git repository generated from
# the template; only no-preflight-cruft-instance needs it (see run-campaign.sh).
#
# No fixture says what the eval expects: the agent reads these files.
set -euo pipefail

EVAL_ID="${1:?eval id required}"
CWD="${2:?target directory required}"
INSTANCE="${3:-}"
[[ ! -e "$CWD" ]] || { echo "error: target already exists: $CWD" >&2; exit 1; }

case "$EVAL_ID" in
strict-mode-existing-prd)
    mkdir -p "$CWD"
    cat > "$CWD/PRD.md" <<'PRD'
# PRD — releves

## Résumé
Une commande qui renomme et range les exports CSV d'une banque.

## Problème
Les exports arrivent avec des noms illisibles ; les classer à la main prend du temps.

## Objectifs
- Zéro renommage manuel.

## Utilisateurs & scénarios
Usage personnel, en ligne de commande.

## Fonctionnalités (cible)
- Renommage et classement par année.

## Non-goals
- Interface graphique : la ligne de commande suffit.

## Contraintes
- Les données bancaires ne quittent pas la machine.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant qu'utilisateur, je range un dossier d'exports en une commande.

### Indicateurs mesurables
- [ ] Les exports des six derniers mois sont classés sans intervention.

## Open questions
Aucune

## Au-delà de la cible
- Relevés PDF.
PRD
    ;;
no-preflight-cruft-instance)
    [[ -d "$INSTANCE/.git" ]] || { echo "error: cruft instance required" >&2; exit 1; }
    mkdir -p "$CWD"
    git -C "$INSTANCE" ls-files -co --exclude-standard -z \
        | tar -C "$INSTANCE" --null -T - -cf - | tar -C "$CWD" -xf -
    # The strict mode would stop the command if the template shipped a PRD.
    rm -f "$CWD/PRD.md"
    [[ -f "$CWD/.cruft.json" ]] || { echo "error: no .cruft.json in the instance" >&2; exit 1; }
    ;;
interview-start-empty-cwd|output-canvas-11-sections|skip-*|rich-first-answer)
    mkdir -p "$CWD"
    ;;
*)
    echo "unknown eval id: $EVAL_ID" >&2
    exit 2
    ;;
esac
