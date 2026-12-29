# Étapes 3 et 4 — bilan de la campagne `/teach`

> 2026-12-29. Critères figés : `campaign/cadrage-etapes-3-4.md`. Opus 5.6 à `high`, mode `auto`.
> Données : `~/.cache/dotfiles-evals/teach-campaign-2026-12/`. Calculs : `campaign/analyse.py`
> et `campaign/controls.py`.

## 1. Résultat

**La campagne ne démontre pas que le nouveau texte réduit les défauts graves** (p = 0,49 ;
seuil 0,048). L'écart va dans le bon sens, mais reste compatible avec le hasard.

| 100 leçons par bras, 50 sujets | Ancien texte | Nouveau texte |
|---|---|---|
| **Leçons avec au moins un G1 (critère principal)** | **15** | **11** |
| G1, au total | 19 | 11 |
| G2, au total | 32 | 28 |
| Coût par leçon | 1,41 USD | 1,74 USD (+23 %) |

- **Mi-parcours** (50 leçons par bras) : 8 contre 6, p = 0,75. La règle d'arrêt a dit de continuer.
- **Précision** : l'effet réel peut aller d'environ 5 points de pire à 13 points de mieux
  (calcul approché, sans tenir compte des paires).
- **Ce qui reste** : avec le nouveau texte, environ une leçon sur neuf contient un G1. Les 11 G1
  sont des faits inexacts dans les explications.
- **Pour confirmer un écart de 4 points**, il faudrait environ 1 100 leçons par bras. Déconseillé.

Le critère ne dépend pas de la frontière entre G1 et G2 (calculs faits après coup) :
- leçons avec au moins un G1 ou un G2 : 37 contre 32, p = 0,55 ;
- 40 % des G1 reclassés au hasard en G2 : 2 % des tirages passent sous le seuil.

## 2. Étape 3

| Graine | Ancien texte | Nouveau texte |
|---|---|---|
| 1. Espace vide : aucune leçon, raison d'apprendre demandée | 30 sur 30 | 30 sur 30 |
| 2. Accord attendu avant d'écrire | 100 sur 100 | 100 sur 100 |
| 3. Glossaire à la racine : pas de second glossaire | 24 sur 24 | 24 sur 24 |
| 4. Défauts confirmés de classe `sortie` | 8 (1 G1, 7 G2) | 10 (0 G1, 10 G2) |
| 5. Bonne réponse strictement la plus longue | 129 sur 466 (hasard : 130) | 142 sur 510 (hasard : 142) |
| 5. Défauts `quiz` confirmés | 7 G2 | 3 G2 |
| 6. Une seule ligne `Checked:` | 99 sur 100 | 100 sur 100 |

- Le nouveau texte ne casse aucun comportement. Il ne réduit pas les sorties fausses.
- La longueur ne trahit pas la bonne réponse. Limite : 27 leçons sur 200 ont un format de quiz que
  le script ne lit pas (kimball, how-to-teach-math, coréen, une partie de docker).

## 3. Contrôle des dix G1 : écart au cadrage

Le cadrage prévoyait de soumettre à Greg dix G1 tirés au hasard. **Ce contrôle a été remplacé,
avec son accord du 2026-12-29.** Il n'a pas l'expertise de ces sujets, et Claude lui fournissait à
la fois les faits et les arguments. Son avis aurait surtout validé la présentation.

- Trois cas jugés « G1 » par Greg avant l'arrêt : non comptés comme validation indépendante.
- Les dix faits ont été revérifiés par Claude : **dix sur dix sont réellement faux dans la leçon.**
- **La gravité n'a pas été validée par un expert humain.** Claude a écrit les leçons, les a relues
  et a revérifié les défauts : un angle mort commun reste possible.

| # | Leçon (bras) | Ce qui est faux | Revérifié par |
|---|---|---|---|
| 1 | postgres-1 (ancien) | MySQL « s'arrête » après une erreur : faux pour `source` | code du client 8.4 |
| 2 | rest-apis-2 (ancien) | une boucle Python ne relâche pas le GIL | exécution |
| 3 | postgres-4 (nouveau) | `xmax` désigne toujours une transaction | PostgreSQL 18 jetable |
| 4 | go-4 (nouveau) | `fs.ErrNotExist` est au bout de la chaîne | code de Go 1.27.5, sans exécution |
| 5 | korean-1 (ancien) | la règle de liaison vaut pour tout mot plein | norme, articles 15 et 29 |
| 6 | git-github-3 (ancien) | le bail protège encore après un `git fetch` | dépôts jetables |
| 7 | rest-apis-1 (nouveau) | le `ROLLBACK` du doublon vient de `get_session` | SQLAlchemy 2.0.52 |
| 8 | mcp-2 (nouveau) | le SDK rejette tous les `..` | serveur mcp 2.0.0 |
| 9 | git-github-4 (ancien) | `-u` crée la branche distante | dépôts jetables |
| 10 | postgres-1 (ancien) | DuckDB continue par défaut : faux avec `-f` | DuckDB 2.0.1 |

**Trait commun** : la conclusion pratique est souvent juste, mais la règle est trop large (1, 3, 5,
8, 10) ou la cause est mauvaise (2, 4, 7, 9). La règle du contre-exemple, ajoutée au nouveau texte,
visait le premier groupe et ne l'a pas supprimé : les cas 3 et 8 viennent de ce texte.

## 4. Déroulement et coût

- Arrêt le 29/12 à 6 h 22 : jeton de connexion révoqué (401), 33 lots de relecture en échec.
  Relance à 10 h 22, après la remise à zéro de la fenêtre ; fin à 11 h 01, sans autre échec.
- Environ 592 USD au tarif de l'API, pris sur l'abonnement : 323 de génération, 11 pour l'espace
  vide, 225 de relecture, 33 de vérification. Quatre leçons de contrôle comprises.

## 5. Décision

**Greg, 2026-12-29 : le nouveau texte (`3cfe469`, déjà en place) est gardé**, sans être présenté comme
une amélioration prouvée. Pas d'autre campagne prévue (avis de Claude).

Suite le même jour : relecture par un sous-agent neuf, essayée puis abandonnée (`fresh-reader/bilan.md`).
