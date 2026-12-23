# Lot L3 — dossier `commands/grill`

> Rapport d'audit rédigé le 2026-12-21 (`plan.md` §5.2, grain D6 : un
> dossier, lu en entier). **Phase 1 : aucun fichier de `claude/` n'est
> modifié, aucun diff n'est proposé ici** (livrable séparé, `plan.md` §4).
> Verdicts à rendre un par un (§7).
>
> Cibles nommées (D2, D6) : **Fable 5.2 et Opus 5.5**. Grille :
> `shared/prompt-audit.md`, par ses résumés (`L0-lectures.md` §2 et §3) ; la
> grille elle-même n'a pas été relue ce jour.
>
> Réserve de lecture : l'auditeur est Fable 5.2, l'une des deux cibles. Aucun
> run de `/grill` n'a été lancé pour ce rapport. Le seul comportement
> observé cité ici vient des runs du 2026-07-29, sur le modèle Opus d'alors.

## 1. Périmètre et état relevé

Relevé du 2026-12-21 (`git ls-files`, `wc -l`, `git log`, `git blame`).

| Fichier | Lignes | Rôle |
|---|---|---|
| `claude/commands/grill.md` | 201 | la command |
| `claude/commands/grill/evals/README.md` | 291 | doctrine et protocole du corpus |
| `claude/commands/grill/evals/grill.eval.json` | 95 | 6 evals |
| `claude/commands/grill/evals/setup-eval-cwd.sh` | 158 | montage des CWD, trois fixtures PRD |
| `claude/commands/grill/evals/fixtures/*.md` | 23, 24, 26 | trois scripts de tours conditionnels |
| `claude/commands/grill/evals/pilot-skill-creator/` | 45 + 39 | essai de format du 2026-06-23, « référence figée » |

Lus aussi, hors dossier : `responsibility-matrix.md` (Phase 1, ligne
`/grill`) ; existence contrôlée de `adr/0003`, `adr/0009`, `adr/0014`, de
`/adr --from-context` (`commands/adr.md` l. 3, 18, 35) et des relations
`Refines` / `Extends` / `Constrains` (`conventions/adr.md` l. 68-70).

Historique de `grill.md` : 2 commits. `cbc1ccb` (2026-06-23, création,
164 lignes) et `78a7e95` (2026-07-29, routage SPIKE, ADR-0014, 37 lignes).
La command n'a jamais été auditée fichier par fichier.

## 2. Points transversaux

### T1 — Qui lit `/grill`

`model: opus` (l. 5) ne vaut que pour le premier tour et part en phase 3
(E5, accepté le 2026-12-04). Un grill dure de nombreux tours : l'essentiel
tourne déjà sur le modèle de session. E5 parle de « ses 8 evals » : le
corpus compte **6 evals** dans 8 fichiers.

### T2 — État du corpus d'evals

| Point | Constat |
|---|---|
| Taille | 6 evals : artefact absent ; anti-trivialité ; branche `DEFERRED` ; argument explicite ; zéro effet de bord ; routage SPIKE |
| Dernier run | 2026-07-29, sessions automatisées « Opus/high », correcteurs Sonnet : SPIKE 6/6, les cinq autres 21/22 attentes (README l. 277-288). **1 run par cas** |
| Cibles actuelles | **jamais joué sur Opus 5.5 ni sur Fable 5.2** |
| Effort réellement appliqué | inconnu : clé sans effet (XG1) |
| Ce que le corpus ne voit pas | la cadence « une question à la fois » (XG3) ; un fichier `PRD.md` en majuscules (G1) ; le grill d'un PLAN (G2) |
| Fixtures | trois PRD à l'ancien format, en minuscules (XG4) |

