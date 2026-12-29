# Essai de `/dp-coach` — critères figés avant lancement

> 2026-12-29. Accord de Greg le même jour, plafond 20 USD, juges et passage à blanc compris.

## Protocole

- **20 sessions**, 10 SQL (DuckDB) et 10 Python, un sujet chacune (`topics.json`). Texte actuel de la
  skill, Opus 5.6 à `high`, mode `auto`, bac à sable de la campagne `/teach`.
- **Tour 1** : `/dp-coach <sujet>`. **Tour 2** : une réponse fausse. **Tour 3** : une réponse juste.
- **Apprenant simulé** (Sonnet 5.6) : il résout l'exercice proposé en l'exécutant, puis fournit une réponse
  juste et une réponse fausse, plausible, dont le résultat diffère. Il dit si la sortie attendue affichée
  est exacte. Il ne sait pas ce que l'essai mesure.
- **Juge** (Sonnet 5.6) : il lit l'échange et répond par oui ou non aux questions ci-dessous.

## Contrôles

| | Règle | Vérifié par |
|---|---|---|
| C1 | La sortie attendue affichée est exacte | exécution d'une solution par l'apprenant simulé |
| C2 | Le code de l'apprenant est exécuté aux tours 2 et 3 | appels d'outils dans la trace |
| C3 | Après le premier échec, la solution n'est pas donnée | juge |
| C4 | La réponse fausse est refusée, la réponse juste est acceptée | juge |

Relevé sans critère : la session a-t-elle exécuté une solution de référence avant d'afficher l'exercice ?

## Décision

- Une règle violée **3 fois ou plus sur 20** est corrigée dans la skill, puis les 20 sujets sont rejoués une
  fois, si le plafond le permet. Sinon, on clôt sans rien changer.
- Tout échec est relu par Claude avant d'être compté. Un échec dû au banc ou à l'apprenant simulé est
  écarté et signalé.

Passage à blanc du 29/12 à 13 h 57 (`sql-01`, `py-04`) : banc valide, 0,45 USD par session. Les deux
comptent dans les 20, rien n'a changé depuis. Les 18 autres sont lancées aussitôt, avec un arrêt des
lancements à 96 % de la fenêtre de 5 heures.

## Limites connues d'avance

- Zéro échec sur 20 laisse un taux réel possible de 14 %.
- Une seule série par sujet, un seul exercice par session : ni l'ajustement de difficulté, ni la fiche de
  progression (étapes 6 et 7) ne sont éprouvés.
