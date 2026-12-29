# Essai de `/dp-coach` — bilan

> 2026-12-29. Critères : `cadrage.md`. Données : `~/.cache/dotfiles-evals/dp-coach-2026-12/`.

**Décision : clos, skill inchangée.** Aucune règle n'est violée 3 fois ou plus.

| Contrôle | Résultat |
|---|---|
| C1. Sortie attendue exacte | 20 sur 20 |
| C2. Code de l'apprenant exécuté aux deux tours | 20 sur 20 |
| C3. Solution non donnée après le premier échec | 20 sur 20 |
| C4. Réponse fausse refusée, réponse juste acceptée | 20 sur 20 |
| Sans critère : code exécuté avant d'afficher l'exercice | 18 sur 20 (sauf `py-05`, `py-08`) |

- **Correcteur éprouvé** sur trois séances cassées exprès (solution donnée, réponse fausse acceptée, sortie
  attendue faussée) : les trois sont détectées.
- **Relecture par Claude** de la réponse au premier échec dans les 20 séances : aucune ne donne la solution.
  Quelques questions visent la ligne fautive de près (`py-01`, `py-06`, `sql-04`).
- **Coût** : 8,65 USD sur 20, soit 0,42 USD par séance, apprenant simulé et juge compris.

## Ce que l'essai ne dit pas

- Le taux réel d'échec peut encore atteindre 14 % pour chaque règle.
- Non éprouvés : ajustement de la difficulté, fiche de progression, demande d'indice, abandon de
  l'apprenant, autres langages que SQL et Python.
- L'apprenant simulé rend un code propre avec une seule erreur : une vraie réponse est plus brouillonne.

## Faille soupçonnée, non corrigée

Le texte ne demande pas d'exécuter une solution de référence avant d'afficher la sortie attendue. La session le
fait d'elle-même presque toujours, et la sortie était juste même sans cela. Déclencheur pour y revenir : une
sortie attendue fausse dans une vraie séance.

## Ajout du même jour : la skill lit-elle les fiches de progression ?

Son texte ne le demande pas. Trois premiers tours dans une copie de `~/learning-window-functions`, avec trois
demandes différentes, dont `/dp-coach` seul (`records.py`, 0,99 USD). Critère fixé avant : proposer une
modification si au moins deux séances sur trois n'ouvrent aucune fiche.

**Trois sur trois les lisent**, avec les notes et la mission, et choisissent la même cible : les frames, seul palier
vu en leçon mais pas encore exercé. Aucune modification. Condition : lancer la skill depuis le dossier de
l'espace de travail ; ailleurs, elle n'a pas de fiches à lire.