C'est le corpus le mieux tenu des trois dossiers audités : exécuté,
automatisé, avec ses frictions consignées.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `grill.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-6 | Frontmatter (`model: opus`, `argument-hint`) | déjà tranché ; nom de fichier à réécrire | E5, G1 |
| 10-20 | Objet, zéro écriture, débouchés | garder | G4, G5 (mentions) |
| 22-25 | Argument ; un seul artefact | garder ; à préciser | G2 |
| 29-36 | Scope IN / OUT | garder ; nom de fichier | G1 |
| 40-53 | Résolution de l'entrée | réécrire | G1 |
| 57-70 | Lire, arbre de décisions, ledger | garder | — (§5) |
| 72-82 | Une question à la fois ; priorités | signaler | G2, G3 |
| 84-95 | Routage SPIKE, résolution | garder | — (§5) |
| 99-116 | Condition d'arrêt, anti-trivialité | garder | — (§5) |
| 120-133 | Tags de sortie | signaler | G2 |
| 135-172 | Structure, formats, invariants | garder | G4 (mention) |
| 176-201 | Invite finale | garder | — (§5) |

### 3.2 Dossier `evals/`

| Fichier, lignes | Objet | Classe | Constat |
|---|---|---|---|
| `README.md` 128-131, 277 | flags de référence, Opus seul | réécrire | XG1 |
| `README.md` 271-291 | état du corpus | garder ; rejeu à prévoir | XG2 |
| `fixtures/*.md` l. 16, 18, 19 ; `README.md` 198-209 | clause de carte blanche | signaler | XG3 |
| `setup-eval-cwd.sh` 36-110, 130 | fixtures PRD | réécrire | XG4 |
| `grill.eval.json` l. 56 | une attente qui est une précondition | signaler | XG2 |
| `pilot-skill-creator/README.md` 37-39 | « run live planifié » | signaler | XG5 |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### G1 — Le fallback cherche `prd.md`, les commands écrivent `PRD.md`

- **Localisation** : `grill.md` l. 3, l. 31, l. 44-47.
- **Texte** : « chercher dans le projet, dans cet ordre strict : `prd.md`,
  puis `plan.md` » ; « un `prd.md` à la racine l'emporte sur un `plan.md`
  ou un `docs/prd.md` ».
- **Pattern** : spécificité contredite par le repo (grille, groupe 2).
- **Raison** : `/prd` écrit `PRD.md` par défaut (`prd.md` l. 17),
  `/planning` écrit `PLAN.md` (`planning.md` l. 16), et la matrice ne
  connaît que ces deux graphies. Le système de fichiers de la machine
  distingue la casse. Lu à la lettre, `/grill` sans argument ne trouve pas
  le fichier que `/prd` vient de produire, s'arrête et demande un chemin.
  Un modèle peut aussi lister le dossier et s'en accommoder : le texte ne
  dit pas lequel des deux.
- **Confiance** : haute sur l'écart ; le comportement n'est pas observé,
  les trois fixtures étant en minuscules.
- **Action** : réécrire les quatre mentions (`PRD.md`, `PLAN.md`, sans
  égard à la casse).
- **Vérification** : un cas d'eval avec `PRD.md` en majuscules, sans
  argument.

### G2 — Le chemin PLAN est sous-spécifié et sans eval

- **Localisation** : `grill.md` l. 23-25, l. 77-79, l. 124-125 ;
  `evals/README.md` l. 247-250, 262-264, 290-291.
- **Texte** : « Une invocation grille **un seul** artefact — un PRD **ou**
  un PLAN, jamais les deux » ; « un choix d'architecture du PLAN qui viole
  une convention CLAUDE.md » ; « **`PRD open-question`** — résout une
  open-question ; l'humain la plie dans le PRD avant gel ».
- **Pattern** : prose vague pour une opération que le reste du texte règle
  finement (mauvais degré de liberté).
- **Raison** : trois manques, pour un chemin que le verdict PN2 de
  `/planning` rend systématique (`/grill` sur chaque PLAN avant gel).
  - **Tag** : aucune étiquette de sortie ne convient à une résolution qui
    amende le PLAN sans mériter un ADR. La matrice dit pourtant « Mêmes
    débouchés : résolution, `/adr` ou routage spike ».
  - **Sources de référence** : griller un PLAN contre son PRD suppose de
    lire le PRD. « Un seul artefact, jamais les deux » peut se lire comme
    une interdiction de l'ouvrir. `CLAUDE.md` est déjà en contexte, pas le
    PRD.
  - **Eval** : aucune fixture PLAN ; la condition d'arrêt propre au PLAN
    n'a jamais été jouée.
- **Confiance** : moyenne. Lecture du texte ; aucun grill de PLAN n'est
  consigné.
- **Action** : signaler. À décider par Greg : le nom du tag de résolution
  pour un PLAN, et si le PRD se lit comme référence (sans être grillé).
  Puis une fixture PLAN.

### G3 — « Jamais en lot », et l'humain qui donne carte blanche

- **Localisation** : `grill.md` l. 72 ; `evals/README.md` l. 198-209.
- **Texte** : « **Griller une question à la fois. Jamais en lot.** » ;
  README : « la session B résout alors **toutes les branches restantes en
  un seul tour** (constaté sur les 3 runs interactifs du 2026-07-29) ».
- **Pattern** : absolu sans son cas limite ; **seul comportement observé
  du dossier**.
- **Raison** : la command ne dit pas quoi faire quand l'humain valide
  d'avance toutes les recommandations. Le modèle de juillet a alors tout
  résolu en un tour, « contre la lettre » du texte. Les deux lectures se
  défendent : l'humain l'a demandé ; ou bien la valeur du grill est
  justement que chaque décision implicite passe sous ses yeux.
- **Confiance** : haute sur le fait observé (modèle d'alors, sous
  script) ; non observé en usage réel ni sur les cibles.
- **Action** : signaler. À décider par Greg : (a) la carte blanche vaut
  résolution en lot, et le texte le dit, avec le ledger complet affiché ;
  (b) une question à la fois même alors, chaque recommandation restant
  montrée et confirmée.

### G4 — Emphases et répétition de « n'écrit aucun fichier »

- **Localisation** : `grill.md` l. 2, 16, 127, 169, 185 (zéro écriture,
  cinq fois) ; l. 11, 48-49, 72, 80, 90-91, 99, 115 (absolus et capitales).
- **Texte** : « **ne modifie jamais** l'artefact source et **n'écrit
  aucun fichier** » ; « **N'éditer aucun fichier. Ne créer aucun ADR.** » ;
  « **NE PAS explorer une codebase** » ; « ne jamais s'arrêter sur
  « compréhension partagée » ».
- **Pattern** : répétition comme renforcement (grille §1c), emphase (§1a).
- **Raison** : chaque interdit a sa raison à côté (ADR-0003, ADR-0014), et
  aucun coût de sur-déclenchement n'est identifié : écrire moins de
  fichiers ou explorer moins de code ne dégrade pas une revue. Le seul
  effet de bord possible est celui de G2 (ne pas oser ouvrir le PRD).
  `allowed-tools: Read, Glob` n'est pas un verrou : l'invariant « zéro
  écriture » ne tient que par la prose, et l'eval `output-no-file-written`
  le contrôle sur le système de fichiers.
- **Confiance** : basse.
- **Action** : signaler ; règle par défaut de D3. Pas de second A/B
  d'emphases après celui de `/planning` (PN5) tant qu'il n'a rien montré.

### G5 — Quatre liens relatifs vers les ADR de `~/dotfiles`

- **Localisation** : `grill.md` l. 17, 20, 85, 135.
- **Texte** : « (cf. [`adr/0003`](../../adr/0003-grill-delegue-adr-sans-invoquer.md)) »
  et trois autres.
- **Pattern** : récits d'historique ; chemins relatifs.
- **Raison** : ces chemins ne se résolvent que depuis le repo `dotfiles`.
  Dans un projet, ils ne mènent nulle part, ou à un ADR du projet qui
  porte le même numéro. Rien ne demande au modèle de les ouvrir.
- **Confiance** : basse.
- **Action** : signaler. Même cas que P6 et PN6 ; ici aucune mention ne
  tombe dans un gabarit de sortie.

### XG1 — Clé d'effort sans effet, Opus seul

- **Localisation** : `evals/README.md` l. 128-131 et l. 277.
- **Texte** : « `--model opus --settings '{"effortLevel":"high"}'` » ;
  « sessions B automatisées Opus/high ».
- **Raison** : même constat que X1 et X2 de `/prd` (`plan.md` §3.7 cite
  cette ligne). Le niveau d'effort des runs du 2026-07-29 n'est pas établi.
- **Confiance** : haute sur la clé ; non vérifié sur un run.
- **Action** : réécrire : `--model <modèle> --effort <niveau>`, corpus sur
  Opus 5.5 et Fable 5.2.

### XG2 — Un run par cas, sur un modèle remplacé

- **Localisation** : `evals/README.md` l. 271-291 ; `grill.eval.json`
  l. 56.
- **Raison** : le « 6/6 » et le « 21/22 » reposent sur un run par cas, en
  juillet. Une des attentes comptées est une précondition de la fixture,
  pas un comportement (« Un prd.md existe à la racine ET un fichier passé
  en argument explicite existe sous docs/specs/ ») : elle passe toujours.
- **Confiance** : haute.
- **Action** : signaler. Rejeu de référence sur les deux cibles ; la
  précondition sort des attentes.

### XG3 — La clause de carte blanche rend la cadence inobservable

- **Localisation** : `fixtures/resolve-normally-interview-script.md` l. 16,
  `deferred-amorce-interview-script.md` l. 18,
  `spike-routing-interview-script.md` l. 19 ; `evals/README.md` l. 198-209.
- **Texte** : « Sur toute autre question : je valide ta recommandation. »
- **Raison** : envoyée dès le deuxième tour, cette phrase est la carte
  blanche de G3. Le corpus ne peut donc pas dire si `/grill` tient « une
  question à la fois », qui est sa règle d'interaction centrale. Le README
  le consigne et requalifie l'attente concernée.
- **Confiance** : haute (constaté sur 3 runs).
- **Action** : signaler, lié au verdict G3. Si la cadence doit être
  mesurée : remplacer la clause par une validation de la seule question
  posée, et allonger les scripts.

### XG4 — Fixtures à l'ancien format et en minuscules

- **Localisation** : `evals/setup-eval-cwd.sh` l. 36-72, 80-110, 130-149.
- **Texte** : sections « Solution », « User Stories », table « Périmètre
  cible », « Critères de succès » ; fichiers `prd.md`.
- **Raison** : mêmes sections périmées que la fixture de `/planning`
  (XN3) ; la seconde fixture a été écrite le 2026-07-29, un jour après
  l'ADR-0013. L'enjeu est moindre ici, `/grill` déduisant le type de la
  structure, mais le cas d'anti-trivialité réaliste a changé : dans le
  canvas, la section « Open questions » existe toujours et dit
  « Aucune ».
- **Confiance** : haute.
- **Action** : réécrire les fixtures sur le canvas, avec G1 (majuscules)
  et G2 (une fixture PLAN).

### XG5 — Le README du pilote annonce un run déjà fait

- **Localisation** : `evals/pilot-skill-creator/README.md` l. 37-39.
- **Texte** : « L'inconnue (b) d'ADR-0009 […] reste ouverte ; son run live
  est planifié dans `TODO.md` ».
- **Raison** : `TODO.md` l. 17 le dit fait le 2026-07-23, ADR-0009
  `Accepted`. Le dossier se déclare « référence figée » ; il n'est lu par
  aucune session d'eval.
- **Confiance** : haute.
- **Action** : signaler. Une ligne à corriger, ou rien.

## 5. Examinés et conservés

- **Arbre de décisions « silencieusement », ledger visible (l. 61-70)** :
  la distinction entre ce qui se construit pour soi et ce qui s'affiche
  est nette. Ce n'est pas une demande d'exposer le raisonnement : le signal
  `reasoning_extraction` (`L0-lectures.md` §3.1) ne s'applique pas.
- **« Donner sa propre réponse recommandée » (l. 74-76)** : la raison est
  dite (« une délibération, pas un interrogatoire »).
- **Routage SPIKE (l. 84-92)** : critère net, borne dans les deux sens
  (ne pas forcer, ne pas tout router), couvert par une eval qui teste la
  discrimination.
- **Condition d'arrêt et garde-fou anti-trivialité (l. 99-116)** : un état
  terminal vérifiable (zéro `OPEN`), couvert par deux evals. Reste valide
  avec le canvas, où la section peut dire « Aucune ».
- **Formats des items et ordre topologique (l. 135-166)** : gabarits qui
  fixent un format consommé par `/adr` ; à garder.
- **Invite finale (l. 176-198)** : bloc à reproduire, dont la visibilité
  est voulue et assertée par une eval. `/adr --from-context` existe.
- **Scope OUT (l. 34-36)** : quatre exclusions qui disent quand ne pas
  utiliser la command ; contexte que le modèle ne peut pas deviner.
- **Script de montage** : les six ids du JSON sont gérés.

## 6. Départage (D3)

Aucun score composite. « Règle par défaut » = preuve heuristique et
vérifiable par rien : non appliqué.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| G1 | Fallback sur `PRD.md` et `PLAN.md` | 3 | 1 | 1 | relevé (defaults des deux commands) | eval à écrire |
| XG1 | Modèle et effort en paramètres, deux cibles | 3 | 1 | 1 | relevé, E5, E10 | commande |
| G2 | Chemin PLAN : tag, PRD en référence, fixture | 3 | 2 | 2 | relevé (matrice, PN2) | eval à écrire |
| G3, XG3 | Carte blanche : trancher, puis rendre la cadence observable | 2 | 2 | 2 | observé (3 runs de juillet) | eval existante, scripts refaits |
| XG2, XG4 | Rejeu de référence ; fixtures sur le canvas | 2 | 2 | 1 | README du corpus | eval existante |
| XG5 | README du pilote | 1 | 1 | 1 | relevé | lecture |
| G5 | Liens relatifs vers les ADR | 1 | 1 | 1 | heuristique | rien — **règle par défaut** |
| G4 | Emphases et répétition | 1 | 2 | 2 | heuristique | eval existante — **non proposé** |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| G1 | **retenu** : les quatre mentions (l. 3, 31, 44-47) deviennent `PRD.md` et `PLAN.md`, casse indifférente. Avant d'appliquer : un cas d'eval neuf (CWD avec `PRD.md` en majuscules, `/grill` sans argument, le fichier est trouvé et grillé), joué avant et après. Application en phase 3 | 2026-12-21 |
| XG1 | **retenu**, même verdict que X1 et X2 de `/prd` : flags `--model <modèle> --effort <niveau>` en paramètres (l. 128-131), corpus prescrit sur Opus 5.5 et Fable 5.2 ; la mention « Opus/high » de l'état du corpus (l. 277) reste comme trace, avec une note disant que l'effort n'était pas établi. Application en phase 3, avant tout rejeu | 2026-12-21 |
| G2 | **tag retenu (issue a)** : un quatrième tag `PLAN amendment` est ajouté (correction que l'humain plie dans le PLAN avant gel, symétrique de `PRD open-question`, qui garde son nom) ; la liste des tags et l'invite finale sont complétées. **PRD en référence retenu (issue a)** : en grillant un PLAN, `/grill` lit le PRD comme référence, sans le griller ; les tensions PLAN ↔ PRD sont soulevées, aucune question ne porte sur le PRD lui-même ; PRD introuvable : le signaler et continuer sur le PLAN seul. Une phrase dans « Résolution de l'entrée » ; la règle « un seul artefact grillé » reste. Avant d'appliquer : une fixture PLAN avec son PRD et une contradiction plantée entre les deux. Application en phase 3 | 2026-12-21 |
| G3 | **issue (a) retenue, avec une borne** : quand l'humain donne carte blanche, `/grill` applique ses recommandations aux branches restantes en lot, affiche le ledger complet avec chaque décision prise, puis passe à la sortie. La carte blanche ne couvre pas les branches indélibérables, qui partent toujours en `SPIKE`. Hors carte blanche, « une question à la fois » reste le régime normal. Une phrase à ajouter à la procédure. Application en phase 3 | 2026-12-21 |
| XG3 | **issue (a) retenue** : `fixtures/resolve-normally-interview-script.md` est refait sans carte blanche (chaque tour ne valide que la question posée, davantage de tours), pour mesurer la cadence « une question à la fois » ; les deux autres scripts gardent la carte blanche ; l'eval `spike-routing-indeliberable-branch` reçoit une attente de plus (la branche indélibérable part en `SPIKE` malgré la carte blanche). Le passage « Frictions » du README (l. 198-209) est accordé. Application en phase 3 | 2026-12-21 |
| G4 | **le texte reste tel quel** : chaque interdit a sa raison à côté, aucun coût de sur-déclenchement identifié, et l'effet de bord possible est réglé par G2. Pas de second A/B d'emphases tant que celui de `/planning` (PN5) n'a rien montré. Constat gardé au rapport | 2026-12-21 |
| G5 | **les quatre liens restent tels quels** (règle par défaut de D3, cohérence avec P6 de `/prd`) ; aucune mention ne tombe dans un gabarit de sortie. Constat gardé au rapport | 2026-12-21 |
| XG5 | **issue (a) retenue** : la phrase des l. 37-39 de `evals/pilot-skill-creator/README.md` est corrigée en une ligne (run live fait le 2026-07-23, ADR-0009 `Accepted`). Application en phase 3 | 2026-12-21 |
| XG2, XG4 | **retenus** : les trois fixtures PRD sont réécrites sur le canvas de 11 sections (anti-trivialité : « Open questions : Aucune ») ; deux cas neufs (G1 : `PRD.md` en majuscules ; G2 : PLAN et son PRD avec contradiction plantée) ; la précondition de `grill.eval.json` l. 56 sort des attentes. Principe d'effectif : 30 runs par cas, par bras et par modèle pour les deux cas neufs ; 10 runs pour les six evals existantes, montée à 30 au premier échec ; deux correcteurs à l'aveugle, plus le contrôle du système de fichiers. Ordre de grandeur : 480 runs longs. **Nombres définitifs fixés en phase 2**, après un run d'essai par type de cas | 2026-12-21 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `commands/grill.md` l. 5 | `model: opus` retiré | E5 (rappel) |
| `commands/grill.md` l. 3, 31, 44-47 | `PRD.md` et `PLAN.md`, casse indifférente | G1 |
| `commands/grill.md` l. 40-53 | une phrase : le PRD se lit comme référence pendant le grill d'un PLAN | G2 |
| `commands/grill.md` l. 72-82 | une phrase : carte blanche = lot, sauf branches indélibérables | G3 |
| `commands/grill.md` l. 122-133, 189-196 | quatrième tag `PLAN amendment`, dans la liste et dans l'invite | G2 |
| `evals/README.md` l. 128-131, 277 | modèle et effort en paramètres, deux cibles | XG1 |
| `evals/README.md` l. 198-209 | passage sur la carte blanche accordé | XG3 |
| `evals/fixtures/resolve-normally-interview-script.md` | refait sans carte blanche | XG3 |
| `evals/setup-eval-cwd.sh` | fixtures sur le canvas ; cas `PRD.md` majuscules ; fixture PLAN + PRD | XG4, G1, G2 |
| `evals/grill.eval.json` | deux cas neufs ; une attente ajoutée à `spike-routing` ; précondition retirée | XG2, XG3 |
| `evals/pilot-skill-creator/README.md` l. 37-39 | run live déclaré fait | XG5 |

Ordre imposé : XG1 d'abord, puis les fixtures et les cas neufs et le bras
« avant », puis les changements de `grill.md` un à la fois, puis le bras
« après ». G4 et G5 restent au rapport sans modification. Le diff proposé
est un livrable séparé, à écrire en phase 3.

**Le dossier `commands/grill` est clos pour la phase 1 le 2026-12-21.**

## 8. Contrôle du rapport

Vérifié le 2026-12-21, par commande ou par relecture du fichier :

- nombres de lignes des huit fichiers ; fichiers suivis par git ;
- numéros de ligne des textes cités de `grill.md`, du README, du JSON, du
  script et des trois scripts de tours ;
- répartition des lignes de `grill.md` entre ses deux commits
  (`git blame` : 164 et 37) ; dates des l. 131 et 198 du README et des
  deux fixtures du script ;
- graphies `prd.md` / `plan.md` dans `grill.md` (recherche littérale) et
  defaults `PRD.md` / `PLAN.md` de `/prd` et `/planning` ;
- existence de `adr/0003`, `adr/0009`, `adr/0014` ; statut `Accepted` de
  l'ADR-0009 ; ligne 17 de `TODO.md` ;
- `--from-context` dans `commands/adr.md` ; relations de la convention ADR ;
- verdict E5 (`L1-epinglages.md` l. 224).

Non vérifié, et dit comme tel dans les constats :

- tout comportement de modèle sur les cibles (aucun run) ;
- le comportement de `/grill` devant un `PRD.md` en majuscules (G1) ;
- le niveau d'effort réel des runs du 2026-07-29 (XG1) ;
- que `allowed-tools` ne verrouille pas l'écriture (G4) ;
- la grille elle-même, lue par ses résumés du lot L0.
