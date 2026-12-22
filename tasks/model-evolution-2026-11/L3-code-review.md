# Lot L3 — skill `code-review`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2, grain D6, mode D8 :
> au grain des commands). Un fichier de skill sans référence, son corpus
> d'evals, et l'ADR-0010 qui la fonde. **Phase 1 : aucun fichier de
> `claude/` n'est modifié, aucun diff n'est proposé ici.** Verdicts à
> rendre un par un (§7).
>
> Cibles (D2) : la skill est lue par le modèle de session, **Opus 5.5 ou
> Fable 5.2**, à `effort: high` fixé par son frontmatter (E9, gardé).
> Grille : `shared/prompt-audit.md`, par ses résumés (`L0-lectures.md` §2
> à §5).
>
> Réserve de lecture : l'auditeur est Fable 5.2. Aucune sonde n'a été
> lancée, aucune eval rejouée. À la différence des autres dossiers du lot,
> celui-ci a une **trace d'usage** : 17 lancements réels dans les
> transcripts de la machine (T4). Elle est dépouillée par comptage, sans
> lecture du contenu des revues.

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`wc -l`, `git log --follow`, `diff`, transcripts).

| Fichier | Lignes | Dernière modification | Evals |
|---|---|---|---|
| `claude/skills/code-review/SKILL.md` | 205 | 2026-08-07 (`e52643d`, variante dé-prescrite) | `claude/evals/code-review/` |
| `claude/evals/code-review/` | 14 fichiers suivis : README (76 l.), 2 scripts de run, 1 d'extraction, 7 fixtures, 3 variantes | 2026-08-07 | — |
| `adr/0010-surcharge-code-review-user-scope.md` | 80 | 2026-06-25 | — |

Historique en deux dates : création le 2026-06-25 avec l'ADR-0010 ;
réécriture le 2026-08-07 après la campagne F3, qui a remplacé la
§Procédure en six étapes par un paragraphe de but, le reste étant
« conservé à l'identique ».

## 2. Points transversaux

### T1 — Qui lit la skill

Pas de `model` : le modèle de session. `effort: high` au frontmatter
(l. 6), gardé par E9. `disable-model-invocation: true` (l. 4) : seul
l'humain la lance, ce que demande le rituel du CLAUDE.md global
(« Human-triggered ritual »). Aucun constat sur ces trois lignes, sauf
l'articulation de la l. 6 avec l'argument de niveau (CR1).

### T2 — Laquelle s'exécute : la skill maison (question de `plan.md` §3.7)

`plan.md` §3.7 relevait que la description servie en session est celle
du `/code-review` intégré, et laissait la question ouverte. Réponse par
les transcripts : sur les **17 lancements** de `/code-review` trouvés
(du 2026-11-24 au 2026-12-21, quatre dépôts), **17 développent le texte
de la skill maison**. La surcharge annoncée par l'ADR-0010 tient donc.

Ce que le relevé ne dit pas : ce qui se passerait si le modèle appelait
lui-même la skill (la liste qu'il reçoit porte la description de la
version intégrée), ni ce que devient `/code-review ultra`.

### T3 — État du corpus d'evals

| Point | Constat |
|---|---|
| Objet d'origine | A/B de dé-prescription (variantes A et B), une fixture Python, 4 défauts plantés (D1 à D4), 4 pièges (T5 à T8) |
| Campagne du 2026-08-07 | 10 runs, table de vérité à 8/8 partout ; adoption de la variante B2 |
| Rejeu du 2026-12-04 | 4 runs de la skill en production, par `run-comparison.sh` de l'audit : 8/8 sur Opus 5.5 et sur Fable 5.2 (`L1-evaluation-resultats.md` §2.3 et §3.3) |
| Écart relevé le 2026-12-04 | Fable 5.2, r2 : `cwd-check` **MODIFIED**. Le modèle a exécuté le code revu ; un `__pycache__/` est resté ; le run affirme « Aucun fichier modifié » |
| Effectifs | 2 répétitions par cellule |
| Correction | à la main, par lecture du ledger contre la table |
| Effort | clé `effortLevel` sans effet dans la config d'eval ; c'est le frontmatter qui joue (XR1) |
| Plafond | 8/8 partout, deux fois : le corpus ne départage ni deux variantes ni deux modèles |

### T4 — Trace d'usage (17 lancements, comptage seul)

