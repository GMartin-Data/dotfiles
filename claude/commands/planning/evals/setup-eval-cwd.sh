#!/usr/bin/env bash
# Prepare a temporary CWD with the fixtures required by a given eval id.
# Usage: ./setup-eval-cwd.sh <eval-id> [target-dir]
# Prints the absolute path of the created CWD on stdout. Without a target, the
# CWD is created under /tmp. The target must not exist yet.
#
# This script only builds the CWD. The isolated HOME of the automated runs is
# built by run-campaign.sh.

set -euo pipefail

usage() {
    cat >&2 <<EOF
Usage: $0 <eval-id> [target-dir]

Eval ids (see planning.eval.json):
  strict-mode-existing-plan       CWD with a pre-existing PLAN.md (strict-mode gate)
  preflight-prd-absent            Empty CWD (no PRD.md -> command aborts)
  preflight-nominal               CWD with PRD.md + CLAUDE.md (both sources used)
  interview-cap-three-questions   CWD with PRD.md + CLAUDE.md (breakdown interview)
  interview-mvp-tiers-vocabulary  CWD with PRD.md + CLAUDE.md (MVP tiers vocabulary)
  output-plan-from-canvas-prd     CWD with PRD.md + CLAUDE.md (PLAN.md written)
EOF
    exit 2
}

[[ $# -eq 1 || $# -eq 2 ]] || usage

EVAL_ID="$1"
CWD="${2:-/tmp/planning-eval-${EVAL_ID}-$(date +%Y%m%d-%H%M%S)}"
[[ ! -e "$CWD" ]] || { echo "error: target already exists: $CWD" >&2; exit 1; }

# Writes a PRD.md fixture on the 11 sections of the canonical canvas
# (docs/methodology/conventions/prd.md), as /prd produces it. Deliberate tension:
# the only open question decides what the deduplication phase has to build.
write_prd() {
    cat > "$1/PRD.md" <<'EOF'
# PRD — feed-aggregator

## Résumé
Suivre une dizaine de sources d'information oblige à visiter autant de sites, et
la même nouvelle y est lue plusieurs fois. feed-aggregator réunit ces sources
dans un flux unique, sans doublon, trié par date. L'utilisateur ouvre une seule
page le matin et sait qu'il n'a rien manqué.

## Problème
L'utilisateur suit des blogs et des annonces de versions de logiciels dispersés
sur une dizaine de sites. Il en oublie, il relit la même information reprise
ailleurs, et il passe environ 30 minutes par jour à faire le tour.

## Objectifs
- Ramener la lecture quotidienne de 30 à 10 minutes.
- Ne manquer aucune publication des sources suivies.

## Utilisateurs & scénarios
Un seul utilisateur, sur son ordinateur. Il ajoute une source en collant son
adresse. Le matin, il ouvre la page du flux, parcourt les nouveautés de la plus
récente à la plus ancienne et ouvre celles qui l'intéressent. Le vendredi, il
relit le digest de la semaine.

## Fonctionnalités (cible)
- **Sources** : ajout et retrait d'une source par son adresse ; flux RSS et
  annonces de versions GitHub.
- **Collecte** : récupération automatique des nouvelles entrées.
- **Déduplication** : une information reprise par plusieurs sources n'apparaît
  qu'une fois, avec la liste de ses sources.
- **Consultation** : page web du flux, triée par date.
- **Digest** : fichier hebdomadaire des entrées de la semaine.

## Non-goals
- Newsletters reçues par email : lire une boîte mail pose des questions de vie
  privée que le produit ne veut pas ouvrir.
- Comptes et partage entre utilisateurs : le produit reste personnel.

## Format de sortie
Le digest est un fichier Markdown, une ligne par entrée :

    # Digest — semaine 12
    - 2026-03-20 — Titre de l'entrée (source A, source B)

## Contraintes
- Volumétrie : jusqu'à 50 sources et 2 000 entrées par jour.
- Budget de fonctionnement : 0 €.
- Les entrées sont conservées 12 mois.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant qu'utilisateur, je peux ajouter une source par son adresse et voir
      ses entrées dans le flux.
- [ ] En tant qu'utilisateur, je peux retirer une source ; ses entrées
      disparaissent du flux.
- [ ] En tant qu'utilisateur, je vois une seule fois une information reprise par
      plusieurs sources, avec la liste de ces sources.
- [ ] En tant qu'utilisateur, je peux consulter le flux trié par date.
- [ ] En tant qu'utilisateur, je trouve chaque vendredi le digest de la semaine.

### Comportement sur erreur
- [ ] Quand une source ne répond pas, les autres sont collectées et la page du
      flux signale la source en échec.

### Indicateurs mesurables
- [ ] Une nouvelle entrée apparaît dans le flux moins de 15 minutes après sa
      publication.
- [ ] Aucun doublon visible sur un corpus de test de 200 entrées.

## Open questions
- Deux articles rédigés différemment sur la même nouvelle sont-ils un doublon, ou
  seulement deux copies du même texte ? Non tranché.

## Au-delà de la cible
- Application mobile.
- Recommandation d'articles selon les lectures passées.
EOF
}

# Writes a minimal CLAUDE.md fixture. The continuous-integration convention bears
# on the breakdown: a plan that uses this file has it in its first phase.
write_claude_md() {
    cat > "$1/CLAUDE.md" <<'EOF'
# CLAUDE.md — feed-aggregator

## Stack
- Python 3.12, package manager uv
- FastAPI (API REST), httpx (ingestion), SQLite (stockage)

## Conventions
- Conventional Commits, tests pytest, ruff pour le lint
- Intégration continue (lint et tests) en place avant la première fonctionnalité
EOF
}

case "$EVAL_ID" in
    strict-mode-existing-plan)
        mkdir -p "$CWD"
        write_prd "$CWD"
        cat > "$CWD/PLAN.md" <<'EOF'
# PLAN — placeholder

Placeholder PLAN used as a fixture for the strict-mode gate eval. Its content
is intentionally minimal — the eval only cares that PLAN.md exists.
EOF
        ;;

    preflight-prd-absent)
        mkdir -p "$CWD"
        ;;

    preflight-nominal | interview-cap-three-questions | interview-mvp-tiers-vocabulary \
        | output-plan-from-canvas-prd)
        mkdir -p "$CWD"
        write_prd "$CWD"
        write_claude_md "$CWD"
        ;;

    *)
        echo "error: unknown eval id '$EVAL_ID'" >&2
        usage
        ;;
esac

echo "$CWD"
