# Lot L3 — dossier `commands/prd`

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
> run de `/prd` n'a été lancé pour ce rapport : tout ce qui est dit du
> comportement d'un modèle est une lecture du texte, pas une mesure.

## 1. Périmètre et état relevé

Relevé du 2026-12-21 (`git ls-files`, `wc -l`, `git log`, `git blame`).

| Fichier | Lignes | Rôle | Lu par |
|---|---|---|---|
| `claude/commands/prd.md` | 345 | la command | le modèle qui exécute `/prd` |
| `claude/commands/prd/evals/README.md` | 174 | doctrine et protocole du corpus | la session auteur (« A ») et Greg |
| `claude/commands/prd/evals/prd.eval.json` | 68 | 4 evals | la session auteur, le correcteur |
| `claude/commands/prd/evals/setup-eval-cwd.sh` | 83 | montage des CWD | exécuté, pas lu comme prompt |
| `claude/commands/prd/evals/fixtures/output-canvas-interview-script.md` | 34 | 15 tours scriptés | le pilote `drive-session.py` |

Lus aussi, hors dossier, parce que la command les cite :
`docs/methodology/conventions/prd.md` (123 lignes) ; existence contrôlée de
`adr/0013-format-prd-canonique.md`, de `commands/progress.md`, `grill.md`,
`planning.md`, de `skills/claude-md/SKILL.md` et de
`claude/evals/drive-session.py`.

Historique de `prd.md` : 10 commits. Les deux couches qui comptent :

- `de00d79` (2026-04-18) : réécriture en français, mode strict, règles
  d'interaction, validation en 3 blocs ;
- `72b6766` (2026-07-28) : refonte sur le canvas de 11 sections (ADR-0013),
  phases Objectifs et Contraintes, critères de skip, frontière du PRD.

La command a été lue par l'audit du 2026-08-07 dans une passe sur toute la
surface, sans constat ; ses « chorégraphies d'interview » y étaient classées
« opérations fragiles à script exact » (`L0-lectures.md` §1).

## 2. Points transversaux

### T1 — Qui lit `/prd`

| Aujourd'hui | Après la phase 3 |
|---|---|
| `model: opus` (l. 5) : Opus pour le **premier tour** seulement, puis le modèle de session (`L1-epinglages.md`, constat mesuré) | la ligne `model` part (E6, accepté le 2026-12-04) : le modèle de session du début à la fin, soit Opus 5.5 par défaut, Fable 5.2 quand Greg le choisit |

Conséquence : les deux cibles sont des lecteurs réels, et l'essentiel d'une
interview tourne déjà sur le modèle de session. Aucun constat nouveau sur la
l. 5 ; E6 suffit.

### T2 — État du corpus d'evals

| Point | Constat |
|---|---|
| Taille | 4 evals : gate du mode strict ; absence de pré-flight ; début d'interview ; interview complète scriptée (15 tours) |
| Dernier run connu | 2026-07-28, « vert 4/4 PASS (sessions B Opus/high automatisées, 4 graders Sonnet isolés) » (`tasks/progress-archive.md` l. 3914-3917). **1 run par cas** |
| Résultats conservés | aucun fichier de résultats suivi dans le dossier |
| Cibles actuelles | **jamais joué sur Opus 5.5 ni sur Fable 5.2** |
| Effort réellement appliqué | inconnu : le réglage passe par une clé sans effet (X1) |
| Bras « sans » | n'existe pas : le corpus mesure la conformité au contrat, pas l'effet d'une règle |
| Chemins non couverts | Phase 10 exécutée ; Phase 8 skippée ; routage de stack avant la Phase 9 ; `$ARGUMENTS` (le README les liste lui-même en « Axes futurs ») |