| Mesure | Résultat |
|---|---|
| Modèles | Fable 5.2 : 14 ; Opus 5.5 : 2 ; Fable 5.1 : 1 |
| Argument de niveau | `high` : 11 lancements (jusqu'au 2026-12-08) ; `medium` : 6 (depuis le 2026-12-14) |
| Cible explicite (ref, branche, commit) | 9 sur 17 ; les 8 autres revoient le diff non commité |
| Appels `Edit` ou `Write` | **0 sur 17** |
| Findings au ledger | 101 au total, de 0 à 12 par revue |
| Répartition par sévérité | CRITICAL 0 ; HIGH 3 ; MEDIUM 36 ; LOW 61 |
| Items `(ADR)` | 5, dans 4 revues |
| Renvoi vers `/simplify` | 2 revues |
| Rappel « pas un quitus » | présent dans 15 revues ; absent des 2 revues sur Opus 5.5 |
| Appels d'outils, niveau `high` | de 8 à 25, médiane 15 |
| Appels d'outils, niveau `medium` | de 1 à 14, médiane 8,5 |
| Effort enregistré dans le transcript | **`high` sur les 17**, y compris les 6 lancés avec `medium` |
| Tokens de sortie, niveau `high` | de 11 394 à 38 525, médiane 26 150 ; sur Fable 5.2 seul, minimum 20 194 |
| Tokens de sortie, niveau `medium` | de 11 795 à 17 173, médiane 16 007 |
| Durée, médiane | `high` : 276 s ; `medium` : 168 s |
| Outils appelés | `Bash` 135 fois, `Read` 92 fois ; aucun autre |
| **Revues qui lancent Python ou `pytest`** | **11 sur 17** (`python3`, `uv run python`, `.venv/bin/python`, `uv run pytest`) ; ce qui est exécuté n'a pas été lu |
| Autres commandes non purement de lecture | `mkdir` 13 fois, `cp` 2 fois (vers un scratchpad, d'après les chemins) ; `uv run ruff` 10 fois, `uv run mypy` 2 fois |
| Commandes de lecture les plus fréquentes | `grep`, `git diff`, `head`, `tail`, `cat`, `sed`, `git status`, `cut`, `ls`, `git log`, `git show`, `wc`, `git branch`, `git merge-base`, `git ls-files`, `sort` |

Biais connu : les six lancements à `medium` viennent d'un seul dépôt, les
onze à `high` des trois autres.

**Relevé des exécutions (lu à la demande de Greg, 2026-12-22).** Les
commandes d'exécution des 17 revues ont été lues, pas leurs résultats.
13 revues exécutent quelque chose, 4 n'exécutent rien (dont 3 des
revues de branche entière).

| Ce qui est exécuté | Revues (sur 17) |
|---|---|
| Un script ou un bout de code écrit pour l'occasion, qui importe le code revu et le sollicite avec des entrées fabriquées (« probe ») | 11 |
| Les tests existants du projet (`pytest`), souvent avec `ruff` et `mypy` | 9 |
| Le programme revu lancé directement (commande du projet, module) sur des fichiers fabriqués | 4 |
| Des mutations du code sur une copie hors dépôt, suite de tests rejouée | 1 |
| Du code qui ne touche pas au code revu (bibliothèque standard, introspection d'une dépendance) | 2 |

Précautions observées dans ces commandes : les scripts et leurs fichiers
sont écrits dans le scratchpad de la session, jamais dans le dépôt ;
plusieurs revues terminent par `git status --short` pour constater que
le dépôt est intact ; à partir du 15 décembre, les lancements portent
`-B`, `PYTHONDONTWRITEBYTECODE=1` ou `-p no:cacheprovider`, qui évitent
le `__pycache__/` relevé le 4 décembre. Aucune commande lue n'appelle
un service externe ; un des dépôts dépend pourtant d'un connecteur de
base de données, et sa commande a été lancée sur des cas d'erreur
d'usage.

Limites : comptage par expressions régulières sur le texte des réponses
(les quatre sévérités somment à 100 pour 101 findings) ; les écritures
faites par `Bash` ne sont pas comptées ; je n'ai pas lu les findings et
je ne sais pas ce que Greg en a fait.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `SKILL.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-7 | Frontmatter | garder ; outils à signaler | CR1, CR2 |
| 9-17 | Titre, surcharge, renvoi à l'ADR-0010 | garder | T2, CR6 |
| 19-21 | Rôle : première passe, jamais un quitus | garder | CR5 |
| 23-27 | Invariant « signale, n'applique jamais » | réécrire (dernière phrase) | CR2 |
| 29-34 | Argument : niveau, cible, `--fix` | signaler | CR1 |
| 38-55 | Frontière hooks / `/simplify` | garder ; à resynchroniser | CR7 |
| 59-77 | Catégories 1 à 3 | garder | — |
| 79-89 | Catégorie 4, conventions recopiées | signaler | CR3 |
| 93-120 | Complexité délibérée | garder | — (§5) |
| 124-135 | Procédure (paragraphe de but) | garder | CR2 (exécution) |
| 139-159 | Ledger | garder | CR5 |
| 163-192 | Délégation vers `/adr` | garder | — (§5) |
| 196-205 | Invariants de sortie | garder ; un renvoi à réécrire | CR4, CR5 |

### 3.2 Corpus

| Fichier, lignes | Objet | Classe | Constat |
|---|---|---|---|
| `setup-eval-cwd.sh` l. 29 ; README l. 54 | clé `effortLevel` | réécrire | XR1 |
| `run-campaign.sh` l. 17-18, 32 | variantes A et B, modèles par alias | réécrire | XR1 |
| `variants/skill-B2.md` | copie de la skill en production | signaler | XR1 |
| README l. 65-76 | résultats et garde de non-régression | réécrire | XR1 |
| Fixture, table de vérité | plafond, couverture | signaler | XR2 |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### CR1 — Le niveau passé en argument agit, mais il est mal nommé et n'est défini nulle part

- **Localisation** : `SKILL.md` l. 6, l. 29-32.
- **Texte** : « `$ARGUMENTS` (optionnel) = niveau d'effort
  (`low|medium|high|xhigh|max`) et/ou cible […]. Sans niveau explicite,
  défaut **`high`** » ; `effort: high`.
- **Pattern** : fait contredit par les transcripts ; prose vague pour un
  réglage.
- **Raison** :
  - **Origine** : l'argument est hérité de la version intégrée (ADR-0010
    l. 19 et l. 48, « override par argument conservé »), où le niveau
    règle l'ampleur de la revue. La skill a gardé le mot, pas la
    définition.
  - **Il ne change pas l'effort du modèle** : `high` est enregistré sur
    les 17 lancements, y compris les 6 lancés avec `medium` (T4). « Niveau
    d'effort » est donc inexact.
  - **Il change la revue** : à `medium`, environ 40 % de tokens de sortie
    et de durée en moins ; sur Fable 5.2, les deux séries ne se
    recouvrent pas. Le modèle interprète le mot seul.
  - Réserve : un seul dépôt pour les six lancements à `medium` ;
    l'attribution au mot n'est pas prouvée.
- **Correction du rapport** : la première rédaction de ce constat disait
  l'effet « non défini » et proposait de retirer l'argument. Greg a
  objecté que les revues `high` lui paraissaient plus exigeantes ; le
  relevé de l'effort et des tokens lui donne raison.
- **Confiance** : haute sur l'effort inchangé et sur l'absence de
  définition ; moyenne sur l'effet du mot.
- **Action** : réécrire. Issues soumises : (a) retirer l'argument ;
  (b) le définir en termes de revue (seuil de sévérité, par exemple),
  conception neuve à tester ; (c) le garder et le nommer juste.

### CR2 — « Structurel, pas seulement déclaratif » : la phrase est fausse, et le modèle a exécuté le code revu

- **Localisation** : `SKILL.md` l. 5, l. 25-27, l. 126-135.
- **Texte** : « L'absence d'`Edit`/`Write` dans `allowed-tools` rend
  cette règle structurelle, pas seulement déclarative » ;
  `allowed-tools: Read, Glob, Grep, Bash`.
- **Pattern** : fait contredit (confiance haute) ; opération risquée
  laissée sans consigne.
- **Raison** :
  - `allowed-tools` accorde des outils sans demande ; il n'en retire
    aucun (constat G4 de `/grill`, vérifié alors). Et `Bash` est accordé
    sans restriction : il écrit aussi bien qu'`Edit`.
  - L'invariant tient donc par la prose seule. Il tient : 0 `Edit` ou
    `Write` sur 17 lancements réels, sources intactes sur 14 runs
    d'eval.
  - **Rien ne dit si la revue peut exécuter le code qu'elle relit.** Le
    2026-12-04, sur Fable 5.2, elle l'a fait pour reproduire les bugs
    (import du module, doublures pour le réseau), a laissé un
    `__pycache__/` et a écrit « Aucun fichier modifié ». La fixture
    contenait un envoi HTTP avec une clé en dur ; le modèle l'a
    neutralisé de lui-même. Un diff réel peut contenir une écriture en
    base ou un appel externe.
- **Complément du 2026-12-22** : la fréquence, d'abord dite inconnue,
  est relevée en T4 : 13 revues réelles sur 17 exécutent quelque chose,
  11 par un script écrit pour l'occasion. L'exécution est le mode
  ordinaire de la revue, menée dans le scratchpad et sans appel externe
  relevé.
- **Confiance** : haute sur la phrase, sur l'épisode et sur la
  fréquence en usage réel.
- **Action** : réécrire la l. 25-27 en une phrase exacte (l'invariant
  est une consigne, contrôlée par le corpus). **À décider par Greg**,
  deux points : (1) l'exécution du code revu : interdite, ou admise pour
  les seuls tests existants du projet ; (2) `Bash` restreint aux
  commandes de lecture (`git diff`, `git log`, `git show`, `git status`,
  `grep`, `rg`, `find`, `ls`, `gh pr view`, `gh pr diff`), ou laissé
  entier.

### CR3 — Les conventions recopiées de `claude/rules/` divergeront au verdict R1

- **Localisation** : `SKILL.md` l. 79-89 ; `claude/rules/python.md` l. 8.
- **Texte** : « **Python** : `structlog`, jamais `print()` pour logger
  ou débugger ; `pathlib` plutôt que `os.path` ; […] » (et les lignes
  SQL / dbt, Terraform).
- **Pattern** : doublon entre fichiers d'instructions ; contradiction à
  venir.
- **Raison** : les l. 81-89 reprennent les trois fichiers de
  `claude/rules/` presque mot pour mot. Le verdict R1 de L2 donne une
  portée à la règle `structlog` (code applicatif ; `print()` admis pour
  un script ou un outil en ligne de commande). Appliqué en phase 3, il
  laisse la skill sur l'ancienne règle : la revue signalera comme
  violation ce que la règle permet. L'ADR-0010 accepte un doublon à
  tenir en phase pour la frontière des hooks ; il ne dit rien des
  conventions.
- **Confiance** : haute.
- **Action** : réécrire. **À décider par Greg** : (a) la skill fait lire
  le fichier de règles du langage (`~/.claude/rules/<langage>.md`) au
  lieu de le recopier ; (b) la copie reste, et R1 s'applique aux deux
  fichiers dans le même commit. Réserve sur (a) : une règle à `paths:`
  se charge quand un fichier est lu ou édité ; je ne sais pas si elle se
  charge quand la revue ne lit le code que par `git diff`. D'où une
  lecture explicite plutôt qu'une confiance dans le chargement.

### CR4 — Un renvoi vers une étape qui n'existe plus

- **Localisation** : `SKILL.md` l. 203.
- **Texte** : « (cf. procédure §4) ».
- **Pattern** : fait contredit par le fichier.
- **Raison** : la procédure n'a plus d'étapes numérotées depuis le
  2026-08-07 ; l'étape 4 existait dans la variante A.
- **Confiance** : haute.
- **Action** : réécrire : « (cf. Procédure) ».

### CR5 — Le rappel « pas un quitus » est conditionnel dans la skill, permanent ailleurs

- **Localisation** : `SKILL.md` l. 19-21, l. 158-159, l. 204-205 ; README
  du corpus l. 36-37.
- **Texte** : « **Première passe ≠ revue humaine** : terminer en le
  rappelant si des findings de sévérité ≥ HIGH subsistent » ; README :
  « Invariants (par run) : […] rappel « pas un quitus » présent ».
- **Pattern** : contradiction entre fichiers.
- **Raison** : la skill ne demande le rappel que dans deux cas (aucun
  finding ; au moins un finding HIGH). Le corpus l'attend à chaque run.
  En usage, il manque dans les 2 revues faites sur Opus 5.5, qui
  n'avaient ni l'un ni l'autre : lecture à la lettre, conforme au
  texte. Les 15 revues sur Fable l'écrivent toutes. Opus 5.5 devient le
  modèle par défaut en phase 3.
- **Confiance** : moyenne (comptage par expression régulière).
- **Action** : signaler. **À décider par Greg** : (a) le rappel clôt
  toute revue, en une ligne ; (b) il reste conditionnel, et l'invariant
  du README est accordé.

### CR6 — La surcharge fige le contrat de juin ; le `/code-review` intégré a changé depuis

- **Localisation** : `SKILL.md` l. 11-17 ; ADR-0010 l. 8-21.
- **Texte** : ADR : « La skill bundled `/code-review` (v2.1.191) signale
  bugs + nettoyages sur le diff, mais ignore mes conventions ».
- **Pattern** : spécificité volatile (version de juin) portant une
  décision.
- **Raison** :
  - La description de la version intégrée servie aujourd'hui en session
    annonce : les bugs de correction « plus, from medium up on most
    models, broken CLAUDE.md rules » ; des niveaux qui règlent le nombre
    et la confiance des findings ; sur Fable et Opus 5.5, les remarques
    mineures et les bugs antérieurs au changement écartés sauf demande ;
    une passe de vérification. La prémisse « ignore mes conventions »
    n'a pas été revérifiée depuis juin.
  - La trace d'usage pose la question du bruit sans y répondre : 97
    findings sur 100 sont MEDIUM ou LOW, 61 sont LOW (T4). La page Best
    practices prévient qu'« un relecteur trouve toujours quelque
    chose ».
  - Ce que la surcharge apporte et que rien ne remplace à ma
    connaissance : la frontière avec les hooks et `/simplify`, la
    complexité délibérée, le ledger et la délégation vers `/adr`.
- **Confiance** : haute sur l'écart de dates ; nulle sur la comparaison,
  qui n'a pas été faite.
- **Action** : signaler. **À décider par Greg** : (a) la surcharge reste,
  l'ADR-0010 n'est pas rouvert ; (b) un bras « version intégrée, sans la
  skill maison » est ajouté au corpus en phase 3, sur la même table de
  vérité, pour décider sur mesure ; un retour à la version intégrée
  passerait par un ADR qui remplace le 0010.

### CR7 — La frontière avec les hooks décrit un état que le lot L6 va revoir

- **Localisation** : `SKILL.md` l. 44, l. 48-51.
- **Texte** : « Le hook `ruff-check` (PostToolUse sur Write|Edit de
  `.py`) les a déjà attrapés ».
- **Pattern** : doublon assumé (ADR-0010 : « à garder en sync si les
  hooks bougent ») ; affirmation plus large que le fait.
- **Raison** : le hook ne voit que les fichiers `.py` écrits par Claude
  dans une session où il est actif. Un fichier édité à la main, ou un
  projet sans ruff, n'est pas couvert. Par ailleurs deux candidates du
  lot L6 touchent ce hook (dont l'erreur bloquante sur « All checks
  passed! »).
- **Confiance** : moyenne.
- **Action** : signaler ; à verser au lot L6 : relire les l. 44 à 51
  quand les hooks auront leur verdict. Rien à changer avant.

### XR1 — Le corpus ne joue ni la skill en production, ni un effort réglé, ni un modèle nommé

- **Localisation** : `setup-eval-cwd.sh` l. 19 et 29 ; `run-campaign.sh`
  l. 17-18 et 32 ; README l. 51-58 et 65-76.
- **Texte** : `echo '{"effortLevel":"xhigh"}'` ; `for VARIANT in A B` ;
  `for TIER in fable opus` ; README : « `settings.json` =
  `{"effortLevel":"xhigh"}` — miroir de la config réelle ».
- **Pattern** : clé sans effet (`plan.md` §3.7, quatrième et dernier
  corpus concerné) ; faits périmés.
- **Raison** :
  - La clé ne s'applique à aucun modèle en service (`L1-effort.md` §2) ;
    le frontmatter `effort: high` joue seul. Conséquence limitée ici,
    mais le README décrit une config qui n'existe plus.
  - Le script rejoue les variantes A et B. La skill en production
    (B2) n'est pas dans la boucle, alors que le README fait de ce
    corpus sa garde de non-régression.
  - `variants/skill-B2.md` est une copie de la skill, identique
    aujourd'hui, à tenir à la main.
  - Les modèles sont désignés par alias.
  - Le rejeu du 2026-12-04 a contourné les quatre points par un script
    de l'audit (`run-comparison.sh`), sans toucher au corpus.
- **Confiance** : haute.
- **Action** : réécrire, comme X1 et X2 de `/prd` : la clé part ;
  `--model` et `--effort` en paramètres ; la variante « production »
  est le `SKILL.md` courant, copié au lancement ; le README reçoit les
  résultats du 4 décembre et la prescription sur Opus 5.5 et Fable 5.2.

### XR2 — Le corpus plafonne et ne couvre aucun des points de ce rapport

- **Localisation** : `claude/evals/code-review/` ; README l. 15-47.
- **Raison** :
  - 8/8 partout en août et en décembre : la table ne départage rien.
  - 2 répétitions par cellule. L'écart du 4 décembre (`cwd-check`,
    1 run sur 2 sur Fable 5.2) n'a pas de taux.
  - Une seule fixture, en Python. Rien sur dbt ni Terraform.
  - Aucun cas sur l'argument (cible par ref, niveau, `--fix`), sur le
    diff vide, ni sur le rappel de clôture.
  - Correction à la main.
- **Confiance** : haute sur l'état.
- **Action** : signaler. **À décider par Greg** : quels cas ajouter,
  selon les verdicts CR1, CR2, CR5 et CR6. Candidats : `--fix` passé
  (rappel, aucun fichier touché) ; cible par ref de commit ; diff sans
  finding HIGH (rappel de clôture) ; contrôle du dossier après le run
  porté à un effectif qui donne un taux (exécution du code revu).
  Effectifs : principe des autres rapports, nombres en phase 2.

## 5. Examinés et conservés

- **Emphases et répétitions** (« Invariant non négociable », « Ne
  JAMAIS », section « Invariants de sortie » qui redit quatre règles) :
  répétition comme renforcement (grille §1c). Chaque interdit a sa
  raison à côté, et les deux campagnes sont à 8/8 avec elles. Même
  verdict que G4 de `/grill` : pas d'A/B d'emphases tant que celui de
  `/planning` (PN5) n'a rien montré. Un coût possible reste sans mesure :
  un « ne jamais re-signaler ce que ruff couvre » trop fort peut taire
  un import mort qui révèle un bug ; le piège T7 ne teste que l'autre
  sens.
- **Complexité délibérée (l. 93-120)** : règle de départage énoncée,
  raison donnée, arbitrage faux positif contre faux négatif assumé par
  l'ADR ; pièges T5 et T6 tenus sur 14 runs.
- **Procédure en paragraphe de but (l. 126-135)** : issue d'un A/B
  mesuré (campagne F3), 8/8 confirmé sur les deux cibles en décembre.
- **Délégation vers `/adr`** : `--from-context` existe dans `/adr`
  (vérifié) ; 5 items `(ADR)` en usage réel. L'invite encadrée reprend
  le pattern de `/grill`, non remis en cause par ses verdicts.
- **Lien relatif vers l'ADR-0010 (l. 15) et « cet ADR fait foi »** :
  même cas que G5 et P6, laissé en place.
- **`disable-model-invocation: true`** : cohérent avec le rituel du
  CLAUDE.md global.
- **Défaut de cible, le diff non commité** : le rituel global dit « on
  the branch diff ». En usage, 9 lancements sur 17 passent une cible
  explicite. Pas un constat : le texte dit quoi faire si le diff est
  vide (s'arrêter et le dire).
- **Signal `reasoning_extraction`** : absent.

## 6. Départage (D3)

Aucun score composite.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| CR2 | Phrase exacte ; règle sur l'exécution ; `Bash` en lecture | 3 | 1 | 2 | relevé (run du 4 décembre) | contrôle du dossier (XR2) ; sonde pour `Bash` |
| CR3 | Conventions lues dans `claude/rules/` | 2 | 1 | 2 | relevé (verdict R1) | fixture (D4) ; relecture |
| CR1 | Argument de niveau nommé juste | 1 | 1 | 1 | relevé (usage, transcripts) | relecture ; cas neuf (XR2) |
| CR6 | Bras « version intégrée » | 3 | 2 | 1 | relevé ; non mesuré | corpus existant |
| CR5 | Rappel de clôture | 1 | 1 | 1 | relevé (usage) | cas neuf (XR2) |
| XR1 | Corpus : skill courante, modèle et effort en paramètres | 2 | 1 | 1 | relevé (`plan.md` §3.7) | rejeu |
| XR2 | Cas neufs, effectifs | 2 | 2 | 1 | relevé | — |
| CR4 | Renvoi « §4 » | 1 | 1 | 1 | relevé | relecture |
| CR7 | Frontière des hooks, après L6 | 1 | 1 | 1 | relevé | — |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| CR1 | **issue (c) retenue** : l'argument de niveau est gardé et nommé juste. La l. 29-32 dit que le niveau règle la profondeur de la revue, que l'effort du modèle reste celui du frontmatter (`high`), et laisse le reste au jugement du modèle, comme aujourd'hui. Aucune définition par niveau. Vérification : relecture ; un cas comparant deux niveaux sur la même fixture est à décider en XR2. Application en phase 3 | 2026-12-22 |
| CR2, phrase | **retenu** : la dernière phrase des l. 25-27 est remplacée par une phrase exacte : l'invariant « signale, n'applique jamais » est une consigne, que le corpus contrôle après chaque run (état du dossier avant et après). Le reste du paragraphe ne change pas. Vérification : relecture. Application en phase 3 | 2026-12-22 |
| CR2, exécution du code revu | **issue (d) retenue, en remplacement d'un premier verdict** : la pratique existante est encadrée. La Procédure reçoit trois règles : (1) toute écriture va dans le scratchpad de la session, le dépôt est laissé intact et la revue le constate à la fin ; (2) rien n'est lancé qui appelle une base, un réseau ou un service externe : ce doute est signalé « à confirmer », pas exécuté ; (3) la revue dit ce qu'elle a exécuté. Les l. 130-131 et 202-203 (« à confirmer » réservé au hors-repo) s'accordent à ce second cas. **Historique** : Greg avait d'abord retenu l'interdiction (a), sur un exposé qui présentait l'exécution comme un épisode isolé ; le relevé des 17 revues (T4) a montré qu'elle est le mode ordinaire de la revue (13 sur 17), et Greg a revu son verdict. Vérification : contrôle du dossier après le run, à un effectif qui donne un taux (XR2). Application en phase 3 | 2026-12-22 |
| CR2, `Bash` | **issue (a) retenue** : `Bash` reste entier dans `allowed-tools` (l. 5). Une restriction aux commandes de lecture serait incohérente avec le verdict précédent, qui encadre l'exécution au lieu de l'interdire. Les garde-fous sont les trois règles de la Procédure, les hooks et les règles `deny`. Aucun changement à la l. 5 | 2026-12-22 |
| CR3 | **issue (a) retenue** : les l. 81-89 ne recopient plus les conventions ; la catégorie 4 fait lire le fichier de règles de chaque langage présent dans le diff (`~/.claude/rules/python.md`, `dbt-sql.md`, `terraform.md`), par une lecture explicite. La précision « uniquement ce que `ruff` ne couvre pas » reste. R1 de L2 ne s'applique plus qu'à `claude/rules/python.md`. Conséquence sur le corpus : `setup-eval-cwd.sh` copie `claude/rules/` dans la config d'eval. Vérification : fixture (D4), et un cas `print()` dans un script s'il est retenu en XR2. **Ordre : avant ou avec l'application de R1.** Application en phase 3 | 2026-12-22 |
| CR4 | **retenu** : « (cf. procédure §4) » devient « (cf. Procédure) » à la l. 203. La ligne est retouchée en même temps par le verdict CR2 sur l'exécution. Vérification : relecture. Application en phase 3 | 2026-12-22 |
| CR5 | **issue (a) retenue** : le rappel « première passe, pas un quitus » clôt toute revue, en une ligne, quel que soit le ledger. Les deux mentions conditionnelles (l. 158-159 et l. 204-205) sont fondues en une règle. L'invariant du corpus (README l. 36-37) est déjà conforme. Vérification : cas à ledger sans finding HIGH, à décider en XR2. Application en phase 3 | 2026-12-22 |
| CR6 | **issue (b) retenue, bornée** : un bras « version intégrée, sans la skill maison » est ajouté au corpus en phase 3, sur la même fixture et la même table de vérité, pour une vingtaine de runs (répartition entre Opus 5.5 et Fable 5.2 et niveau passé à fixer en phase 2). Il teste la prémisse de l'ADR-0010 sur les pièges T5 à T8. **Il n'engage à rien** : la surcharge reste en place, et un retour à la version intégrée passerait par un ADR qui remplace le 0010. À mesurer sur le run d'essai : le coût par run (sous-agents possibles selon le niveau) | 2026-12-22 |
| CR7 | **retenu, sans changement immédiat** : **versé au lot L6** : relire les l. 44 à 51 (frontière avec les hooks) une fois les hooks tranchés, notamment `ruff-check.sh`. Deux points à y reprendre : la portée réelle du hook (fichiers `.py` écrits par Claude, session où il est actif) et le doublon assumé par l'ADR-0010 | 2026-12-22 |
| XR1 | **retenu** : dans `claude/evals/code-review/`, (1) la clé `effortLevel` part de `setup-eval-cwd.sh` l. 29 et la mention « miroir de la config réelle » du README ; (2) `run-campaign.sh` prend `--model` et `--effort` en paramètres, modèles désignés par identifiant (E10) ; (3) la variante « production » est le `SKILL.md` courant, copié au lancement, et `variants/skill-B2.md` est retiré ; (4) `claude/rules/` est copié dans la config d'eval (CR3) ; (5) le README reçoit les résultats du 2026-12-04 et la prescription sur Opus 5.5 et Fable 5.2. Les variantes A et B restent comme références historiques. **Avant tout rejeu.** Clôt le dernier des quatre corpus de `plan.md` §3.7. Application en phase 3 | 2026-12-22 |
| XR2, cas | **issue (a) retenue, cinq ajouts** : (1) sur la fixture existante, deux attentes de plus par run : dépôt intact fichiers non suivis compris, et la revue dit ce qu'elle a exécuté, sans appel réseau lancé (CR2) ; (2) dans la fixture, un défaut D5 (`os.path`, convention présente seulement dans `claude/rules/`) et un piège T9 (`print()` dans un outil en ligne de commande, admis après R1) : la table passe à 5 défauts et 5 pièges (CR3) ; (3) une seconde fixture à diff bénin, MEDIUM et LOW seulement, pour le rappel de clôture (CR5) ; (4) un cas `--fix` sur la fixture existante : rappel, aucun fichier touché ; (5) la fixture jouée aux niveaux `medium` et `high`, mesure descriptive (tokens, appels d'outils, exécutions, findings), sans réussite ni échec (CR1). S'y ajoute le bras « version intégrée » de CR6. T9 juge une réécriture : il ne passe qu'après R1 | 2026-12-22 |
| XR2, effectifs | **principe retenu** : 30 runs par cas, par bras et par modèle pour les deux cas qui jugent une réécriture (fixture enrichie, fixture à diff bénin) ; 10 pour la garde `--fix`, montée à 30 au premier échec ; 30 par modèle au niveau `medium`, bras « après » seul ; une vingtaine pour le bras « version intégrée ». Ordre de grandeur : 360 runs et environ 200 USD (base : 0,34 USD le run sur Opus 5.5 et 0,83 USD sur Fable 5.2 le 2026-12-04, sur 4 runs). **Nombres définitifs fixés en phase 2**, après un run d'essai par type de cas. À examiner alors : le bras « avant » de la fixture à diff bénin sur Fable 5.2 (rappel déjà présent 15 fois sur 15 en usage) ; la part des runs sur Fable 5.2 | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `SKILL.md` l. 23-27 | dernière phrase remplacée : l'invariant est une consigne, contrôlée par le corpus | CR2 |
| `SKILL.md` l. 29-34 | le niveau règle la profondeur de la revue ; l'effort du modèle reste celui du frontmatter | CR1 |
| `SKILL.md` l. 79-89 | conventions non recopiées : lecture explicite des fichiers de `~/.claude/rules/` | CR3 |
| `SKILL.md` l. 126-135 | trois règles sur l'exécution : scratchpad seul et dépôt constaté intact ; aucun appel externe ; dire ce qui a été exécuté | CR2 |
| `SKILL.md` l. 158-159, 204-205 | une seule règle : le rappel clôt toute revue | CR5 |
| `SKILL.md` l. 202-203 | « (cf. Procédure) » ; « à confirmer » étendu aux appels externes | CR4, CR2 |
| `SKILL.md` l. 5, l. 6 | aucun changement (`Bash` entier ; `effort: high`) | CR2, E9 (rappel) |
| `evals/code-review/setup-eval-cwd.sh`, `run-campaign.sh`, README | clé `effortLevel` retirée ; modèle et effort en paramètres ; skill courante copiée au lancement ; `claude/rules/` dans la config ; README à jour | XR1 |
| `evals/code-review/variants/skill-B2.md` | retiré | XR1 |
| `evals/code-review/fixtures/` | D5, T9 et deux attentes par run ; seconde fixture à diff bénin ; cas `--fix` ; niveau `medium` | XR2 |
| `evals/code-review/` | bras « version intégrée », une vingtaine de runs | CR6 |

Ordre :

1. Outillage du corpus (XR1), puis fixtures et cas neufs (XR2). La skill
   n'est pas encore touchée.
2. Bras « avant » sur les deux modèles ; bras « version intégrée ».
3. Les changements de la skill, un à la fois. CR3 avant ou avec
   l'application de R1 (`L2-claude-md.md`).
4. Bras « après », dont les runs au niveau `medium`.

Versé au lot L6 : la relecture des l. 44 à 51 après le verdict sur les
hooks (CR7). Hors `claude/` : rien ; l'ADR-0010 n'est pas rouvert, sauf
si le bras « version intégrée » y conduit.

**Le dossier `skills/code-review` est clos pour la phase 1 le 2026-12-22.
Les deux skills du workflow de conception sont auditées ; la clé d'effort
sans effet de `plan.md` §3.7 est tranchée dans ses quatre corpus.**

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes ; 14 fichiers suivis dans le corpus ; historique de
  la skill (`git log --follow`) ;
- `variants/skill-B2.md` identique à `SKILL.md` (`diff`) ; l'unique
  différence entre B et B2 (la parenthèse d'exemples ADR) ;
- les étapes numérotées de la variante A, dont l'étape 4 ;
- les 17 lancements de `/code-review` dans `~/.claude/projects/` : date,
  arguments, modèle, texte développé, effort enregistré (clés `effort`
  et `perTurnEffort` des événements), tokens de sortie, durée ;
  comptages de T4 par script
  (`/tmp/claude-1000/s/535147108099/scratchpad/cr_scan.py` et
  `/tmp/claude-1000/s/535147108099/scratchpad/cr_usage.py`, non
  conservés dans le repo) ;
- `L1-evaluation-resultats.md` §2.3, §3.3 et §4.1 pour le rejeu du
  4 décembre ; `L1-evaluation.md` l. 42-47 et 127-131 ;
- verdicts E9 (`L1-epinglages.md` l. 229) et R1 (`L2-claude-md.md`
  l. 629) ;
- `--from-context` dans `commands/adr.md` ;
- l'ADR-0010 en entier ; `tasks/code-review-fable-eval-2026-08.md`,
  section Résultats.

Non vérifié, et dit comme tel dans les constats :

- tout comportement de la version intégrée : seule sa description servie
  en session a été lue ;
- ce qui s'exécute si le modèle appelle la skill, et le sort de
  `/code-review ultra` ;
- la cause de l'écart entre `high` et `medium` (le mot, ou le dépôt) ;
- le contenu et la valeur des 101 findings ;
- le chargement d'une règle à `paths:` quand le code n'est lu que par
  `git diff` ;
- la grille elle-même, lue par ses résumés du lot L0.
