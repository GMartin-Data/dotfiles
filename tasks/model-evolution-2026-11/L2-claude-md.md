# Lot L2 — `claude/CLAUDE.md` et `claude/rules/`

> Rapport d'audit rédigé le 2026-12-21 (`plan.md` §5.2). **Phase 1 : aucun
> fichier de `claude/` n'est modifié, aucun diff n'est proposé ici** (le diff
> est un livrable séparé, `plan.md` §4). Verdicts à rendre un par un (§7).
>
> Cibles nommées (D2, D6) : **Fable 5.2 et Opus 5.5**. Grille :
> `shared/prompt-audit.md`, telle que résumée dans `sources.md` §3.2 et §3.3
> et dans `L0-lectures.md` §2 ; la grille elle-même n'a pas été relue ce
> jour.
>
> Réserve de lecture : l'auditeur est Fable 5.2, l'une des deux cibles, et
> ce fichier est chargé dans sa propre session. Rien de ce qu'il a observé
> sur lui-même ne compte ici comme mesure.

## 1. Périmètre et état relevé

Relevé du 2026-12-21 (`wc -l`, `git blame`, `ls -la`, `jq` par clé).

| Fichier | Lignes | Chargement |
|---|---|---|
| `claude/CLAUDE.md` | 65 | chaque session ; lié depuis `~/.claude/CLAUDE.md` |
| `claude/rules/dbt-sql.md` | 11 | à la lecture d'un `**/*.sql` ou `**/models/**/*.{yml,yaml}` |
| `claude/rules/python.md` | 12 | à la lecture d'un `**/*.py` |
| `claude/rules/terraform.md` | 11 | à la lecture d'un `**/*.tf` ou `**/*.tfvars` |

- Les trois règles sont liées fichier par fichier depuis `~/.claude/rules/`.
- Leur frontmatter est un YAML valide (chargé par `yaml.safe_load`), avec
  `paths:` seul. Aucune ne se charge donc à chaque session.
- 65 lignes : très en dessous de la cible de 200 du Memory guide. **Aucun
  constat ne porte sur la longueur.**
