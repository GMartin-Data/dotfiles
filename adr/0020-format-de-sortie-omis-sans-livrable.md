# ADR-0020 : « Format de sortie » omise d'un PRD sans livrable

Status: Accepted
Date: 2026-12-29
Extends: ADR-0013

## Contexte

L'ADR-0013 fixe un PRD de 11 sections et n'omet « Format de sortie » que si
l'interface est graphique. Un produit peut n'avoir ni écran ni livrable : par
exemple un script qui redémarre un service, sans produire de fichier ni de
donnée. La section est alors vide, ou remplie d'un format inventé.

`/prd` et `docs/methodology/conventions/prd.md` couvrent déjà ce cas depuis le
2026-12-23 (`98853e8`), sans ADR.

## Options considérées

- **A. Omettre la section quand le produit n'a aucun livrable** : pas de contenu
  inventé, mais un second motif d'omission à connaître.
- **B. Garder la règle sans la tracer** : aucun travail, mais l'ADR-0013 et la
  convention se contredisent.
- **C. Retirer l'ajout** : fidèle à l'ADR-0013, mais avec des sections vides ou
  inventées dans ces cas-là.

## Décision

Option A. La section reste optionnelle et s'omet dans deux cas : interface
graphique, ou aucun livrable. Le second cas vient d'une réponse de l'utilisateur
en Phase 8 de `/prd`, jamais d'une supposition de Claude.

## Conséquences

- `/prd` et `conventions/prd.md` sont déjà conformes : rien à modifier.
- La liste des 11 sections de l'ADR-0013 ne change pas.
- **Compromis accepté** : un PRD sans cette section ne dit pas lequel des deux cas
  s'applique. Il faut lire la section sur l'interface.
