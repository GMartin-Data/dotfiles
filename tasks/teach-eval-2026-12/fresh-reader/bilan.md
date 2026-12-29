# Essai du relecteur neuf — bilan

> 2026-12-29. Critères : `cadrage.md`. Données : `fresh/` et `fresh-check/` dans
> `~/.cache/dotfiles-evals/teach-campaign-2026-12/`. Texte testé : `skills-fresh/`, même dossier.

## Verdict : abandon, critère non rempli

| Critère figé | Seuil | Résultat |
|---|---|---|
| G1 connus bien corrigés | au moins 15 sur 30 | **28 sur 30** (1 partiel, 1 inchangé) |
| G1 nouveaux introduits par les corrections | 0 | **3**, dans 3 leçons sur 30 |

Le cadrage prévoit alors l'abandon, sans deuxième version ni nouvelle campagne. `/teach` n'a pas été
modifiée.

## Les trois G1 nouveaux, revérifiés par Claude

| Leçon | Phrase ajoutée | Pourquoi elle est fausse |
|---|---|---|
| git-github-4 | `git log HEAD..@{u}` liste ce qu'un push forcé effacerait | Si l'upstream est `origin/main`, la liste est vide alors que le commit d'un collègue va disparaître. Reproduit en dépôts jetables. |
| postgres-1 | « `\timing` mesure toute ton attente » | L'affichage par `psql` n'est pas compté : 0,3 s annoncées pour 1,55 s réelles. Reproduit, PostgreSQL 18. |
| airflow-for-dbt-1 | pour éviter le verrou, ne pas lancer de backfill pendant un run planifié | Les runs du backfill se gênent entre eux : 10 à la fois par défaut (code d'Airflow 3.3.1). |

Le troisième est discutable comme défaut « nouveau » : c'est aussi le G1 connu compté « partiel ». Sans
lui, il en reste deux, et le critère n'est toujours pas rempli.

## Pourquoi le critère n'est pas trop sévère

L'essai porte sur des leçons choisies parce qu'elles ont un défaut grave. Une leçon ordinaire n'en a un
que dans 11 % des cas, mais elle serait presque toujours modifiée (29 leçons sur 30 l'ont été). Au rythme
observé, 100 leçons ordinaires perdraient au plus une dizaine de G1 et en gagneraient une dizaine.
Estimation très imprécise : 3 cas sur 30 donnent un taux réel entre 2 et 27 %, et les 4 leçons sans
défaut connu n'en ont reçu aucun.

## À retenir

- **Trouver fonctionne, réécrire est risqué.** Un relecteur neuf retrouve presque tous les défauts
  connus (maximum optimiste : ils avaient été trouvés par le même modèle). Les nouveaux défauts viennent
  des explications ajoutées en corrigeant.
- **Coût** : 1,48 USD en moyenne par leçon (0,87 à 2,33), près de trois fois les 0,55 USD annoncés.
- 12 G2 nouveaux, dont un dans une leçon sans défaut connu.
- Dépense totale : 61,9 USD pour un plafond de 60 ; les sessions déjà lancées ont fini.
- Piste non testée, notée sans suite prévue : faire supprimer ou restreindre la phrase fausse, au lieu
  de la réécrire et de l'enrichir.