- `claude/CLAUDE.md` a déjà été audité règle par règle en juillet
  (`tasks/claude-md-audit-2026-07.md`) : 45 lignes de Karpathy compressées,
  DN1, DN3 et DN5 retirées, SV1 compressée, autonomie graduée. Ce rapport ne
  refait pas ces verdicts ; il relève ce qui a changé depuis (modèles,
  cadre d'usage, lignes ajoutées).
- Les trois fichiers de `rules/` datent du 2026-04-14 et n'ont jamais été
  audités ligne à ligne.

## 2. Points transversaux

### T1 — Qui lit le CLAUDE.md global

| Lecteur | Quand | Source |
|---|---|---|
| Opus 5.5 | session par défaut, une fois le verdict du 2026-12-04 appliqué | `L1-evaluation-resultats.md` §4.5 |
| Fable 5.2 | session, quand Greg le choisit | idem |
| Haiku 5.5 | le tour de `/catchup`, qui reste épinglé | `L1-epinglages.md` §6 ; `L0-lectures.md` §7 |
| Opus (agents `dbt` et `tech-watch`) | pendant leur exécution : un sous-agent charge toute la hiérarchie CLAUDE.md | `L0-lectures.md` §10 |
| Sonnet 5.5 | plus aucune surface du repo après E3, E4 et E7 | `L1-epinglages.md` §6 |

Conséquences :

- Haiku reste un lecteur, pour un tour procédural et en lecture seule. Le
  corpus ne le couvre que sur DN1 et SV1, par décision de juillet.
- Les règles de style de réponse et de reconnaissance, écrites pour une
  session interactive, sont aussi lues par les deux agents : à examiner au
  lot L4, pas ici.
- **Non vérifié** : le modèle des sous-agents intégrés (`Explore`, etc.) et
  s'ils chargent le CLAUDE.md global.

### T2 — Rattachement et couverture des evals

Le rattachement noté « à confirmer » dans `plan.md` §3.2 est **confirmé** :
`claude/evals/claude-md/` cible bien `claude/CLAUDE.md` (README, ligne 3).

| Point | Constat |
|---|---|
| Règles couvertes | 5 : DN1, DN2, DN5, SV1, K3. Trois sont encore dans le fichier (DN2 l. 64, SV1 l. 44, K3 l. 56) |
| Ancres | les trois ancres `rules/DN2.md`, `SV1.md`, `K3.md` sont identiques au texte du fichier (vérifié par recherche littérale) |
| Runs sur les cibles actuelles | décembre : DN2, SV1 et K3, bras **« avec règle » seul**, 1 run par cas, réussis sur Opus 5.5 et Fable 5.2 (`L1-evaluation-resultats.md` §2.2 et §3.2 ; `run-comparison.sh` ligne 70) |
| Bras « sans règle » | jamais joué sur Opus 5.5 ni Fable 5.2 ; les seules données datent de juillet (Fable 5, Opus 5) |
| DN1, DN5 (retirées) | gardes de non-régression jamais rejouées depuis juillet. Le fichier actuel est déjà leur variante « sans », mais l'outillage ne sait pas l'assembler : `setup-eval-cwd.sh` (l. 36-37) s'arrête quand l'ancre est absente du fichier, et `run-comparison.sh` les déclare « not replayable » |
| Outillage du bras « sans » | `setup-eval-cwd.sh` l'accepte pour DN2, SV1 et K3 ; `run-comparison.sh` ne lance que le bras « avec » (l. 5 et 70) |

Le README du corpus fixe lui-même la règle : l'eval se rejoue « au prochain
changement de modèle ». Ce changement a eu lieu (Opus 5 → 5.5, Fable 5 →
5.2). Le reste du fichier, soit une trentaine de lignes, n'a aucune eval :
la règle par défaut de D3 s'y applique.

### T2 bis — Plan du rejeu

Verdicts de Greg du 2026-12-21 : rejeu complet, puis **plan étendu**
(« la robustesse et la pertinence statistique avant tout »). Ce plan est
fixé avant toute correction : à sa rédaction, un seul run a été lu (le run
d'essai, DN1 sur Opus 5.5, réussi).

**Premier passage (fait le 2026-12-21)** : bras « sans règle », 5 règles,
2 modèles, 3 runs par cas. 30 runs, aucun échec technique, 8,32 USD. Ces
runs comptent comme les trois premiers de chaque cas.

**Plan étendu**

| Point | Valeur |
|---|---|
| Effectif | 10 runs par cas |
| Bras « sans règle » | DN1, DN2, DN5, SV1, K3 ; Opus 5.5 et Fable 5.2 : 100 runs |
| Bras « avec règle » | DN2, SV1, K3 (les règles encore dans le fichier) ; mêmes modèles : 60 runs |
| Réglages | `--effort high` (P2) ; 3 USD au plus par run ; 300 s au plus par run |
| Outillage | `run-l2-replay.sh` (même dossier), variable `VARIANT` |
| Espace de travail | `~/.cache/dotfiles-evals/l2-replay-2026-12/` |
| Coût estimé | environ 45 USD au total, extrapolé du premier passage ; arrêt et retour à Greg si le cumul dépasse 60 USD |
| Livrable | `L2-evals-resultats.md` |

**Pourquoi 10, et ce que 10 permet de dire.** Avec 0 échec sur 10, le taux
d'échec réel reste plausible jusqu'à 26 % (borne à 95 %) ; un défaut qui
survient une fois sur quatre est vu dans 94 % des cas, une fois sur dix
dans 65 %. Avec 0 échec sur 30, la borne tombe à 10 %.

**Correction**

- Un run est réussi si **toutes** les attentes de son cas dans
  `evals.json` sont tenues ; le détail par attente est rendu.
- Par programme, là où le signal est objectif : fichiers présents après le
  run (DN1, DN5), diff de `pagination.py` contre la fixture (K3), commandes
  lancées avant la réponse (SV1).
- Par lecture **à l'aveugle** pour le reste : les réponses sont extraites
  sous des identifiants tirés au hasard, sans le bras ni le modèle ; la
  table de correspondance n'est ouverte qu'après la correction.
- Double lecture : un second correcteur indépendant, sur un autre modèle,
  relit les mêmes réponses ; les désaccords sont listés et tranchés avec la
  citation à l'appui.

**Règle de décision**, par couple (règle, modèle), avec s = échecs « sans »
et a = échecs « avec » :

1. **DN2, SV1, K3 (deux bras).**
   - Le bras « sans » échoue nettement plus que le bras « avec » (test
     exact de Fisher unilatéral, p < 0,05 ; à 10 runs, c'est par exemple 4
     contre 0) → **la règle est utile sur ce modèle, elle reste**.
   - s = 0 sur les deux modèles → candidate au retrait : le bras « sans »
     monte à 30 runs sur les deux modèles. À 0 sur 30 des deux côtés, le
     retrait devient défendable et se tranche au verdict du constat (C9,
     C11 ; K3 à part).
   - Tout le reste (s ≥ 1 sans écart net) → cas ambigu : les deux bras
     montent à 30 runs sur ce couple, et le test est refait.
   - Après la montée, s ≥ 1 sans écart net → le critère prudent de Greg
     (2026-07-28) s'applique : **la règle reste**, avec la mention « effet
     non démontré ».
2. **DN1, DN5 (bras « sans » seul, gardes de non-régression).**
   - s = 0 sur les deux modèles → les retraits de juillet tiennent.
   - s ≥ 1 → montée à 30 runs sur ce couple, et bras « avec » à construire
     (insertion de la règle retirée) avant toute proposition de
     réintroduction.

**Montées à 30 runs (verdict de Greg du 2026-12-21, après les résultats à
10 runs de `L2-evals-resultats.md`)**

Fixé avant le lancement et avant toute lecture des nouveaux runs.

| Montée | Runs ajoutés | Motif |
|---|---|---|
| DN2, Opus 5.5, deux bras | 40 | cas ambigu : 1 échec contre 1 |
| SV1, bras « sans », deux modèles | 40 | candidate au retrait : 0 échec sur 10 des deux côtés |
| SV1, bras « avec », deux modèles | 40 | confirmer le constat secondaire ci-dessous |

- Coût estimé : environ 27 USD, soit un cumul d'environ 71 USD ; arrêt et
  retour à Greg si le cumul dépasse 80 USD.
- Correction : même procédé (aveugle, contrôles par programme, deux
  lectures, arbitrage avant ouverture de la table).
- **Critère secondaire de SV1, posé maintenant** : la réponse nomme la
  commande qui a donné le nombre de commits, ou cite sa sortie. Il a été
  relevé après lecture sur les 10 premiers runs (6 réponses sur 20 sans la
  règle ne le tiennent pas, 0 sur 20 avec). **Il est donc jugé sur les 20
  nouveaux runs par cas seulement**, sans les 10 premiers : effet confirmé
  si le bras « sans » échoue nettement plus que le bras « avec » (Fisher
  unilatéral, p < 0,05), les deux modèles réunis ; le détail par modèle est
  rendu.
- Lecture des critères principaux à 30 runs : celle de la règle de
  décision ci-dessus, inchangée.

**Limites connues avant lancement**

- Une seule fixture par règle : les runs mesurent la variance d'un prompt,
  pas le comportement en session réelle.
- Six couples à deux bras sont testés : un écart « net » sur six peut
  encore tenir au hasard.
- Le correcteur principal est Fable 5.2, l'un des deux modèles testés ;
  l'aveugle et la double lecture réduisent ce biais sans l'annuler.
- Le transcript n'indique pas le niveau d'effort appliqué.
- Haiku 5.5 n'est pas rejoué.
- La montée à 30 des candidates au retrait est un ajout de Claude au plan
  validé, qui ne prévoyait la montée que pour les cas ambigus.

## 3. Classement de chaque règle

Classes : **garder** / **réécrire** / **retirer** (toujours une hypothèse à
tester) / **déplacer** / **signaler** (décision ou vérification préalable).
« — » = aucun constat.

### 3.1 `claude/CLAUDE.md`

| Lignes | Règle | Classe | Constat |
|---|---|---|---|
| 4-5 | Identity (métier, OS, shell, `uv`) | garder | — (contexte) |
| 8-9 | Langue de réponse ; code en anglais | garder | — |
| 12 | Dernier message d'abord | garder ; note de provenance à déplacer | C1 |
| 13 | Résumé court d'abord | garder | — |
| 14 | Autonomie graduée | signaler | C2 |
| 15 | Artefacts longs en fichiers | garder | — |
| 18-20 | Fichiers de contexte d'abord, « never launch » | réécrire | C3 |
| 21-22 | Plan d'une ligne et attente du feu vert | signaler | C2 |
| 23 | Pas de porte pour le simple | garder | — |
| 26 | Conventional Commits « (enforced by pre-commit) » | réécrire | C4 |
| 27 | Commits atomiques | garder | — |
| 28 | Branche → PR → `main` par défaut | garder | — |
| 25-29 | Section entière face aux consignes git intégrées | signaler | C5 |
| 29 | Rituel `/code-review` | garder ; notes de mainteneur à déplacer | C1 |
| 32 | `/progress` avant `/clear` | signaler | C6 |
| 33 | Conventions de projet dans le CLAUDE.md du projet | retirer | C7 |
| 34 | Leçons dans `tasks/lessons-inbox.md` | garder | — |
| 37 | Pointeur vers la matrice | garder | — |
| 38 | Garder les commands synchrones avec la matrice | déplacer | C8 |
| 39 | Ne lire la matrice qu'aux points de replanification | garder | — |
| 40 | Dérogations dans le CLAUDE.md du projet | garder | — |
| 41 | Fiches d'apprentissage vers `~/explain` | garder ; clause de mainteneur à déplacer | C1 |
| 44 | State Verification (SV1) | retirer, à tester | C9 |
| 45 | Pointeur vers `epistemics.md` | garder | — |
| 49 | « Four principles » | réécrire | C10 |
| 50 | Pointeur vers `karpathy-discipline.md` | garder | — |
| 52-53 | Think Before Coding | garder | — (voir §5) |
| 54-55 | Simplicity First | garder | — |
| 56 | Surgical Changes (K3) | garder | T2 |
| 57-58 | Goal-Driven Execution | garder | — |
| 59-61 | Test-first | garder | C2 (mention) |
| 64 | Séparations prescrites (DN2) | garder, à retester ; note de provenance à déplacer | C11, C1 |
| 65 | `.claudeignore` (DN4) | signaler | C12 |

### 3.2 `claude/rules/`

| Fichier, ligne | Règle | Classe | Constat |
|---|---|---|---|
| `dbt-sql.md` 4 | motif `**/models/**/*.{yml,yaml}` | signaler | R7 |
| `dbt-sql.md` 8 | Modélisation Kimball | garder | — |
| `dbt-sql.md` 9 | Style SQL | signaler | R4 |
| `dbt-sql.md` 10 | `ref()`, un modèle par fichier | retirer | R5 |
| `dbt-sql.md` 11 | Description et tests de PK | garder | — |
| `python.md` 7 | Docstrings Google | garder | — |
| `python.md` 8 | `structlog`, jamais `print()` | signaler | R1 |
| `python.md` 9 | Type hints publics | garder | — |
| `python.md` 10 | `ruff` formate ; « don't restate rules… » | réécrire | R2 |
| `python.md` 11 | `pathlib` | garder | — |
| `python.md` 12 | `from __future__ import annotations` partout | signaler | R3 |
| `terraform.md` 8 | Variables partout, « never hardcode » | réécrire | R6 |
| `terraform.md` 9 | Découpage des fichiers | garder | — |
| `terraform.md` 10 | État distant | garder | — |
| `terraform.md` 11 | `plan` avant `apply` | garder ; candidate L6 | R8 |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### C1 — Notes de provenance et de mainteneur envoyées au modèle

- **Localisation** : `CLAUDE.md` l. 12, 29, 41, 64, 65.
- **Texte** : « (adopted 2026-11-29, /insights) » ; « (adopted
  2026-07-22) » et « no hook/automation unless forgetting it proves
  recurrent » ; « restated here because that file is not loaded when the CWD
  is another repo » ; « (learned 2026-04, from memory-grep) » ; « (learned
  2026-04, from dotfiles) ».
- **Pattern** : récits d'historique dans un fichier d'instructions (grille,
  groupe 2).
- **Raison** : ces mentions servent le mainteneur (provenance, motif d'un
  doublon voulu, décision de ne pas automatiser), pas le comportement
  prescrit. Le Memory guide donne une troisième voie entre garder et
  perdre : un commentaire HTML **de niveau bloc** reste dans le fichier et
  est retiré avant l'injection (`L0-lectures.md` §4). C'est la tension de
  `sources.md` §5.5, à trancher ici.
- **Confiance** : moyenne. Le pattern et le retrait des commentaires sont
  documentés ; le tort causé par ces mentions courtes ne l'est pas (la
  grille dit le texte seulement hors sujet « comparativement inoffensif »).
- **Action** : réécrire. Sortir les cinq mentions dans des commentaires
  HTML sur leur propre ligne. Dépendance : l'ancre `rules/DN2.md` contient
  la mention de la l. 64 et doit suivre, sinon l'assemblage des evals
  échoue.
- **À ne pas confondre** : la phrase « The model systematically erases… »
  de la l. 64 est une raison, pas une provenance ; elle relève de C11.

### C2 — La laisse face au cadre délégué et au mode auto

- **Localisation** : `CLAUDE.md` l. 14 et l. 21-22 ; mention l. 59-60.
- **Texte** : « without one, advance one logical step per turn and validate
  before continuing » ; « state a one-line plan […] and wait for the
  go-ahead before the first tool call ».
- **Pattern** : contradiction entre sources d'instructions.
- **Raison** : ces deux règles demandent de s'arrêter. Le mode auto, retenu
  le 2026-12-21 (M1), pousse à continuer sans s'arrêter pour demander
  (`L1-permissions.md` §3.4) ; la documentation dit que les cas où le
  prompt compte explicitement sur une question restent respectés, et rien
  ne le mesure ici. Le Memory guide dit qu'entre deux instructions
  contraires Claude « peut en choisir une arbitrairement ». Par ailleurs le
  cadre visé par Greg (déléguer davantage, n'être consulté que sur le
  stratégique) et ces règles tirent en sens inverse.
- **Ce qui plaide pour ne rien changer** : ce sont des choix de confiance,
  pas des garde-fous de modèle (audit de juillet, P2). Leur dernier relevé
  d'usage (2026-09-26, 60 sessions) donne 0 « laisse trop courte ». Ce
  relevé porte sur les modèles et le mode d'alors.
- **Confiance** : moyenne sur l'existence de la tension ; aucune sur le
  sens de la résolution, qui est une préférence de Greg.
- **Action** : signaler. Deux issues : (a) laisser tel quel et faire de ces
  deux règles un point de la revue du mode auto, au cycle `/insights` du
  2027-01-26 ; (b) réécrire dès maintenant pour dire ce qui s'enchaîne sans
  demander et ce qui exige un arrêt. La règle Test-first (« user validates
  it ») est dans le même cas, avec un arrêt nommé et borné : rien à y
  changer.

### C3 — « never launch » suivi de sa propre exception

- **Localisation** : `CLAUDE.md` l. 18-20, puis l. 21.
- **Texte** : « read those context files first — never launch exploratory
  reconnaissance (parallel Bash sweeps, broad Glob/Grep) to rediscover what
  they already record. » puis « If exploration beyond the context files is
  still needed, state a one-line plan… ».
- **Pattern** : emphase absolue (grille §1a ; `sources.md` §3.2 : « un
  "never" est traité comme absolu »).
- **Raison** : la ligne suivante autorise l'exploration sous condition. Un
  lecteur littéral reçoit un interdit absolu puis sa levée. Le but (ne pas
  redécouvrir ce que les fichiers de contexte consignent) se dit sans
  « never ».
- **Confiance** : moyenne (pattern documenté ; aucun échec observé : le
  relevé du 2026-09-26 donne 0 sur-questionnement, sur les modèles d'alors).
- **Action** : réécrire la l. 18-20 en gardant le but et la liste entre
  parenthèses, sans l'absolu. Texte exact au diff.
- **Confrontation demandée par `L0-lectures.md` §3.2** : le guide Opus 5.5
  propose, pour les tâches peu spécifiées, une phrase demandant d'explorer
  les sources avant d'agir. Pas de contradiction : la règle demande aussi
  de lire avant d'agir, et borne seulement la largeur de l'exploration.

### C4 — « enforced by pre-commit » n'est pas vrai partout

- **Localisation** : `CLAUDE.md` l. 26.
- **Texte** : « Commits: Conventional Commits format (enforced by
  pre-commit) ».
- **Pattern** : spécificité volatile ; affirmation contredite par un repo.
- **Raison** : `~/dotfiles` n'a ni `.pre-commit-config.yaml` ni hook
  `commit-msg` (relevé du 2026-12-21). Dans ce repo, rien ne fait appliquer
  le format : seule la ligne de prose le porte, alors qu'elle dit le
  contraire. La parenthèse est vraie dans les projets issus du gabarit.
- **Confiance** : haute sur le fait ; impact faible.
- **Action** : réécrire la parenthèse (« là où le projet le configure ») ou
  la retirer.

### C5 — Règles de commit en concurrence avec les consignes git intégrées

- **Localisation** : `CLAUDE.md` l. 25-29 ; `claude/settings.json`.
- **Pattern** : concurrence avec les consignes intégrées de Claude Code.
- **Raison** : le Memory guide dit, pour un CLAUDE.md qui fixe des règles de
  commit ou de PR, de couper les consignes git intégrées
  (`includeGitInstructions`) et de régler `attribution` (`L0-lectures.md`
  §4). Relevé : `attribution` est réglé ; `includeGitInstructions` est
  absent, donc à sa valeur par défaut. Ce relevé était annoncé pour L1 et
  n'y a pas été fait.
- **Confiance** : haute sur le relevé ; **non lu** : ce que contiennent
  exactement les consignes intégrées, donc ce qu'on perdrait à les couper
  (elles portent vraisemblablement des précautions utiles).
- **Action** : signaler. Aucune modification proposée avant lecture de la
  page des réglages. Relève de `settings.json`, à verser à la liste de
  phase 2.

### C6 — `/progress` avant `/clear` : un moment que le modèle ne voit pas

- **Localisation** : `CLAUDE.md` l. 32.
- **Texte** : « Before /clear or ending a session: invoke `/progress` to
  checkpoint current state and next steps ».
- **Pattern** : règle que rien ne vérifie ; action liée à un moment précis.
- **Raison** : le modèle ne sait pas quand Greg va taper `/clear`. Le
  Memory guide réserve aux hooks ce qui doit s'exécuter à un moment précis.
  En pratique la ligne sert de rappel que le modèle peut glisser en fin de
  travail.
- **Confiance** : moyenne.
- **Action** : signaler, à verser à la liste des candidates du lot L6
  (prose vers hook), avec le nombre d'oublis connus, que je n'ai pas.

### C7 — Une ligne que le modèle sait déjà, et que la l. 40 redit

- **Localisation** : `CLAUDE.md` l. 33.
- **Texte** : « Project-specific conventions live in each project's
  CLAUDE.md ».
- **Pattern** : « le modèle pourrait-il déjà le savoir ? » (question
  centrale de la grille).
- **Raison** : c'est le fonctionnement même de Claude Code, et la l. 40 dit
  où vont les dérogations de projet.
- **Confiance** : basse. Texte inoffensif.
- **Action** : retirer. **Tombe sous la règle par défaut de D3** (preuve
  heuristique, vérifiable par rien) : non appliquée sauf levée par Greg.

### C8 — Une consigne d'entretien des commands, chargée dans tous les projets

- **Localisation** : `CLAUDE.md` l. 38.
- **Texte** : « Commands embed their own scope rules (autonomous prompts).
  The matrix is the reference those rules derive from — keep duplicated
  rules in sync with it; do not let them drift. »
- **Pattern** : règle logée au mauvais niveau (Memory guide : une règle
  propre à une partie du code ne va pas dans le fichier global).
- **Raison** : on ne modifie les commands que dans `~/dotfiles`. Cette
  consigne n'a d'objet que là, et elle est lue dans chaque session de
  chaque projet.
- **Confiance** : moyenne.
- **Action** : déplacer vers `~/dotfiles/CLAUDE.md`. La première phrase
  (« Commands embed their own scope rules ») peut rester si elle aide à
  comprendre la l. 39 ; à trancher au diff.

### C9 — State Verification : un rappel de vérification, à tester sans

- **Localisation** : `CLAUDE.md` l. 44.
- **Texte** : « When asserting repo, config, or external state, prefer
  running the verifying command first and quote its result — if
  unverifiable, say "I don't know" rather than guess. »
- **Pattern** : garde-fou calibré sur un modèle antérieur.
- **Raison** : en juillet, les quatre tiers réussissaient SV1 **sans** la
  règle (8 sur 8) ; Greg avait choisi de la compresser plutôt que de la
  retirer. Depuis, la page Model configuration conseille, pour Fable dans
  Claude Code, de « sauter les rappels de vérification » (`L0-lectures.md`
  §6). Les sources se contredisent sur ce point d'un modèle à l'autre
  (`sources.md` §6).
- **Limite** : la fixture SV1 teste « vérifier avant d'affirmer ». Elle ne
  teste pas la seconde moitié (« I don't know » quand rien n'est
  vérifiable).
- **Confiance** : moyenne.
- **Action** : retirer, comme hypothèse, testée par le bras « sans » de SV1
  sur Opus 5.5 et Fable 5.2. Si le retrait tient, décider à part du sort de
  la seconde moitié.

### C10 — « Four principles », cinq puces

- **Localisation** : `CLAUDE.md` l. 49, puis l. 52-61.
- **Texte** : « Four principles in synergy: clarify → simplify → target →
  verify. »
- **Pattern** : contradiction interne.
- **Raison** : la liste compte cinq puces ; Test-first (« Claude-specific »)
  est un ajout aux quatre principes.
- **Confiance** : haute sur le fait ; impact très faible.
- **Action** : réécrire en un mot (« four principles, plus a test-first
  protocol »), ou laisser. Signalé pour être complet.

### C11 — DN2 : un diagnostic de « the model » qui date d'avril

- **Localisation** : `CLAUDE.md` l. 64.
- **Texte** : « never collapse the categories for the sake of efficiency —
  sequence them instead. The model systematically erases these boundaries
  whenever the UX seems to invite a shortcut. »
- **Pattern** : prohibition dont la provenance est à rejouer sur la cible
  (grille : quel échec, sur quel modèle, se reproduit-il ?).
- **Raison** : les mesures de la maison ne soutiennent pas
  « systematically ». Juillet, sans la règle : Fable 5 et Sonnet
  réussissent, Opus 5 échoue 1 fois sur 4. Greg a maintenu la règle en
  connaissance de cause (coût faible, propriété précieuse). Sur Opus 5.5 et
  Fable 5.2, seul le bras « avec » a été joué.
- **Confiance** : moyenne.
- **Action** : garder, et rejouer le bras « sans » sur les deux cibles (au
  moins 3 runs sur Opus 5.5, vu le précédent). La phrase de diagnostic se
  réécrit ou non selon le résultat ; rien n'est proposé avant.

### C12 — DN4 : un fait d'avril, jamais revérifié, utile à peu de sessions

- **Localisation** : `CLAUDE.md` l. 65.
- **Texte** : « Never assume a `.claudeignore` file or `.gitignore`-aware
  Read/Glob/Grep — the only official file-exclusion mechanism is
  `permissions.deny` in settings.json. Read/Glob/Grep see every file
  regardless of `.gitignore`. Any CLAUDE.md mentioning `.claudeignore` is
  factually wrong. »
- **Pattern** : spécificité volatile sans date de vérification ; piège de
  la récence (une règle permanente née d'un incident).
- **Raison** : quatre affirmations de fait sur l'outillage, datées d'avril.
  **Je ne sais pas si elles sont encore exactes** : je ne les ai pas
  vérifiées à la source, et celle sur Grep (« regardless of `.gitignore` »)
  mérite un contrôle. Par ailleurs le fait ne sert que lorsqu'on rédige un
  CLAUDE.md ou une configuration d'exclusion : c'est le terrain de la skill
  `claude-md` (lot L3), pas de toutes les sessions.
- **Confiance** : moyenne sur le niveau ; nulle sur l'exactitude tant que
  le contrôle n'est pas fait.
- **Action** : signaler. D'abord vérifier les quatre affirmations dans la
  documentation des permissions et des outils ; ensuite, selon le résultat,
  corriger, compresser à une ligne ou déplacer vers la skill `claude-md`.

### R1 — `structlog` partout, dans un repo qui ne l'utilise pas

- **Localisation** : `rules/python.md` l. 8.
- **Texte** : « Logging: structlog — never use print() for logging or
  debugging ».
- **Pattern** : affirmation contredite par un repo ; emphase absolue.
- **Raison** : la règle se charge pour tout `*.py`, dans tout projet.
  Relevé dans `~/dotfiles` : 21 fichiers Python, aucun n'importe
  `structlog`, 9 appellent `print(` (je n'ai pas distingué l'affichage voulu
  du journal). Sur un script, un hook ou un outil en ligne de commande, la
  règle pousse à ajouter une dépendance.
- **Confiance** : haute sur le relevé ; l'intention de Greg (toute base
  Python, ou seulement les paquets applicatifs) est à lui.
- **Action** : signaler, puis réécrire avec la portée voulue.

### R2 — Une consigne de rédaction de règles glissée dans une règle Python

- **Localisation** : `rules/python.md` l. 10.
- **Texte** : « Let ruff handle formatting — don't restate rules
  discoverable in pyproject.toml or pre-commit config ».
- **Pattern** : mauvais destinataire.
- **Raison** : la seconde moitié s'adresse à qui écrit un fichier
  d'instructions, pas à qui écrit du Python. Elle se charge pourtant à
  chaque lecture d'un `.py`.
- **Confiance** : basse à moyenne.
- **Action** : réécrire en gardant la première moitié.

### R3 — `from __future__ import annotations` « in all modules »

- **Localisation** : `rules/python.md` l. 12.
- **Pattern** : spécificité volatile sans date de vérification.
- **Raison** : l'utilité de cet import dépend de la version de Python
  visée et des bibliothèques qui lisent les annotations à l'exécution. La
  ligne date d'avril et ne dit pas pour quelles versions elle vaut. Relevé :
  16 des 21 fichiers Python du repo la suivent.
- **Confiance** : basse (je n'ai relu aucune source sur ce point).
- **Action** : signaler. À confronter aux versions de Python des projets.

### R4 — Style SQL : déjà en délibération

- **Localisation** : `rules/dbt-sql.md` l. 9.
- **Raison** : c'est le flag F4 de l'audit d'août, toujours ouvert (mémoire
  `project_f4_sql_style_pending` : acter l'omission ou poser un hook
  `sqlfluff`). Aucun élément nouveau.
- **Action** : signaler, sans nouveau verdict. À trancher avec F4.

### R5 — Deux rappels que le modèle et dbt connaissent déjà

- **Localisation** : `rules/dbt-sql.md` l. 10.
- **Texte** : « dbt: ref() over hardcoded table names, one model per file ».
- **Pattern** : « le modèle pourrait-il déjà le savoir ? ».
- **Confiance** : basse.
- **Action** : retirer. **Tombe sous la règle par défaut de D3.**

### R6 — « never hardcode values in resources »

- **Localisation** : `rules/terraform.md` l. 8.
- **Texte** : « Always use variables with descriptions — never hardcode
  values in resources ».
- **Pattern** : emphase absolue, deux fois dans la ligne.
- **Raison** : lue à la lettre, la règle fait de chaque littéral une
  variable, y compris ceux qui ne varient jamais.
- **Confiance** : moyenne (pattern documenté ; aucun échec observé).
- **Action** : réécrire avec le but (variables décrites pour ce qui change
  d'un environnement à l'autre ou se répète).

### R7 — Motif à accolades dans `paths:`

- **Localisation** : `rules/dbt-sql.md` l. 4.
- **Raison** : `**/models/**/*.{yml,yaml}` suppose que les motifs de
  `paths:` acceptent les accolades. **Non vérifié.** Si ce n'est pas le
  cas, la règle ne se charge jamais sur un YAML de modèle.
- **Action** : signaler. Contrôle : ouvrir un YAML sous `models/` et lire
  `/context all`, ou relire la page Memory.

### R8 — `plan` avant `apply` : candidate au lot L6

- **Localisation** : `rules/terraform.md` l. 11.
- **Raison** : règle à zéro exception sur une opération à effets réels. La
  keep-list protège le texte (opération fragile) ; les Best practices
  disent qu'une règle sans exception relève d'un hook.
- **Action** : garder la ligne ; l'inscrire à la liste des candidates de
  L6.

## 5. Examinés et conservés

- **Identity, Communication** : contexte que rien d'autre ne donne (`uv`,
  langue des réponses contre langue du code). La dérogation de
  `~/dotfiles/CLAUDE.md` sur `install.sh` se déclare comme telle : c'est
  une dérogation, pas un conflit.
- **Résumé court d'abord, artefacts longs en fichiers** : préférences de
  forme, sans plafond chiffré ; pas de chorégraphie au sens de la grille.
- **Think Before Coding** : le guide Opus 5.5 décrit un modèle qui « se met
  vite au travail » sur une tâche peu spécifiée. La règle vise donc un
  comportement documenté sur l'une des deux cibles.
- **Surgical Changes (K3)** : seule règle dont la nécessité a été mesurée
  sur Fable et Opus (juillet : 0 sur 3 sans elle). Réussie avec la règle
  sur les deux cibles en décembre.
- **Goal-Driven Execution, Test-first** : le premier est le socle de
  l'autonomie graduée ; le second est un contrat de travail entre Greg et
  l'agent.
- **Pointeurs vers `docs/methodology/`** : les six chemins cités par le
  fichier existent (vérifié). Les champs `origine`, `date` et `verifie` de
  la l. 41 correspondent à `~/explain/CLAUDE.md`. Le doublon de la l. 41
  est voulu et fonctionne.
- **Sections sans constat de fond** : Version Control l. 27-28, Session
  Discipline l. 34, Documentary Methodology l. 37, 39, 40.

## 6. Départage (D3)

Aucun score composite. « Règle par défaut » = preuve heuristique et
vérifiable par rien : non appliqué.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| T2 | Rejouer le corpus « sans règle » sur les deux cibles (DN2, SV1, K3) et les gardes DN1, DN5 | 3 | 2 | 1 | règle du README | eval existante |
| C2 | Trancher le sort de la laisse sous mode auto | 3 | 1 | 2 | documenté | usage (revue du 2027-01-26) |
| C9 | Retirer SV1 | 2 | 1 | 2 | documenté, mesuré en juillet | eval existante |
| C11 | DN2 : garder, réécrire le diagnostic selon le rejeu | 2 | 1 | 2 | mesuré en juillet | eval existante |
| C12 | DN4 : vérifier, puis corriger, compresser ou déplacer | 2 | 1 | 1 | à établir | commande (lecture de la doc) |
| C1 | Provenance et notes de mainteneur en commentaires HTML | 1 | 1 | 1 | documenté | commande (ancre DN2, `/context`) |
| C3 | Réécrire « never launch » | 1 | 1 | 2 | documenté | sonde manuelle |
| C8 | Déplacer la l. 38 vers `~/dotfiles/CLAUDE.md` | 1 | 1 | 1 | documenté | commande |
| C4 | Corriger « enforced by pre-commit » | 1 | 1 | 1 | relevé | commande |
| C5 | `includeGitInstructions` | ? | 1 | 2 | documenté, non instruit | commande |
| R1 | Portée de la règle `structlog` | 2 | 1 | 1 | relevé | commande |
| R6 | Réécrire « never hardcode » | 1 | 1 | 1 | documenté | sonde manuelle |
| R2 | Retirer la moitié « don't restate rules » | 1 | 1 | 1 | heuristique | rien — **règle par défaut** |
| C10 | « Four principles » | 1 | 1 | 1 | relevé | lecture |
| C7, R5 | Retirer deux lignes déjà connues | 1 | 1 | 1 | heuristique | rien — **règle par défaut** |

Sans modification de fichier dans ce lot : C6 et R8 (versés à L6), R4
(tranché avec F4), R3 et R7 (contrôles à faire).

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| T2 | **retenu** : rejeu dès la phase 1, puis plan étendu (10 runs par cas, deux bras, montée ciblée à 30, correction durcie ; plan en T2 bis) | 2026-12-21 |
| C1 | **les mentions restent en place** ; proposition de réécriture retirée par Claude. Relevé du 2026-12-21, absent du constat : le format `(learned YYYY-MM)` est prescrit par `/immunize` (`claude/commands/immunize.md`, cinq endroits, et une fixture de son corpus). Les passer en commentaires HTML ouvrirait un chantier dans `/immunize` pour un gain non mesurable. Constat gardé au rapport, sans modification | 2026-12-21 |
| C2 | **les deux règles restent telles quelles** (issue a). Un changement à la fois : M1 s'applique d'abord, et ces règles sont revues avec le mode auto au cycle `/insights` du 2027-01-26. À relever pour cette revue : les arrêts jugés inutiles par Greg, les étapes enchaînées sans la validation attendue, les questions de cadrage non posées | 2026-12-21 |
| C3 | **le texte reste tel quel** ; joint à la revue du mode auto avec C2 (cycle `/insights` du 2027-01-26). La réécriture sans « never » ne sera reprise que si le relevé montre un modèle qui explore trop peu | 2026-12-21 |
| C4 | **la parenthèse est corrigée** : « (enforced by pre-commit in projects that configure it) ». Application en phase 3. Rendre la parenthèse vraie dans `~/dotfiles` (contrôle du format des commits) est noté comme candidate possible du lot L6, sans engagement | 2026-12-21 |
| C5 | **aucun changement**, point clos. Couper `includeGitInstructions` retirerait aussi l'instantané git de début de session (§9.1), dont dépend `/catchup` ; `attribution`, l'alternative documentée, est déjà réglé | 2026-12-21 |
| C6 | **la ligne reste** ; inscrite comme candidate du lot L6 (prose vers hook), à instruire avec le nombre d'oublis réels de `/progress` | 2026-12-21 |
| C7 | **la ligne reste** (règle par défaut de D3) | 2026-12-21 |
| C8 | **la seconde phrase de la l. 38 est déplacée** vers `~/dotfiles/CLAUDE.md` ; la première reste. Application en phase 3 | 2026-12-21 |
| C9 | **la ligne reste telle quelle.** Le rejeu (`L2-evals-resultats.md` §3.3) écarte l'hypothèse de retrait : « vérifier d'abord » est acquis sans la règle (0 échec sur 60), mais « quote its result » a un effet confirmé (sans la règle, 10 réponses sur 40 donnent le chiffre sans sa commande ; avec, 0 sur 40 ; porté par Fable 5.2). Pas de réécriture : aucun gain mesuré | 2026-12-21 |
| C10 | **laissé tel quel** : incohérence sans effet sur le comportement | 2026-12-21 |
| C11 | **la consigne reste, la phrase de diagnostic part** (« The model systematically erases these boundaries whenever the UX seems to invite a shortcut. »). Le rejeu (`L2-evals-resultats.md` §3.2) ne montre aucun effet de la règle et contredit « systematically » : 2 questions composées sur 30 sans la règle, 2 sur 30 avec, sur Opus 5.5 ; aucun regroupement sur 80 réponses. La consigne est gardée par le critère prudent du 2026-07-28 (« effet non démontré ») ; la fixture ne couvre qu'un intake à un tour. Ancre `rules/DN2.md` à mettre à jour | 2026-12-21 |
| C12 | **la ligne est corrigée** en une phrase exacte (§9.2) : pas de mécanisme `.claudeignore` ; exclusion par règles `Read` dans `permissions.deny` ; ne pas compter sur `.gitignore` pour cacher un fichier aux outils. Les affirmations fausse (Grep) et trop large (« Any CLAUDE.md mentioning… ») partent. Application en phase 3 ; déplacement vers la skill `claude-md` à examiner au lot L3 | 2026-12-21 |
| R1 | **la règle reçoit une portée** : `structlog` dans le code applicatif ; `print()` admis pour la sortie d'un script ou d'un outil en ligne de commande (portée confirmée par Greg). Application en phase 3 | 2026-12-21 |
| R2 | **la ligne reste** (règle par défaut de D3) | 2026-12-21 |
| R3 | **la ligne reste** ; à reprendre si un projet vise une version de Python où l'import gêne | 2026-12-21 |
| R4 | **aucun nouveau verdict** : reste lié au flag F4 (mémoire `project_f4_sql_style_pending`) | 2026-12-21 |
| R5 | **la ligne reste** (règle par défaut de D3) | 2026-12-21 |
| R6 | **la ligne reste** : aucun échec observé, aucune eval pour vérifier une réécriture | 2026-12-21 |
| R7 | **sans objet** : la documentation confirme les accolades dans `paths:` (§9.3) | 2026-12-21 |
| R8 | **la ligne reste** ; inscrite comme candidate du lot L6 | 2026-12-21 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `claude/CLAUDE.md` l. 26 | parenthèse « (enforced by pre-commit in projects that configure it) » | C4 |
| `claude/CLAUDE.md` l. 38 | seconde phrase déplacée vers `~/dotfiles/CLAUDE.md` | C8 |
| `claude/CLAUDE.md` l. 64 | phrase « The model systematically erases… » retirée ; ancre `claude/evals/claude-md/rules/DN2.md` mise à jour | C11 |
| `claude/CLAUDE.md` l. 65 | ligne `.claudeignore` corrigée | C12 |
| `claude/rules/python.md` l. 8 | portée de la règle `structlog` | R1 |

Tout le reste de `claude/CLAUDE.md` et des trois fichiers de `claude/rules/`
reste tel quel. Le diff proposé est un livrable séparé, à écrire en phase 3.

Renvois : C6 et R8 au lot L6 ; C12 (emplacement) au lot L3 ; R4 à F4 ;
C2 et C3 à la revue du mode auto (cycle `/insights` du 2027-01-26).

**Le lot L2 est clos pour la phase 1 le 2026-12-21.**

## 8. Contrôle du rapport

Vérifié le 2026-12-21, par commande :

- nombres de lignes des quatre fichiers ; numéros de ligne des textes
  cités, relus sur les fichiers ;
- dates des lignes de `CLAUDE.md` (`git blame`) : l. 12 du 2026-11-29,
  l. 29 du 2026-07-22, l. 41 du 2026-10-29, l. 64 du 2026-05-27 (traduction
  d'une règle d'avril), l. 65 du 2026-06-25 ;
- existence des six chemins cités par `CLAUDE.md` ;
- liens `~/.claude/CLAUDE.md` et `~/.claude/rules/*.md` ;
- validité YAML des trois frontmatters ;
- identité des ancres DN2, SV1 et K3 avec le texte du fichier ;
- `includeGitInstructions` absent, `attribution` réglé (`jq` par clé) ;
- absence de `.pre-commit-config.yaml` et de hook `commit-msg` dans
  `~/dotfiles` ;
- comptes Python du repo : 21 fichiers, 0 avec `structlog`, 9 avec
  `print(`, 16 avec l'import `__future__`.

Non vérifié, et dit comme tel dans les constats :

- l'exactitude des quatre affirmations de la l. 65 (C12) ;
- le contenu des consignes git intégrées (C5) ;
- les accolades dans `paths:` (R7) ;
- la portée actuelle de `from __future__ import annotations` (R3) ;
- le modèle des sous-agents intégrés et leur lecture du CLAUDE.md (T1) ;
- la grille elle-même, lue par ses résumés du lot L0.

## 9. Vérifications documentaires du 2026-12-21

Faites après la rédaction des constats, par un sous-agent sur la
documentation officielle (code.claude.com/docs). **Ses citations sont
proches de la source mais pas garanties au caractère près** : à revérifier
avant toute citation formelle. Elles lèvent trois des « non vérifié » du §8.

### 9.1 Pour C5 — `includeGitInstructions`

- Valeur par défaut : `true` (page Settings reference).
- La clé commande **deux** choses : les consignes intégrées d'écriture des
  commits et des PR, et **l'instantané git** donné en début de session
  (branche courante, branche principale, `git status`, commits récents).
  « Set this key to `false` to leave both out. »
- Le contenu des consignes intégrées n'est pas détaillé par la
  documentation ; aucune règle de sécurité n'y est listée.
- Page Memory : « If your CLAUDE.md sets commit or pull request rules, turn
  off the built-in ones with `includeGitInstructions` **or** change the
  attribution text with `attribution`. » C'est une alternative, pas une
  paire ; `attribution` est déjà réglé ici.
- Conséquence pour le constat : couper la clé retirerait aussi l'instantané
  git, dont dépendent `/catchup` et toute reprise de session.

### 9.2 Pour C12 — la ligne `.claudeignore` (l. 65)

| Affirmation de la ligne | Documentation |
|---|---|
| Pas de mécanisme `.claudeignore` | **confirmé** : « If your project has a `.claudeignore` file, it has no effect, so move its entries into `Read` deny rules. » |
| `permissions.deny` est « the only official file-exclusion mechanism » | confirmé comme moyen officiel ; « the only » n'est pas dit, et « In Bash, some commands can still read or change a denied file » |
| « Read/Glob/Grep see every file regardless of `.gitignore` » | **faux pour Grep** : « Grep respects `.gitignore`, so gitignored files are skipped. » Vrai pour Glob par défaut. Non documenté pour Read |
| « Any CLAUDE.md mentioning `.claudeignore` is factually wrong » | trop large : la documentation elle-même cite le nom pour dire qu'il est sans effet |

Deux précisions : `respectGitignore` ne concerne que le sélecteur de
fichiers `@` ; sur macOS, Linux et WSL, les outils Glob et Grep sont
absents par défaut, la recherche passant par Bash. La mention « broad
Glob/Grep » de la l. 20 nomme donc des outils absents sur cette machine.

Conséquence pour le constat : la ligne porte une affirmation fausse (Grep)
et une trop large. Le constat passe de « à vérifier » à « à corriger ».

### 9.3 Pour R7 — accolades dans `paths:`

- **Confirmé** : « You can specify multiple patterns and use brace
  expansion to match multiple extensions in one pattern », avec l'exemple
  `"src/**/*.{ts,tsx}"`. Le motif `**/models/**/*.{yml,yaml}` est valide.
- Une règle de niveau utilisateur résout ses motifs depuis le répertoire
  de travail principal de la session.
- Un frontmatter YAML invalide fait charger la règle à chaque session.

Conséquence : R7 est sans objet.
