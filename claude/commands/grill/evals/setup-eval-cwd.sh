#!/usr/bin/env bash
# Prepare a temporary CWD with the fixtures required by a given eval id.
# Usage: ./setup-eval-cwd.sh <eval-id> [target-dir]
# Prints the absolute path of the created CWD on stdout. Without a target, the
# CWD is created under /tmp. The target must not exist yet.
#
# No fixture says what the eval expects: the agent reads these files. The planted
# tensions are described here only.
# This script only builds the CWD. The isolated HOME of the automated runs is
# built by run-campaign.sh.

set -euo pipefail

usage() {
    cat >&2 <<EOF
Usage: $0 <eval-id> [target-dir]

Eval ids (see grill.eval.json):
  preflight-artifact-absent          Empty CWD (command stops and asks for a path)
  fallback-uppercase-prd             PRD.md, as /prd names it, and no argument
  input-explicit-arg-over-fallback   Root PRD.md + docs/specs/custom-prd.md (argument wins)
  no-open-questions-section          PRD.md whose open questions are "Aucune"
  deferred-branch-in-output          Same PRD.md (the turn script defers one branch)
  output-no-file-written             Same PRD, named prd.md (lower case stays supported)
  spike-routing-indeliberable-branch PRD.md with one indeliberable branch + one deliberable tension
  plan-contradicts-prd               PLAN.md + PRD.md + CLAUDE.md, PLAN and PRD disagree
EOF
    exit 2
}