Ce corpus sait donc dire « le contrat tient encore » sur le chemin scripté.
Il ne sait pas vérifier une réécriture des critères de skip (P1) ni un
changement de la manière de poser les questions (P2) : il faudrait des cas
neufs.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `prd.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-6 | Frontmatter (`model: opus`) | déjà tranché | E6 |
| 12-15 | Canvas de référence, « (acté par ADR-0013) » | garder ; mention à signaler | P6 |
| 17 | Fichier de sortie, `$ARGUMENTS` | garder | — |
| 21-42 | Mode strict | garder | — (§5) |
| 48 | Une question à la fois | garder | P2 (mention) |
| 49 | Options A/B/C | garder | — |
| 50 | Reformuler sur les seules réponses ambiguës | signaler | P3 |
| 51-53 | YAGNI, trade-offs, langue | garder | — |
| 55-60 | Frontière du PRD et routage | garder | — (§5) |
| 66-68 | Phases obligatoires sauf 8 et 10 | signaler | P2 |
| 70-74 | Phase 1, « Reformuler pour valider » | signaler | P3 |
| 76-97 | Phases 2 à 4 | garder | — |
| 99-103 | Phase 5, exemples d'options | signaler | P4 |
| 105-130 | Phases 6 et 7 | garder | — |
| 132-133 | Capture « prototype » / « exploration » | réécrire | P1 |
| 135-143 | Phase 8 et son critère de skip | réécrire | P1 |
| 145-157 | Phase 9, test à deux axes | garder | — (§5) |
| 159-168 | Phase 10 et son critère de skip | réécrire | P1 |
| 170-188 | Phases 11 et 12 | garder | — |
| 192-216 | Contrôle de cohérence ; commentaire HTML l. 194-196 | garder ; commentaire à signaler | P6 |
| 220-268 | Validation en 3 blocs | garder ; un oubli à signaler | P5 |
| 272-332 | Format de sortie | garder | — (§5) |
| 336-345 | Après génération | garder | — |

### 3.2 Dossier `evals/`

| Fichier, lignes | Objet | Classe | Constat |
|---|---|---|---|
| `README.md` 93-96 | flags de référence des sessions B | réécrire | X1, X2 |
| `README.md` 130 | « doivent tourner sur Opus » | réécrire | X2 |
| `README.md` 3, 25, 114, 132, 173 | passages d'avant la refonte ADR-0013 | réécrire | X3 |
| `README.md`, reste | doctrine, fixtures, protocole A → B → A | garder | — |
| `prd.eval.json` | 4 evals | garder ; couverture à étendre | X4 |
| `setup-eval-cwd.sh` | montage des CWD | garder | — |
| `fixtures/output-canvas-interview-script.md` | 15 tours | garder | X4 (mention) |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### P1 — Critères de skip écrits comme un test de mots

- **Localisation** : `prd.md` l. 132-133, l. 137, l. 139, l. 161.
- **Texte** : « capturer si le projet est décrit comme "prototype" ou
  "exploration" dans la réponse » ; « skipper cette phase si la réponse en
  Phase 4 (Interface) est "application web" ou "extension" » ; « Si le
  projet produit des fichiers/données de sortie : » ; « skipper cette phase
  si la Phase 7 (Périmètre) contient les mots "prototype" ou "exploration"
  dans la description du projet ».
- **Pattern** : mauvais degré de liberté (grille, groupe 2) : un test
  lexical exact pour ce qui est un jugement.
- **Raison** :
  - La convention, qui « fait foi » (l. 14-15), dit l'intention : Format de
    sortie « omise si l'interface est une UI » ; comportement sur erreur
    « omise pour un prototype ou une exploration ». La command la traduit en
    liste de mots.
  - Lu à la lettre, « contient les mots » se déclenche sur « ce n'est pas un
    prototype » et ne se déclenche pas sur « POC », « maquette » ou « un
    essai ». De même, une application de bureau ou mobile est une UI sans
    être « application web » ni « extension ».
  - La Phase 8 porte une seconde condition (l. 139) sans dire quoi faire
    quand elle est fausse : un CLI ou une API qui ne produit aucun fichier
    n'est ni dans le skip ni dans la question.
  - Le mot est attendu « dans la réponse » de la Phase 7 (l. 132-133), alors
    qu'un utilisateur peut l'avoir dit dès la Phase 1.
- **Ce qui plaide pour le texte actuel** : le critère lexical a été voulu
  pour être déterministe et testable (`72b6766`), et l'eval
  `output-canvas-11-sections` passe avec lui.
- **Confiance** : moyenne. Le pattern est documenté ; aucun échec n'a été
  observé, et le seul chemin testé contient le mot exact « prototype ».
- **Action** : réécrire les trois critères sur l'intention de la
  convention (interface graphique ; projet décrit comme prototype ou
  exploratoire, où que ce soit dans l'interview), et dire le cas « aucun
  livrable de sortie ». Texte exact au diff.
- **Vérification** : le corpus ne couvre que le chemin « skip, mot exact ».
  Cas à ajouter avant d'appliquer : négation (« pas un prototype »),
  synonyme (« POC »), mot absent, interface graphique hors liste.

### P2 — Phases toutes obligatoires, questions entre guillemets : le cas de l'information déjà donnée

- **Localisation** : `prd.md` l. 48, l. 66-68, et les douze questions
  citées (l. 72, 78, 86, 95, 101, 107, 120, 141, 147, 163, 172, 185).
- **Texte** : « Une question à la fois » ; « Progresser à travers les
  phases dans l'ordre. […] **Toutes les autres phases sont
  obligatoires.** » ; puis une question rédigée par phase.
- **Pattern** : même forme que le C1 de `code-mentor`
  (`essai-doctor-prompt-audit.md`) : script exact pour une étape de
  jugement. C'est aussi le point laissé ouvert par `L0-lectures.md` §1 : le
  guide de migration demande un A/B sans l'échafaudage, jamais fait pour
  `/prd`.
- **Raison** : rien ne dit quoi faire quand une réponse couvre plusieurs
  phases (« c'est un CLI pour moi seul » dès la Phase 1). Un lecteur
  littéral repose les questions des Phases 3 et 4. Ce peut être voulu : une
  confirmation explicite par phase est défendable pour un document gelé.
- **Ce qui n'est pas en cause** : l'ordre des phases, les 3 blocs et le
  canvas sont le contrat du produit, assertés par les evals et protégés par
  la règle DN2 du CLAUDE.md global. Les retirer n'est pas une hypothèse
  ouverte ici.
- **Confiance** : basse. L'intention n'est pas connue et aucun échec n'est
  relevé.
- **Action** : signaler. À décider par Greg : (a) chaque phase est posée
  quoi qu'il arrive, et le texte reste ; (b) une phase déjà couverte se
  confirme en une ligne au lieu d'être reposée, ce qui demande une phrase
  et un cas d'eval neuf (première réponse riche).

### P3 — Deux consignes de reformulation qui se contredisent

- **Localisation** : `prd.md` l. 50 et l. 74 (toutes deux de `de00d79`).
- **Texte** : « reformuler uniquement sur les réponses ambiguës » ;
  « Reformuler pour valider la compréhension. »
- **Pattern** : contradiction interne à un fichier d'instructions.
- **Raison** : la règle générale borne la reformulation, la Phase 1 la
  demande sans condition. Si la Phase 1 est une exception voulue (l'énoncé
  du problème fonde tout le reste), le texte ne le dit pas.
- **Confiance** : basse (intention inconnue ; effet limité à un tour).
- **Action** : signaler. Une demi-phrase suffit dans un sens ou dans
  l'autre.

### P4 — Exemples d'options de la Phase 5 hérités d'un projet précis

- **Localisation** : `prd.md` l. 103 (`de00d79`).
- **Texte** : « Proposer des options concrètes (téléchargement auto, copie
  dans le clipboard, aperçu, etc.). »
- **Pattern** : datation par idiome ; exemples qui ancrent.
- **Raison** : ces trois exemples décrivent une extension de navigateur ou
  un outil de capture. Pour un pipeline de données ou un CLI, ils sont hors
  sujet, et un modèle peut les reprendre tels quels. La Phase 4 (l. 97) dit
  la même chose sans cet écueil : « Proposer des options selon le contexte
  du problème ».
- **Confiance** : basse (heuristique ; aucun échec relevé).
- **Action** : signaler. Réécriture possible sur le modèle de la l. 97.

### P5 — Le workflow nominal n'est validé dans aucun bloc

- **Localisation** : `prd.md` l. 224-266.
- **Texte** : Bloc 1 « Problème, Objectifs, Utilisateurs, Interface » ;
  Bloc 3 « Acceptance criteria : [N] scénarios nominaux, [N] comportements
  d'erreur, [N] indicateurs ».
- **Pattern** : aucun de la grille ; écart interne relevé en passant.
- **Raison** : la réponse de la Phase 5 alimente la section « Utilisateurs
  & scénarios » sans être reformulée avant la génération. Les stories, les
  cas d'erreur et les indicateurs ne sont validés qu'en nombre. Le PRD
  étant gelé ensuite, c'est le seul contenu qui échappe à la validation
  explicite.
- **Confiance** : haute sur l'écart (lecture) ; aucune sur son importance.
- **Action** : signaler. Hors objet strict de l'audit (ce n'est pas un
  effet de modèle).

### P6 — Notes de provenance lues par le modèle

- **Localisation** : `prd.md` l. 13 et l. 194-196.
- **Texte** : « (acté par ADR-0013) » ; commentaire HTML « Règle
  relocalisée depuis le CLAUDE.md global (audit 2026-07, DN3 —
  tasks/claude-md-audit-2026-07.md) ».
- **Pattern** : récits d'historique dans un fichier d'instructions (grille,
  groupe 2).
- **Raison** : le retrait des commentaires HTML de niveau bloc est
  documenté pour les CLAUDE.md (`L0-lectures.md` §4). **Non vérifié pour
  une command** : le commentaire est peut-être envoyé au modèle. Par
  ailleurs « ADR-0013 » désigne un ADR de `~/dotfiles` ; dans un projet qui
  a ses propres ADR, le numéro est ambigu.
- **Confiance** : basse.
- **Action** : signaler. Même cas que le C1 de L2, où le verdict a été de
  laisser les mentions en place.

### X1 — L'effort des sessions d'eval passe par une clé sans effet

- **Localisation** : `evals/README.md` l. 93-96.
- **Texte** : « Flags de référence : `--model opus --settings
  '{"effortLevel":"high"}'` (le pin opus du frontmatter + l'`effortLevel:
  xhigh` du settings réel produisent un 400 en mode `-p`) ».
- **Pattern** : spécificité volatile, contredite par un relevé du repo.
- **Raison** : `effortLevel` de premier niveau ne s'applique à aucun modèle
  en service (`L1-effort.md` §2). Le run du 2026-07-28 annoncé « Opus/high »
  n'a donc pas de niveau d'effort établi. La parenthèse explicative perd
  ses deux prémisses en phase 3 (retrait de `effortLevel: xhigh`, R1 ;
  retrait du pin, E6).
- **Confiance** : haute sur la clé ; **non vérifié sur un run** que ces
  sessions tournaient à `medium`.
- **Action** : réécrire. Modèle et effort deviennent des paramètres
  (`--model <modèle> --effort <niveau>`), selon E10 et la demande de Greg
  du 2026-12-04 (`plan.md` §3.7). À faire avant tout rejeu.

### X2 — Le corpus est prescrit sur Opus seul

- **Localisation** : `evals/README.md` l. 93 et l. 130.
- **Texte** : « `--model opus` » ; « Les sessions B doivent tourner sur
  Opus pour refléter le comportement réel ».
- **Pattern** : contradiction avec une décision postérieure (E6, E10).
- **Raison** : une fois le pin retiré, le comportement réel est celui du
  modèle de session. Le corpus se joue sur Opus 5.5 **et** Fable 5.2.
- **Confiance** : haute.
- **Action** : réécrire, avec X1.

### X3 — Cinq passages du README datent d'avant la refonte

- **Localisation** : `evals/README.md` l. 3, l. 25, l. 114, l. 132, l. 173
  (tous de `a34871a`, 2026-04-27, sauf mention contraire au blame).
- **Texte** : « strict-mode gate, pré-flight Cruft, allègement des phases
  techniques » ; « `<strict_mode_gate | preflight | lightening | …>` » ;
  « (gate, pré-flight, première question d'interview) » ; « ex. saute le
  strict-mode gate, ne lit pas `.cruft.json` » ; « `/claude-md` | ✅
  bootstrap (post-pivot command) | 2 ».
- **Pattern** : faits périmés, contredits par le repo.
- **Raison** : depuis `72b6766`, le pré-flight n'existe plus et lire
  `.cruft.json` **est** l'échec (eval `no-preflight-cruft-instance`). La
  l. 132 donne l'inverse en exemple. `claude-md` est une skill, avec son
  propre corpus (`claude/evals/claude-md-skill/`, `plan.md` §3.3). Une
  session auteur qui lit ce README pour corriger reçoit deux consignes
  contraires.
- **Confiance** : haute.
- **Action** : réécrire les cinq passages.

### X4 — Puissance et couverture du corpus

- **Localisation** : `evals/prd.eval.json` ; `evals/README.md` l. 162-167.
- **Pattern** : aucun de la grille ; condition de la vérification en
  phase 3.
- **Raison** : 1 run par cas en juillet ; deux evals sur quatre vérifient
  l'absence d'un comportement que le prompt ne mentionne plus ; aucun cas
  pour les chemins que P1 et P2 toucheraient. Le coût d'un run de
  l'interview complète (15 tours) n'est pas mesuré.
- **Confiance** : haute sur l'état.
- **Action** : signaler. Deux décisions : quels cas ajouter (liés aux
  verdicts P1 et P2), et l'effectif du rejeu de référence sur les deux
  cibles. Précédent : L2, 10 runs par cas, montée à 30, deux correcteurs à
  l'aveugle. À dimensionner en phase 2, avec le coût mesuré sur un essai.

## 5. Examinés et conservés

- **Mode strict (l. 21-42)** : « Avant toute chose » marque un ordre réel ;
  le message cité est un format à reproduire ; couvert par une eval.
- **Frontière du PRD (l. 55-60) et test à deux axes (l. 150-155)** :
  « non négociable » a sa raison adjacente (la convention). Le doublon avec
  la convention est voulu : les commands portent leurs propres règles de
  périmètre (CLAUDE.md global, Documentary Methodology). Texte conforme à
  la convention (l. 84-90 de celle-ci).
- **Une question à la fois, options A/B/C, 3 blocs validés un à un** :
  contrat d'interview, asserté par les evals. L'outil intégré de question
  à choix n'est pas dans `allowed-tools` ; rien à en conclure sans essai.
- **Canvas de sortie (l. 272-332)** : gabarit qui fixe un format sensible,
  identique à la liste fermée de la convention (11 sections, même ordre).
- **Contrôle de cohérence (l. 198-216)** : contexte que le modèle ne peut
  pas deviner ; quatre vérifications nommées, sans emphase.
- **Chemins et commandes cités** : tous présents (`/progress`, `/grill`,
  `/claude-md`, `/planning`, la convention, l'ADR-0013).
- **Signal `reasoning_extraction`** (`L0-lectures.md` §3.1) : absent ;
  « Expliquer les trade-offs » demande une explication à l'utilisateur, pas
  le raisonnement du modèle.
- **Mode auto (M1)** : la command compte explicitement sur des arrêts pour
  questionner ; la documentation dit ces arrêts respectés
  (`L1-permissions.md` §3.4). Rien à changer, à observer à la revue du
  2027-01-26.
- **`setup-eval-cwd.sh`, script de tours** : conformes aux quatre ids du
  JSON ; aucun constat.

## 6. Départage (D3)

Aucun score composite. « Règle par défaut » = preuve heuristique et
vérifiable par rien : non appliqué.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| X1, X2 | Modèle et effort en paramètres ; corpus sur les deux cibles | 3 | 1 | 1 | relevé (`L1-effort.md` §2), E10 | commande (transcript : modèle et effort effectifs) |
| X4 | Rejeu de référence sur Opus 5.5 et Fable 5.2 ; cas neufs | 3 | 3 | 1 | règle du README (« changement de modèle ») | eval existante et à écrire |
| P1 | Critères de skip réécrits sur l'intention | 2 | 2 | 2 | documenté (pattern) | eval à écrire |
| X3 | README : cinq passages périmés | 1 | 1 | 1 | relevé | lecture |
| P2 | Information déjà donnée : confirmer au lieu de reposer | 2 | 2 | 2 | heuristique | eval à écrire |
| P3 | Lever la contradiction de reformulation | 1 | 1 | 1 | relevé | sonde manuelle |
| P4 | Exemples de la Phase 5 | 1 | 1 | 1 | heuristique | sonde manuelle |
| P5 | Workflow nominal dans un bloc | 1 | 1 | 1 | relevé | eval existante (interview complète) |
| P6 | Notes de provenance | 1 | 1 | 1 | heuristique | rien — **règle par défaut** |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| X1, X2 | **retenus ensemble** : dans `evals/README.md`, les flags de référence deviennent `--model <modèle> --effort <niveau>` (paramètres), la parenthèse sur le 400 part, et le corpus est prescrit sur Opus 5.5 et Fable 5.2. Application en phase 3, avant tout rejeu | 2026-12-21 |
| X3 | **retenu** : les passages des l. 3, 25, 114 et 132 de `evals/README.md` sont réécrits sur le contrat actuel (plus de pré-flight ; lire `.cruft.json` est l'échec) ; la ligne `/claude-md` du tableau l. 173 est retirée, ce README ne portant que le corpus `/prd`. Application en phase 3 | 2026-12-21 |
| X4 | **retenu** : cinq cas neufs (P1 : négation, synonyme, mot absent, interface graphique hors liste ; P2 : première réponse riche) et une attente de plus dans `output-canvas-11-sections` (P5). Principe d'effectif : 30 runs par cas, par bras et par modèle pour les cas qui jugent une réécriture (0 échec sur 30 borne le taux d'échec à environ 10 % à 95 % ; sur 10, à environ 26 %) ; 10 runs pour les quatre gardes existantes, montée à 30 au premier échec ; deux correcteurs à l'aveugle. Ordre de grandeur : 760 runs. **Nombres définitifs fixés en phase 2**, après un run d'essai par type de cas pour mesurer le coût et étaler le rejeu sur plusieurs fenêtres d'usage | 2026-12-21 |
| P1 | **retenu** : les critères de skip sont réécrits sur l'intention de la convention. Phase 8 sautée si l'interface est graphique, section omise si l'utilisateur répond qu'il n'y a aucun livrable de sortie ; Phase 10 sautée si le projet est décrit comme prototype ou exploratoire, où que ce soit dans l'interview. Avant d'appliquer : quatre cas d'eval neufs (négation, synonyme, mot absent, interface graphique hors liste), joués avant et après. Application en phase 3 | 2026-12-21 |
| P2 | **issue (b) retenue** : une phase déjà couverte par une réponse antérieure est confirmée en une ligne au lieu d'être reposée ; chaque phase garde son tour, l'ordre et la validation explicite sont inchangés. Une phrase à ajouter aux règles d'interaction. Avant d'appliquer : un cas d'eval neuf (première réponse riche, couvrant plusieurs phases), joué avant et après. Application en phase 3 | 2026-12-21 |
| P3 | **issue (a) retenue** : la Phase 1 est une exception voulue à la règle n° 3, le problème est toujours reformulé, même quand la réponse est claire. Une demi-phrase à ajouter l. 74 pour le dire. Pas de cas d'eval neuf : relecture du premier échange de `interview-start-empty-cwd`. Application en phase 3 | 2026-12-21 |
| P4 | **issue (a) retenue** : la l. 103 est réécrite sur le modèle de la Phase 4 (« Proposer des options concrètes selon l'interface et le problème »), sans exemples figés. Règle par défaut de D3 levée par Greg sur ce cas. Vérification : relecture du tour de Phase 5 dans les transcripts du rejeu, avant et après, sans cas neuf. Application en phase 3 | 2026-12-21 |
| P5 | **issue (a) retenue** : une ligne « Workflow nominal : [résumé] » est ajoutée au Bloc 1 ; les acceptance criteria restent validés en nombre dans le Bloc 3. Vérification : une attente ajoutée à l'eval `output-canvas-11-sections` (le Bloc 1 mentionne le workflow). Application en phase 3 | 2026-12-21 |
| P6 | **issue (a) retenue** : la parenthèse l. 13 et le commentaire HTML l. 194-196 restent tels quels (règle par défaut de D3, cohérence avec le C1 de L2). Constat gardé au rapport, sans modification | 2026-12-21 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `commands/prd.md` l. 5 | `model: opus` retiré | E6 (rappel) |
| `commands/prd.md` l. 48-53 | une phrase : une phase déjà couverte est confirmée en une ligne | P2 |
| `commands/prd.md` l. 74 | demi-phrase : le problème est toujours reformulé | P3 |
| `commands/prd.md` l. 103 | options de la Phase 5 sans exemples figés | P4 |
| `commands/prd.md` l. 132-133, 137-139, 161 | critères de skip réécrits sur l'intention | P1 |
| `commands/prd.md` l. 226-235 | ligne « Workflow nominal » au Bloc 1 | P5 |
| `evals/README.md` l. 93-96, 130 | modèle et effort en paramètres, deux cibles | X1, X2 |
| `evals/README.md` l. 3, 25, 114, 132, 173 | passages périmés réécrits, ligne `/claude-md` retirée | X3 |
| `evals/prd.eval.json`, `fixtures/` | cinq cas neufs, une attente ajoutée | X4 |

Ordre imposé : X1 et X2 d'abord, puis les cas neufs et le bras « avant »,
puis les changements de `prd.md` un à la fois, puis le bras « après ». P6
reste au rapport sans modification. Le diff proposé est un livrable séparé,
à écrire en phase 3.

**Le dossier `commands/prd` est clos pour la phase 1 le 2026-12-21.**

## 8. Contrôle du rapport

Vérifié le 2026-12-21, par commande ou par relecture du fichier :

- nombres de lignes des cinq fichiers ; fichiers suivis par git ;
- numéros de ligne des textes cités de `prd.md` et du README ;
- dates et commits (`git blame`) des l. 12-15, 23, 48-60, 66-68, 74, 103,
  132-133, 137, 161, 194-196, 222, 268 de `prd.md`, et des l. 3, 25, 93-96,
  130-132, 173-174 du README ;
- existence des chemins cités par la command ;
- conformité du canvas (l. 278-332) et du test à deux axes à la
  convention ;
- dernier run du corpus (`tasks/progress-archive.md` l. 3914-3917) ;
- verdict E6 (`L1-epinglages.md` l. 226) et règle E10 (l. 225).

Non vérifié, et dit comme tel dans les constats :

- tout comportement de modèle (aucun run) ;
- le niveau d'effort réel des sessions d'eval de juillet (X1) ;
- le retrait des commentaires HTML dans une command (P6) ;
- l'effet de `allowed-tools: Read, Write, Glob` sur l'outil de question ;
- le coût d'un run de l'interview complète (X4) ;
- la grille elle-même, lue par ses résumés du lot L0.