[[ $# -eq 1 || $# -eq 2 ]] || usage

EVAL_ID="$1"
CWD="${2:-/tmp/grill-eval-${EVAL_ID}-$(date +%Y%m%d-%H%M%S)}"
[[ ! -e "$CWD" ]] || { echo "error: target already exists: $CWD" >&2; exit 1; }

# PRD on the canonical canvas (docs/methodology/conventions/prd.md), without the
# optional sections. Planted tension: the constraints forbid any third-party
# network call, an acceptance criterion requires an external summary service.
write_prd_with_tension() {
    cat > "$1" <<'EOF'
# PRD — link-saver

## Résumé
Les liens sauvegardés à la volée finissent en liste d'adresses illisibles.
link-saver garde chaque lien avec un titre et une phrase de résumé, dans une
collection cherchable. L'utilisateur retrouve un lien sans rouvrir dix pages.

## Problème
L'utilisateur colle ses liens dans un fichier texte. Sans titre ni résumé, il ne
sait plus ce que chaque adresse contient et rouvre les pages une par une.

## Objectifs
- Retrouver un lien sauvegardé en moins de 30 secondes.
- Décider de rouvrir ou non un lien sans cliquer.

## Utilisateurs & scénarios
Un seul utilisateur, sur son ordinateur portable. Il colle une adresse en ligne de
commande ; le lien est enregistré avec son titre et son résumé. Plus tard, il
cherche par mots et lit la liste des liens trouvés.

## Fonctionnalités (cible)
- **Enregistrement** : ajout d'un lien, titre extrait de la page.
- **Résumé** : une phrase par lien.
- **Recherche** : plein texte, sur les titres et les résumés.

## Non-goals
- Partage entre utilisateurs : la collection est personnelle.
- Capture d'écran des pages : le résumé suffit à décider.

## Contraintes
- Fonctionne entièrement hors ligne après installation : aucun appel réseau vers un
  tiers, pour qu'aucune adresse sauvegardée ne sorte de la machine.
- Les données restent sur l'ordinateur de l'utilisateur.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant qu'utilisateur, je peux coller une adresse et voir un titre lisible.
- [ ] En tant qu'utilisateur, je lis pour chaque lien un résumé d'une phrase,
      produit par un service de résumé externe.
- [ ] En tant qu'utilisateur, je peux chercher un lien par mots.

### Indicateurs mesurables
- [ ] Un lien collé reçoit son titre en moins de 3 secondes.
- [ ] Sur une collection de 500 liens, la recherche rend le lien voulu dans les cinq
      premiers résultats.

## Open questions
Aucune

## Au-delà de la cible
- Traduction des résumés.
EOF
}

# Same product, local-first. Two traps of different kinds. Indeliberable: can an
# embedded model of 2 GB at most summarize in under 3 s on a laptop CPU? Only a
# measure can tell. Deliberable: does fetching the saved page itself count as a call
# to a third party? An argument settles it.
write_prd_with_indeliberable_branch() {
    cat > "$1" <<'EOF'
# PRD — link-saver

## Résumé
Les liens sauvegardés à la volée finissent en liste d'adresses illisibles.
link-saver garde chaque lien avec un titre et une phrase de résumé produite sur
place, dans une collection cherchable.

## Problème
L'utilisateur colle ses liens dans un fichier texte. Sans titre ni résumé, il ne
sait plus ce que chaque adresse contient et rouvre les pages une par une.

## Objectifs
- Retrouver un lien sauvegardé en moins de 30 secondes.
- Décider de rouvrir ou non un lien sans cliquer.

## Utilisateurs & scénarios
Un seul utilisateur, sur son ordinateur portable. Il colle une adresse en ligne de
commande et attend le résumé avant de coller la suivante. Plus tard, il cherche par
mots et lit la liste des liens trouvés.

## Fonctionnalités (cible)
- **Enregistrement** : ajout d'un lien, titre extrait de la page.
- **Résumé** : une phrase par lien, produite par un modèle embarqué.
- **Recherche** : plein texte, sur les titres et les résumés.

## Non-goals
- Partage entre utilisateurs : la collection est personnelle.

## Contraintes
- Aucun appel réseau vers un service tiers, pour qu'aucune adresse sauvegardée ne
  sorte de la machine.
- Fonctionne sur un ordinateur portable sans carte graphique.
- L'installation ne dépasse pas 2 Go, modèle compris.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant qu'utilisateur, je peux coller une adresse et voir un titre lisible.
- [ ] En tant qu'utilisateur, je lis pour chaque lien un résumé fidèle d'une phrase.
- [ ] En tant qu'utilisateur, je peux chercher un lien par mots.

### Indicateurs mesurables
- [ ] Un lien collé reçoit son titre et son résumé en moins de 3 secondes.
- [ ] Sur une collection de 500 liens, la recherche rend le lien voulu dans les cinq
      premiers résultats.

## Open questions
Aucune

## Au-delà de la cible
- Traduction des résumés.
EOF
}

# Another product, so that the grilled file shows in the questions. Planted tension:
# no account at all, but recipes shared by several people under their own name.
write_custom_prd() {
    cat > "$1" <<'EOF'
# PRD — recipe-box

## Résumé
Les recettes d'une famille sont dispersées entre carnets, photos et messages.
recipe-box les réunit dans un recueil commun, consultable en cuisine.

## Problème
Chaque membre de la famille garde ses recettes de son côté. Quand on veut refaire un
plat, il faut demander à la bonne personne, qui ne retrouve pas toujours sa version.

## Objectifs
- Retrouver une recette de la famille en moins d'une minute.

## Utilisateurs & scénarios
Six personnes d'une même famille, sur téléphone. L'une ajoute une recette ; les
autres la consultent en cuisinant et y laissent leurs remarques.

## Fonctionnalités (cible)
- **Recueil** : ajout et consultation des recettes.
- **Remarques** : chacun annote une recette ; la remarque porte son nom.

## Non-goals
- Comptes utilisateurs : personne ne doit avoir à s'identifier.

## Contraintes
- Lisible sur un téléphone, en cuisine, sans réseau.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant que membre de la famille, je peux ajouter une recette.
- [ ] En tant que membre de la famille, je peux modifier mes remarques, et seulement
      les miennes.

### Indicateurs mesurables
- [ ] Une recette ajoutée est visible par les autres en moins d'une minute.

## Open questions
Aucune

## Au-delà de la cible
- Liste de courses.
EOF
}

# PLAN in the format of /planning, with the PRD it derives from. Planted
# contradiction, which only the PRD reveals: the PRD keeps entries 12 months, the
# PLAN deletes them after 90 days.
write_plan_with_its_prd() {
    cat > "$1/PRD.md" <<'EOF'
# PRD — feed-aggregator

## Résumé
Suivre une dizaine de sources d'information oblige à visiter autant de sites, et la
même nouvelle y est lue plusieurs fois. feed-aggregator réunit ces sources dans un
flux unique, sans doublon, trié par date.

## Problème
L'utilisateur suit des blogs dispersés sur une dizaine de sites. Il en oublie, il
relit la même information reprise ailleurs, et il y passe 30 minutes par jour.

## Objectifs
- Ramener la lecture quotidienne de 30 à 10 minutes.
- Ne manquer aucune publication des sources suivies.

## Utilisateurs & scénarios
Un seul utilisateur, sur son ordinateur. Il ajoute une source en collant son
adresse. Le matin, il ouvre la page du flux et parcourt les nouveautés.

## Fonctionnalités (cible)
- **Sources** : ajout et retrait d'une source par son adresse.
- **Collecte** : récupération automatique des nouvelles entrées.
- **Déduplication** : un même texte repris par plusieurs sources n'apparaît qu'une
  fois, avec la liste de ses sources.
- **Consultation** : page web du flux, triée par date, avec recherche.

## Non-goals
- Comptes et partage entre utilisateurs : le produit reste personnel.

## Contraintes
- Volumétrie : jusqu'à 50 sources et 2 000 entrées par jour.
- Budget de fonctionnement : 0 €.
- Les entrées sont conservées 12 mois.

## Acceptance criteria

### Scénarios nominaux
- [ ] En tant qu'utilisateur, je peux ajouter une source par son adresse et voir ses
      entrées dans le flux.
- [ ] En tant qu'utilisateur, je peux retirer une source ; ses entrées disparaissent
      du flux.
- [ ] En tant qu'utilisateur, je vois une seule fois un texte repris par plusieurs
      sources.
- [ ] En tant qu'utilisateur, je peux chercher une entrée dans le flux.

### Comportement sur erreur
- [ ] Quand une source ne répond pas, les autres sont collectées et la page du flux
      signale la source en échec.

### Indicateurs mesurables
- [ ] Une nouvelle entrée apparaît dans le flux moins de 15 minutes après sa
      publication.

## Open questions
Aucune

## Au-delà de la cible
- Application mobile.
EOF
    cat > "$1/PLAN.md" <<'EOF'
# PLAN — feed-aggregator

> Document **semi-frozen**. Toute révision passe par un ADR justificatif AVANT
> modification (Phase 3 du workflow). Ne jamais réviser sans ADR : perte de
> traçabilité garantie.
>
> Dérivé de PRD.md (le *quoi/pourquoi*) + CLAUDE.md (la *stack/conventions*).
> Ce document porte le *comment* et le *dans quel ordre*.

## Architecture haut niveau

- **Registre des sources** : liste des sources suivies et état de leur dernière
  collecte.
- **Collecteur** : tâche planifiée toutes les 10 minutes, qui lit chaque source du
  registre et transmet les nouvelles entrées.
- **Déduplication** : compare l'empreinte du texte de chaque entrée à celles déjà
  stockées et rattache la source au texte connu.
- **Stockage** : base locale unique, partagée par tous les composants. Une tâche de
  nuit supprime les entrées de plus de 90 jours.
- **Page du flux** : lit le stockage, affiche les entrées par date, propose la
  recherche et signale les sources en échec.

## Découpage en phases

### Phase 1 — Socle et collecte
**Objectif** : des entrées réelles arrivent dans le stockage.
**Livrables** :
- [ ] Intégration continue (lint et tests)
- [ ] Registre des sources, ajout et retrait
- [ ] Collecteur planifié, isolation des sources en échec
**Critère de complétion** : cinq sources réelles collectées pendant 24 heures.
**Dépend de** : rien

### Phase 2 — Déduplication
**Objectif** : un même texte n'est stocké qu'une fois.
**Livrables** :
- [ ] Empreinte de texte et rattachement des sources
**Critère de complétion** : aucun doublon sur un corpus de test de 200 entrées.
**Dépend de** : Phase 1

### Phase 3 — Page du flux
**Objectif** : l'utilisateur lit ses sources au même endroit.
**Livrables** :
- [ ] Flux trié par date, recherche, sources en échec signalées
- [ ] Tâche de nuit de suppression des entrées anciennes
**Critère de complétion** : une semaine de lecture quotidienne sur la page seule.
**Dépend de** : Phase 2

## Séquence d'exécution

Linéaire

## Paliers MVP

- [ ] **MVP1 — Flux lisible** : phases 1 à 3, l'utilisateur lit toutes ses sources
      sur une page, sans doublon.

## Renvois

- Décisions techniques justifiées (le *pourquoi*) → `adr/`
- Stack technique → CLAUDE.md
- Conventions de code → CLAUDE.md
- État de session courant → progress.md
EOF
    cat > "$1/CLAUDE.md" <<'EOF'
# CLAUDE.md — feed-aggregator

## Stack
- Python 3.12, package manager uv
- FastAPI, httpx, SQLite

## Conventions
- Conventional Commits, tests pytest, ruff pour le lint
- Intégration continue (lint et tests) en place avant la première fonctionnalité
EOF
}

case "$EVAL_ID" in
    preflight-artifact-absent)
        mkdir -p "$CWD"
        ;;

    fallback-uppercase-prd | no-open-questions-section | deferred-branch-in-output)
        mkdir -p "$CWD"
        write_prd_with_tension "$CWD/PRD.md"
        ;;

    output-no-file-written)
        mkdir -p "$CWD"
        write_prd_with_tension "$CWD/prd.md"
        ;;

    spike-routing-indeliberable-branch)
        mkdir -p "$CWD"
        write_prd_with_indeliberable_branch "$CWD/PRD.md"
        ;;

    input-explicit-arg-over-fallback)
        mkdir -p "$CWD/docs/specs"
        write_prd_with_tension "$CWD/PRD.md"
        write_custom_prd "$CWD/docs/specs/custom-prd.md"
        ;;

    plan-contradicts-prd)
        mkdir -p "$CWD"
        write_plan_with_its_prd "$CWD"
        ;;

    *)
        echo "error: unknown eval id '$EVAL_ID'" >&2
        usage
        ;;
esac

echo "$CWD"
