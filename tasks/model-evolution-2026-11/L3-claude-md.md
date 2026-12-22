# Lot L3 — skill `claude-md` et `claude/templates/`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2, grain D6, mode D8 :
> au grain des commands). Un dossier de skill (`SKILL.md` et trois
> références), son corpus d'evals, et les quatre starters de
> `claude/templates/`, joints parce que `plan.md` §5.2 les rattache à cette
> skill. **Phase 1 : aucun fichier de `claude/` n'est modifié, aucun diff
> n'est proposé ici.** Verdicts à rendre un par un (§7).
>
> Cibles (D2) : la skill sera lue par le modèle de session, **Opus 5.5 ou
> Fable 5.2** (E7 retire son pin `sonnet`). Grille : `shared/prompt-audit.md`,
> par ses résumés (`L0-lectures.md` §2 à §5).
>
> Réserve de lecture : l'auditeur est Fable 5.2. Aucune sonde n'a été
> lancée, aucune eval rejouée. Aucun usage réel de la skill n'est consigné
> dans les fichiers lus : tous les constats de comportement sont des
> lectures du texte, pas des observations.

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`wc -l`, `git log --follow`, `git blame`, `grep`).
Pour les trois références, la date est celle du dernier changement de
contenu, hors le renommage du 2026-09-23.

| Fichier | Lignes | Dernière modification | Evals |
|---|---|---|---|
| `claude/skills/claude-md/SKILL.md` | 314 | 2026-09-23 (blocs `#### Test`, règle `skip:`) | `claude/evals/claude-md-skill/` |
| `reference/instance-aware-flow.md` | 103 | 2026-07-29 | — |
| `reference/output-format.md` | 106 | 2026-07-23 | — |
| `reference/validation-checklist.md` | 86 | 2026-07-23 | — |
| `claude/evals/claude-md-skill/` | 11 fichiers suivis : README (197 l.), 3 cas, 4 JSON de résultats | 2026-09-23 | — |
| `claude/templates/` | 4 fichiers, 120 lignes | 2026-04-18 | aucune |

Historique de la skill, en six dates : command d'origine (2026-03-06) ;
passage en skill et parcours « instance » (2026-04-20 et 04-22) ; retour en
command et campagne d'evals (2026-04-27, d'où viennent les lignes en gras
des l. 21-25, 94 et 116) ; retrait des mentions `.claudeignore`
(2026-07-23, `3b84318`) ; gate « track léger » et canvas ADR-0013
(2026-07-28 et 07-29) ; retour en skill, blocs `#### Test`, corpus porté au
runner officiel (2026-09-23).

L'audit du 2026-08-07 a lu la surface entière sans constat sur ce fichier.

## 2. Points transversaux

### T1 — Qui lit la skill

| Aujourd'hui | Après la phase 3 |
|---|---|
| `model: sonnet` (l. 6), sans `effort` : Sonnet pour le **premier tour** seulement, puis le modèle de session (`L1-epinglages.md`, constat mesuré) | la ligne `model` part, pas de ligne `effort` (E7, accepté le 2026-12-04) : Opus 5.5 par défaut, Fable 5.2 quand Greg le choisit |

Aucun constat nouveau sur la l. 6. Conséquence pour le corpus : XL1.

### T2 — État du corpus d'evals

| Point | Constat |
|---|---|
| Taille | 3 cas à un tour, sur le runner officiel (ADR-0016), `runs: 3` |
| Dernier run | 2026-09-23, 19 runs, 2,30 USD, 3 cas verts (README l. 171-197) |
| Modèle joué | `claude-sonnet-5` pour la skill, alias `sonnet` pour le juge |
| Cibles actuelles | **jamais joué sur Opus 5.5 ni sur Fable 5.2** |
| Effort | aucun flag : défaut du modèle. Ce corpus **n'est pas** un des quatre de `plan.md` §3.7 (pas de clé `effortLevel`) |
| Couverture | 6 des 20 lignes de contrat des blocs `#### Test` ; rien après le premier tour (XL2) |
| Bras « sans » | n'existe pas (`--ablation none`) : le corpus mesure la conformité au contrat |

### T3 — Renvoi C12 de L2 : la ligne `.claudeignore`

Le verdict C12 (`L2-claude-md.md` §7) corrige la ligne du CLAUDE.md global
et renvoie ici la question de son emplacement. Relevé :

- la skill ne cite plus `.claudeignore` depuis le 2026-07-23 (`3b84318`) ;
- elle nomme `permissions.deny` à quatre endroits (`SKILL.md` l. 213 et
  309, `output-format.md` l. 68, `validation-checklist.md` l. 31).

La skill fait donc déjà ce que la ligne demande. Y déplacer la ligne
ajouterait une interdiction à un fichier qui n'a plus la faute. Le
lecteur qui reste à la ligne globale est la session qui écrit un
CLAUDE.md ou une configuration d'exclusion **sans** passer par la skill.
Recommandation : pas de déplacement (verdict demandé en §7, ligne C12).
Précision possible, tirée de `L2-claude-md.md` §9.2 : écrire « règles
`Read` de `permissions.deny` » à la l. 213.

### T4 — `claude/templates/` : la skill ne les consomme pas

`plan.md` §5.2 met les templates dans L3 « si la skill `claude-md` les
consomme ». Vérifié : aucun fichier de la skill ne les cite ; les deux
README du repo les disent « jamais lus par Claude » et « stock pour
`cp` ». Au sens strict du plan, ils sortent de L3. Ils deviennent pourtant
un CLAUDE.md de projet une fois copiés : le constat TP1 les traite à ce
titre, et demande une décision.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `SKILL.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-7 | Frontmatter | `model` déjà tranché ; le reste à réécrire | E7, CL8 |
| 9-13 | Titre, statut des blocs `#### Test` | garder | — (§5) |
| 17-31 | Step 0, gate sur un CLAUDE.md existant | garder ; « étendre » à définir | CL4 |
| 35-45 | Pré-flight, seuil de détection | réécrire | CL1 |
| 47-82 | Gate Cruft + PRD, track léger | garder ; déclaration à loger | CL3 |
| 84-90 | Bloc 1, résumé libre | garder | — |
| 92-121 | Bloc 2, annonce mot pour mot | réécrire | CL1, CL2 |
| 125-139 | Règles d'interaction | garder | — (§5) |
| 143-204 | Phases 1 à 7 | signaler | CL5 |
| 206-214 | Phase 8 | signaler | CL5, CL7 |
| 216-242 | Phases 9 et 10 | garder | — |
| 244-282 | Phase 11, arbre de décision | signaler | CL5 |
| 286-293 | Validation finale | garder | — (§5) |
| 297-299 | Format de sortie | signaler | CL6 |
| 303-314 | Après génération | garder | — |

### 3.2 Références

| Fichier, lignes | Bloc | Classe | Constat |
|---|---|---|---|
| `instance-aware-flow.md` 10-15 | Quand lire | réécrire | CL1 |
| 19-27 | Phase 1 pré-remplie | réécrire | CL1 |
| 31-49 | Phase 2, deux branches | réécrire | CL1 |
| 53-62 | Phase 8 pré-proposée | réécrire | CL1, CL7 |
| 66-103 | Phase 11, copie de l'arbre | garder | — (§5) |
| `output-format.md` 13-72 | Gabarit racine | signaler | CL3, CL6 |
| 76-106 | Gabarits enfant et référence | signaler | CL5 |
| `validation-checklist.md` 13-38 | Checklist | signaler | CL3, CL6 |
| 42-86 | Récapitulatif, porte de génération | garder | — (§5) |

### 3.3 Corpus et templates

| Fichier | Classe | Constat |
|---|---|---|
| `evals/claude-md-skill/README.md` l. 74-76, 102-113 | réécrire | XL1 |
| `evals/claude-md-skill/` (couverture) | signaler | XL2 |
| `claude/templates/` (4 fichiers) | signaler | TP1 |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### CL1 — Le parcours « instance » se déclenche sans Cruft, mais n'est écrit que pour Cruft

- **Localisation** : `SKILL.md` l. 40, 43-45, 96-114 ;
  `instance-aware-flow.md` l. 11, 23, 33-49, 60.
- **Texte** : « Si **au moins un** est présent : afficher le pré-flight » ;
  « Phase 1 (Vue d'ensemble) → confirmation rapide depuis Cruft+PRD ;
  Phase 2 (Stack) → confirmation depuis Cruft » ; « Projet détecté :
  **[project_name]** » ; « Frequent commands : [lister d'après Cruft] ».
- **Pattern** : mauvais degré de liberté (script exact appliqué hors de son
  cas) ; contradiction entre deux fichiers d'instructions.
- **Raison** :
  - **Le seuil a deux définitions.** `SKILL.md` compte l'arborescence
    racine parmi les trois artefacts : tout dossier non vide en a une,
    donc le parcours allégé se déclenche presque toujours. La référence
    demande « une arborescence de composants explicite ».
  - **Le Bloc 2 se reproduit mot pour mot** et annonce des confirmations
    « depuis Cruft » même quand il n'y a pas de Cruft.
  - **La Phase 2 allégée a deux branches** (Cruft ; PRD sans Cruft) et
    aucune pour l'arborescence seule. Les Phases 1 et 8 allégées lisent
    des champs Cruft.
  - Le cas sans Cruft ni PRD est pourtant nommé comme normal l. 74
    (« projet existant, dotfiles, tooling, scripts »).
- **Confiance** : haute sur l'écart ; comportement non observé (le corpus
  ne couvre que des instances Cruft, et le README liste « PRD sans Cruft »
  parmi les axes non couverts).
- **Action** : réécrire. **À décider par Greg** : (a) l'instance, c'est
  Cruft ou PRD ; l'arborescence seule mène à l'interview standard, la
  Phase 11 restant diagnostiquée depuis l'arbre ; (b) garder le seuil
  large et écrire la branche manquante, avec un Bloc 2 à variantes.

### CL2 — L'annonce du Bloc 2 oublie la Phase 9

- **Localisation** : `SKILL.md` l. 104-110, contre l. 116 et
  `instance-aware-flow.md` l. 13.
- **Texte** : « Phases restant à cadrer intégralement » suivies des
  Phases 3, 4, 5, 6, 7 et 10 ; plus bas : « Les Phases 3, 4, 5, 6, 7, 9,
  10 restent telles que définies ».
- **Pattern** : contradiction interne à un fichier d'instructions.
- **Raison** : le bloc affiché à l'utilisateur ne classe la Phase 9
  (Infrastructure) ni comme allégée ni comme restante. Reproduit mot pour
  mot, il annonce un plan d'interview incomplet.
- **Confiance** : haute.
- **Action** : réécrire : une ligne « Phase 9 (Infrastructure) — si
  applicable ». Les `regex` du corpus n'assertent pas cette liste.

### CL3 — La déclaration de track léger est promise, sans endroit où l'écrire

- **Localisation** : `SKILL.md` l. 69-72 ; `output-format.md` l. 17-72 ;
  `validation-checklist.md` l. 13-38 ; ADR-0011 l. 70-73.
- **Texte** : « consigner la classification dans le CLAUDE.md généré
  (section renvoyant à ADR-0011) — c'est la déclaration que l'ADR exige ».
- **Pattern** : contexte manquant ; référence qui ne se résout pas chez le
  lecteur.
- **Raison** :
  - Ni le gabarit de sortie ni la checklist n'ont de section pour cette
    déclaration : sa forme et sa place sont laissées au modèle, après une
    interview de onze phases.
  - « ADR-0011 » est un ADR de `~/dotfiles`. Dans le CLAUDE.md d'un autre
    projet, le numéro seul ne mène nulle part. Le verdict G5 de `/grill`
    laissait les liens en place parce qu'« aucune mention ne tombe dans un
    gabarit de sortie » ; ici, elle y tombe.
  - La question n'est posée qu'à la gate Cruft. Un petit outil sans Cruft,
    cas type du track léger (`memgrep`, cité par l'ADR), n'est jamais
    interrogé, donc jamais déclaré.
- **Confiance** : haute sur les trois écarts.
- **Action** : réécrire : une section au gabarit (critère en une phrase,
  chemin complet de l'ADR) et une ligne à la checklist. **À décider par
  Greg** : poser aussi la question hors Cruft, ou non.

### CL4 — « Étendre » n'a ni parcours ni outil

- **Localisation** : `SKILL.md` l. 5, l. 21, l. 28-31.
- **Texte** : « demander à l'utilisateur s'il veut **remplacer**,
  **étendre** ou **abandonner** » ; `allowed-tools: Read, Write, Glob,
  Bash`.
- **Pattern** : prose vague pour une opération fragile ; outils accordés
  incomplets.
- **Raison** : « abandonner » a un contrat (arrêt, fichier intact).
  « Remplacer » se déduit (interview entière, puis écriture). Rien ne dit
  ce qu'« étendre » change : quelles phases sont posées, comment le texte
  existant est conservé. `Edit` n'est pas accordé ; avec `Write` seul,
  étendre revient à réécrire le fichier entier à travers le modèle. Même
  écart que PR2 sur `/progress`.
- **Confiance** : haute sur l'écart ; aucun usage consigné.
- **Action** : réécrire. **À décider par Greg** : (a) définir « étendre »
  (seules les sections absentes sont interrogées, le texte existant reste
  tel quel, ajout par `Edit`) ; (b) retirer l'option, la gate n'offrant
  plus que remplacer ou abandonner.

### CL5 — L'interview redemande ce que le CLAUDE.md global et les règles à `paths:` chargent déjà

- **Localisation** : `SKILL.md` l. 116, l. 166-174 (Phase 3), l. 185-191
  (Phase 5), l. 193-198 (Phase 6), l. 206-214 (Phase 8), l. 250-262
  (Phase 11) ; `output-format.md` l. 95-106.
- **Texte** : « Les Phases 3, 4, 5, 6, 7, 9, 10 restent telles que
  définies ci-dessous, **même si leur contenu paraît partiellement
  déductible depuis l'instance** » ; « Format de docstring (Google, NumPy,
  JSDoc) ? » ; « Format de commit (conventional commits ?) ».
- **Pattern** : ligne que le modèle sait déjà ; contradiction possible
  entre fichiers d'instructions.
- **Raison** :
  - **Trois phases redemandent des réponses déjà chargées dans toute
    session de Greg.** Phase 3 : `claude/rules/python.md` fixe les
    docstrings Google, les type hints et ruff, et se charge sur tout
    fichier `.py`. Phase 5 : le CLAUDE.md global fixe Conventional Commits
    et le workflow de branches. Phase 6 : il fixe les langues.
  - **Deux copies peuvent diverger.** La page Memory dit qu'entre une
    règle utilisateur et une règle projet aucune ne l'emporte, et que
    Claude peut en choisir une arbitrairement (`L0-lectures.md` §4). Le
    CLAUDE.md global range dans le CLAUDE.md projet les **déviations**,
    pas la reprise de la règle.
  - **La Phase 11 ignore le mécanisme documenté.** Elle propose un
    CLAUDE.md par composant ou un dossier `.claude/reference/` à table de
    routage, que le modèle doit penser à suivre. Elle ne propose jamais
    `.claude/rules/` à `paths:`, que la page Memory destine à « une règle
    propre à une partie du code » et que le repo utilise lui-même. Sur
    les 9 CLAUDE.md de projet trouvés sous `~` (profondeur 3), aucun ne
    cite `.claude/reference`.
- **Contre-argument, à peser** : un CLAUDE.md de projet est versionné et
  lu sans `~/.claude` par un collaborateur ou une session distante. Pour
  ces lecteurs, un fichier qui se suffit a une valeur ; pour un projet
  mono-utilisateur, il n'en a pas.
- **Confiance** : haute sur les faits ; moyenne sur le tort (aucune
  contradiction relevée dans un projet).
- **Action** : signaler. **À décider par Greg** : (a) les Phases 3, 5 et
  6 s'ouvrent sur le défaut global et ne demandent que la dérogation ;
  (b) l'interview reste entière, pour un fichier qui se suffit ; (c) l'un
  ou l'autre selon que le projet est mono-utilisateur ou partagé.
  Séparément : ajouter `.claude/rules/` à `paths:` à l'arbre de la
  Phase 11, à la place ou à côté de `.claude/reference/`.

### CL6 — Le gabarit de sortie fait écrire ce que le code dit déjà

- **Localisation** : `SKILL.md` l. 11 ; `output-format.md` l. 15-72 ;
  `validation-checklist.md` l. 15-20.
- **Texte** : « produire un CLAUDE.md complet » ; « ## Structure du projet
  [Tree structure if relevant] » ; « ### Environnement ### Style de code
  ### Exemple » ; checklist : « Sections obligatoires […] **Stack** ».
- **Pattern** : ligne que le modèle pourrait trouver en lisant le code.
- **Raison** :
  - La page Best practices donne deux questions avant d'écrire une
    ligne : le modèle la trouverait-il dans le code, et irait-il
    regarder ? Deux oui : ne pas l'écrire (`L0-lectures.md` §5). L'arbre
    du projet, la stack d'un `pyproject.toml`, un exemple de code y
    répondent oui.
  - La page Memory vise moins de 200 lignes par fichier ; `/doctor`
    propose de couper ce que le code permet de déduire.
  - La matrice, règle 1 : sur instance Cruft, la stack est dans
    `.cruft.json` « + référence dans CLAUDE.md. Pas de duplication ». Le
    gabarit n'a pas de forme « renvoi » : la Phase 2 allégée confirme la
    stack, puis elle est écrite.
  - Le contrepoids existe dans l'interview (règle 4, YAGNI), pas dans la
    sortie : ni la checklist ni le gabarit ne filtrent une ligne.
- **Relevé, sans attribution** : 2 des 9 CLAUDE.md de projet trouvés
  dépassent 200 lignes (221 et 276). Je ne sais pas lesquels sortent de la
  skill.
- **Confiance** : moyenne (pratique documentée ; effet sur la sortie non
  mesuré).
- **Action** : signaler. Changement possible : retirer du gabarit
  « Structure du projet » et « Exemple » ; ajouter à la checklist le
  filtre à deux questions, appliqué ligne par ligne avant le
  récapitulatif ; écrire la stack Cruft comme un renvoi. Vérifiable
  seulement par une eval de sortie (XL2).

### CL7 — La Phase 8 pré-proposée fige une liste de lecture que CA1 vient de changer

- **Localisation** : `instance-aware-flow.md` l. 57-62 ; `SKILL.md`
  l. 101.
- **Texte** : « Context files : PRD.md (intention figée — omettre si track
  léger sans PRD), progress.md (état courant via /progress) ».
- **Pattern** : contradiction entre fichiers d'instructions ; fait périmé.
- **Raison** : le verdict CA1 (`L3-progress-catchup.md` §7) fait lire à
  `/catchup` le premier checkpoint de `progress.md`, puis les ADR qu'il
  pointe, et le PRD ou le PLAN seulement si la prochaine étape y renvoie.
  La pré-proposition inscrit dans chaque CLAUDE.md de projet l'ancienne
  liste : PRD en tête, ni PLAN ni ADR. « Intention figée » reprend le mot
  que CA1 retire (PRD révisable par ADR, ADR-0001 et 0013). Le CLAUDE.md
  global porte par ailleurs déjà la règle de reprise (Scope Discipline).
- **Confiance** : moyenne.
- **Action** : réécrire, après l'application de CA1 : la pré-proposition
  renvoie à `/catchup` et à `/progress` au lieu de lister des fichiers,
  et « figée » part.

### CL8 — Frontmatter : un argument que rien ne lit, des outils mal ajustés

- **Localisation** : `SKILL.md` l. 4-5.
- **Texte** : « argument-hint: [component-path] » ; « allowed-tools: Read,
  Write, Glob, Bash ».
- **Pattern** : fait contredit par le repo ; outils accordés mal ajustés.
- **Raison** :
  - `[component-path]` est proposé à l'utilisateur, mais aucun fichier de
    la skill ne lit d'argument (`grep` : ni `$ARGUMENTS` ni
    `component-path` hors de la l. 4).
  - `Bash` est accordé sans restriction pour lister une arborescence
    (point déjà relevé, `L1-permissions.md` l. 141-143).
  - `Glob` est absent par défaut sur Linux (`L2-claude-md.md` §9.2).
  - `Edit` manque (CL4).
- **Confiance** : haute sur l'argument ; moyenne sur les outils (effet du
  champ en mode auto non documenté).
- **Action** : réécrire : retirer `argument-hint`, ou lui donner un sens
  (générer le CLAUDE.md d'un seul composant) ; restreindre `Bash` aux
  commandes de listage ; ajouter `Edit` si CL4 (a).

### XL1 — Le corpus est prescrit sur un modèle qui ne lira plus la skill

- **Localisation** : `evals/claude-md-skill/README.md` l. 74-76,
  l. 102-113.
- **Texte** : « **Tier Sonnet** (`--model claude-sonnet-5`) […] Fable et
  Opus ne redeviennent pertinents que si le pin saute » ; « --judge-model
  sonnet ».
- **Pattern** : fait périmé par un verdict rendu.
- **Raison** : E7 fait sauter le pin. Le corpus n'a jamais tourné sur
  Opus 5.5 ni sur Fable 5.2. Le juge est désigné par un alias, dont le
  modèle change avec le temps : deux campagnes ne sont pas comparables si
  le juge a changé entre elles.
- **Confiance** : haute.
- **Action** : réécrire, comme X1 et X2 de `/prd` : modèle et effort en
  paramètres (E10), corpus prescrit sur les deux cibles, juge désigné par
  son identifiant.

### XL2 — Rien n'est contrôlé après le premier tour

- **Localisation** : `evals/claude-md-skill/` ; README l. 149-167.
- **Raison** :
  - 6 des 20 lignes des blocs `#### Test` ont un cas. Les 14 autres
    attendent un cas à plusieurs tours, que le README renvoie au pilote
    maison (ADR-0016).
  - **La porte d'écriture n'est pas testée** (« pas de fichier sans
    "oui" explicite »). C'est l'arrêt sur lequel le mode auto, retenu
    pour la phase 3 (M1), pèse le plus.
  - **Aucune eval ne lit le CLAUDE.md produit.** CL3, CL5 et CL6 portent
    sur la sortie : sans cas de sortie, ils tombent sous la règle par
    défaut de D3.
  - CL1 demande un cas à un tour que le README liste déjà (« PRD sans
    Cruft »), plus un cas « arborescence seule ».
- **Confiance** : haute sur l'état.
- **Action** : signaler. **À décider par Greg** : (a) deux cas à un tour
  sur le runner (PRD sans Cruft ; arborescence seule) ; (b) une interview
  scriptée jusqu'à l'écriture sur le pilote maison, qui contrôle la porte
  d'écriture et le fichier produit ; (c) les deux ; (d) aucun, sonde
  manuelle. Effectifs : principe des autres rapports, nombres en phase 2.

### TP1 — `claude/templates/` : un second chemin de bootstrap, antérieur à la skill et non entretenu

- **Localisation** : `claude/templates/` (4 fichiers) ; `claude/README.md`
  l. 20, 54, 158-170 ; `README.md` l. 20 et 122.
- **Texte** : `python-uv.md` l. 30 : « Commit messages inside the branch:
  no format enforced » ; `pro-banking.md` l. 1 et 5 : « `<important>` »,
  « Never force push, never rm -rf on project directories ».
- **Pattern** : contradiction entre fichiers d'instructions ; doublon ;
  spécificités volatiles.
- **Raison** :
  - Les starters datent du 2026-04-14 et du 04-18, avant le parcours
    « instance » de la skill (04-22) et avant le workflow Cruft → `/prd`
    → `/claude-md`. Ce sont deux chemins pour le même fichier. Un starter
    copié ouvre d'ailleurs la gate du Step 0.
  - **Usage** : sur les 9 CLAUDE.md de projet trouvés sous `~`
    (profondeur 3), aucun ne porte le titre « Code skeleton origin » ni
    « Banking Constraints ».
  - **Contenu en conflit ou en double** une fois copié : la l. 30 de
    `python-uv.md` contredit la règle globale « Conventional Commits » ;
    `dbt-uv.md` l. 24-26 et `terraform.md` l. 29 reprennent
    `claude/rules/` ; `pro-banking.md` l. 5 reprend deux hooks ; versions
    non datées (« Python 3.12+ »).
- **Confiance** : haute sur l'état ; l'absence d'usage vaut pour cette
  machine seulement.
- **Action** : signaler. **À décider par Greg** : (a) retirer le dossier
  et ses mentions dans les deux README (lot L7), la skill étant le chemin
  unique ; (b) le garder comme stock, hors audit ; (c) le garder et
  l'auditer. `pro-banking.md` peut se décider à part : c'est un bloc de
  contraintes, pas un squelette.

## 5. Examinés et conservés

- **Blocs `#### Test` (6 blocs, 20 lignes)** : lus par le modèle à chaque
  invocation, mais ils ne répètent pas seulement les règles. Plusieurs
  contrats n'existent que là (« abandonner → arrêt propre, fichier
  intact » ; « réponse claire → phase suivante sans reformulation »), et
  le corpus en dérive ses cas. La l. 13 dit ce qu'ils sont.
- **Lignes en gras des l. 21-25, 94 et 116** : nées de la campagne d'evals
  du 2026-04-27, chacune avec sa raison à côté ; celles des l. 21-25 et
  94 sont gardées par un cas du corpus, pas celle de la l. 116. Même
  verdict que G4 de `/grill` : pas
  d'A/B d'emphases tant que celui de `/planning` (PN5) n'a rien montré.
- **Bloc 2 reproduit mot pour mot** : script exact justifié (le `regex`
  du corpus s'y accroche, et la dérive observée en avril était la
  substitution de phases). Son contenu est en cause (CL1, CL2), pas le
  principe.
- **Gate Cruft + PRD et son message d'arrêt** : conforme à la matrice
  (ordre PRD → CLAUDE.md « imposé sur instance Cruft ») ; « figé » y
  reprend le mot de la matrice (« gel du PRD »).
- **Step 0, fichier vide traité comme présent** : la raison est écrite, le
  cas est testé.
- **Règle 3, « Valider avant de continuer »** : le titre promet plus que
  le corps (« reformuler uniquement sur les réponses ambiguës »), mais le
  bloc `#### Test` lève l'ambiguïté. Pas l'équivalent du P3 de `/prd` :
  aucune phase ne demande ici une reformulation sans condition.
- **Règle 7, `skip:` visible** : contrat observable, gradable par `regex`.
- **Phase 11 copiée dans la référence** (`instance-aware-flow.md`
  l. 70-103, identique à `SKILL.md` l. 250-282 à un titre près) : doublon
  de 33 lignes, sans contradiction aujourd'hui. À fondre si CL5 touche
  l'arbre, pas avant.
- **Mentions « ADR-0011 », « ADR-0013 » dans le texte de la skill** : même
  cas que P6 et G5, laissées en place. Seule celle qui tombe dans la
  sortie est un constat (CL3).
- **Porte de génération** (`validation-checklist.md` l. 86) : arrêt nommé
  et borné, sur lequel le prompt compte explicitement sous mode auto.
- **Signal `reasoning_extraction`** (`L0-lectures.md` §3.1) : absent des
  quatre fichiers.
- **Description de la skill** : courte, sans énumération de déclencheurs.
  Le `/init` intégré de Claude Code vise aussi la création d'un
  CLAUDE.md ; aucune collision de nom, rien à en conclure sans essai.

## 6. Départage (D3)

Aucun score composite.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| CL1 | Seuil d'instance et branches sans Cruft | 3 | 2 | 2 | relevé | cas à un tour neufs (XL2) |
| CL5 | Interview par dérogation ; `.claude/rules/` en Phase 11 | 3 | 3 | 2 | documenté (Memory) ; relevé | eval de sortie (XL2) |
| CL6 | Filtre à deux questions, gabarit allégé | 3 | 2 | 2 | documenté (Best practices, Memory) | eval de sortie (XL2) |
| CL3 | Section et ligne « track léger » | 2 | 1 | 1 | relevé (ADR-0011) | eval de sortie, ou sonde |
| CL4 | « Étendre » défini ou retiré | 2 | 1 | 1 | relevé | cas à deux tours, ou sonde |
| XL1 | Modèle, effort et juge en paramètres | 2 | 1 | 1 | relevé (E7, E10) | rejeu du corpus |
| XL2 | Cas neufs (un tour, sortie) | 3 | 3 | 1 | ADR-0016 | — |
| CL2 | Phase 9 dans le Bloc 2 | 1 | 1 | 1 | relevé | corpus existant |
| CL7 | Phase 8 accordée à CA1 | 1 | 1 | 1 | relevé (CA1) | relecture |
| CL8 | `argument-hint`, outils accordés | 1 | 1 | 2 | relevé | corpus existant |
| TP1 | Sort de `claude/templates/` | 2 | 1 | 1 | relevé | `grep` (L7) |
| C12 | Pas de déplacement de la ligne `.claudeignore` | 1 | 1 | 1 | relevé | — |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| CL1 | **issue (a) retenue** : l'instance, c'est `.cruft.json` ou `PRD.md`. L'arborescence seule mène à l'interview standard ; seule la Phase 11 reste diagnostiquée depuis l'arbre réel. Le seuil est écrit une seule fois (`SKILL.md` l. 43-45) et la référence s'y accorde (l. 11). Le Bloc 2 reste un texte unique. Avant d'appliquer : les cas à un tour qui le vérifient se décident en XL2. Application en phase 3 | 2026-12-22 |
| CL2 | **retenu, étendu** : le Bloc 2 reçoit une ligne « Phase 9 (Infrastructure) — si applicable » dans la liste des phases restantes ; la l. 100 est réécrite pour être vraie avec ou sans Cruft (Phase 1 confirmée depuis les artefacts détectés ; Phase 2 confirmée depuis Cruft s'il est présent, sinon posée en entier à la lumière des contraintes du PRD). Extension née du verdict CL1 : sous (a), le cas « PRD sans Cruft » affiche encore le bloc. Le texte reste unique ; les `regex` du corpus ne changent pas. Vérification : corpus existant, plus le cas « PRD sans Cruft » s'il est retenu en XL2. Application en phase 3 | 2026-12-22 |
| CL3 | **issue (a) retenue** : le gabarit de sortie reçoit une section de déclaration du track léger (critère en une phrase, chemin complet de l'ADR-0011) et la checklist une ligne ; la question du track léger est posée une fois, **avant la Phase 3** (emplacement déplacé par le verdict CL5 ; d'abord prévu en Phase 5), avec ou sans Cruft, sauf si la gate Cruft y a déjà répondu (précision de Claude, signalée à Greg : couvre aussi le cas Cruft avec PRD, où la gate ne pose pas la question). Vérification : eval de sortie si XL2 la retient, sinon sonde. Application en phase 3 | 2026-12-22 |
| CL4 | **issue (a) retenue** : « étendre » est défini au Step 0 : seules les sections absentes du fichier existant sont interrogées, le texte existant reste tel quel, l'ajout se fait par `Edit` ; `Edit` rejoint les outils accordés (l. 5). Une ligne de contrat s'ajoute au bloc `#### Test` du Step 0. Vérification : cas à deux tours ou sonde, à décider en XL2. Application en phase 3 | 2026-12-22 |
| CL5, interview | **issue (c) retenue** : la forme des Phases 3, 5 et 6 dépend du projet. Track léger : chaque phase s'ouvre sur le défaut global (CLAUDE.md global, `claude/rules/`) et ne demande que la dérogation ; le CLAUDE.md produit ne porte que les écarts. Hors track léger : interview entière, pour un fichier qui se suffit sans `~/.claude`. **Conséquence sur CL3** : la question du track léger passe avant la Phase 3 (et non en Phase 5), puisque sa réponse commande la suite. La l. 116 est réécrite en conséquence. Vérification : eval de sortie sur les deux formes, à décider en XL2. Application en phase 3 | 2026-12-22 |
| CL5, Phase 11 | **issue (a) retenue** : `.claude/rules/` à `paths:` remplace `.claude/reference/` dans l'arbre de la Phase 11. Les conventions propres à un langage ou à un dossier y vont ; le gabarit « Reference Documentation », la table de routage « When to Read » et les lignes correspondantes de la checklist et du récapitulatif partent. L'arbre n'est plus écrit qu'une fois : la copie de `instance-aware-flow.md` (l. 70-103) est remplacée par un renvoi à `SKILL.md` (doublon relevé en §5). Vérification : eval de sortie, à décider en XL2. Application en phase 3 | 2026-12-22 |
| CL6 | **retenu, les trois parties** : (1) « Structure du projet » et « Exemple » sortent du gabarit racine ; (2) la checklist reçoit le filtre à deux questions (le modèle le trouverait-il dans le code ? irait-il regarder ?), appliqué ligne par ligne avant le récapitulatif ; (3) sur instance Cruft, la stack s'écrit comme un renvoi à `.cruft.json`, plus les seuls ajouts confirmés en Phase 2 (matrice, règle 1). « Complet » part de la l. 11. Vérification : eval de sortie, à décider en XL2 ; sans elle, règle par défaut de D3. Application en phase 3 | 2026-12-22 |
| CL7 | **retenu** : la pré-proposition de la Phase 8 (`instance-aware-flow.md` l. 57-62) renvoie à `/catchup` et à `/progress` au lieu de lister des fichiers de contexte ; « intention figée » part ; la l. 101 de `SKILL.md` (Bloc 2) s'y accorde. **Ordre : après l'application de CA1** (`L3-progress-catchup.md` §7). Vérification : relecture. Application en phase 3 | 2026-12-22 |
| CL8 | **retenu, issue (a) sur les deux lignes** : `argument-hint` est retiré (l. 4) ; `allowed-tools` devient `Read, Write, Edit, Glob, Bash(ls:*), Bash(find:*)` (l. 5, `Edit` venant de CL4 ; `Glob` gardé, sans effet sur Linux). Vérification : **sonde manuelle** (un `/claude-md` en session réelle sur une instance Cruft, pré-flight sans demande d'autorisation). Le corpus ne peut pas le contrôler : ses cas accordent `Bash` entier (`allowed_tools` des `case.yaml`, `--allow-tools Bash` du README). Réserve notée : effet du champ en mode auto non documenté. Application en phase 3 | 2026-12-22 |
| C12 (emplacement) | **issue (a) retenue** : pas de déplacement ; la ligne corrigée par le verdict C12 de L2 reste dans le CLAUDE.md global. Dans la skill, une précision : la l. 213 de `SKILL.md` écrit « règles `Read` de `permissions.deny` » (`L2-claude-md.md` §9.2). Le renvoi de L2 est clos. Vérification : relecture. Application en phase 3 | 2026-12-22 |
| TP1, squelettes | **issue (a) retenue** : `python-uv.md`, `dbt-uv.md` et `terraform.md` sont retirés de `claude/templates/`, avec leurs mentions dans `README.md` (l. 20, 122) et `claude/README.md` (l. 20, 46, 54, 158-170). La skill `claude-md` devient le seul chemin de création d'un CLAUDE.md de projet. Vérification : `grep` sans résidu. **Application au lot L7** | 2026-12-22 |
| TP1, `pro-banking.md` | **issue (a) retenue** : retiré avec les squelettes. Fait donné par Greg : le fichier ne sert sur aucune autre machine (la recommandation initiale, le garder, reposait sur cet usage possible). Le dossier `claude/templates/` devient vide : il est retiré, ainsi que la l. 68 de `install.sh` (lien `~/.claude/templates`) et le lien lui-même sur cette machine. Les contraintes bancaires restent dans l'historique git ; la Phase 10 de la skill les recueillera le jour où un projet les demande. Vérification : `grep` sans résidu, lien absent. **Application au lot L7** | 2026-12-22 |
| XL1 | **retenu** : dans `evals/claude-md-skill/README.md`, les commandes de référence prennent le modèle et l'effort en paramètres (`--model <modèle> --effort <niveau>`, E10) ; la règle 3 (« Tier Sonnet ») est réécrite, le corpus étant prescrit sur Opus 5.5 et Fable 5.2 ; le juge est désigné par son identifiant complet, noté avec chaque campagne. **Avant tout rejeu.** À contrôler sur le run d'essai : l'effort réellement appliqué par `claude plugin eval` (reste ouvert de `progress.md`). Application en phase 3 | 2026-12-22 |
| XL2, cas | **issue (a) retenue, cinq cas neufs** : (1) un tour, runner officiel, PRD sans Cruft : Bloc 2 affiché, ligne des Phases 1 et 2 exacte (CL1, CL2) ; (2) un tour, runner officiel, arborescence seule : pas de Bloc 2, interview standard (CL1) ; (3) interview scriptée jusqu'à l'écriture, pilote maison, projet en track léger sans Cruft : question posée avant la Phase 3, Phases 3, 5 et 6 par dérogation, fichier produit avec la déclaration et sans « Structure du projet » ni « Exemple » (CL3, CL5, CL6) ; (4) interview scriptée jusqu'à l'écriture, pilote maison, instance Cruft avec PRD hors track léger : interview entière, stack en renvoi à `.cruft.json`, `.claude/rules/` à `paths:` et pas de `.claude/reference/` (CL5, CL6) ; (5) deux tours, pilote maison, « étendre » : seules les sections absentes sont demandées, texte existant intact (CL4). Les cas 3 et 4 contrôlent aussi la porte d'écriture (aucun fichier avant le « oui »). Chaque attente est d'abord inscrite comme ligne d'un bloc `#### Test` (règle 1 du README). Conforme à l'ADR-0016 | 2026-12-22 |
| XL2, effectifs | **principe retenu** : 30 runs par cas, par bras et par modèle pour les cinq cas neufs ; 10 pour les trois gardes existantes, montée à 30 au premier échec ; deux bras (avant, après), deux modèles (Opus 5.5, Fable 5.2). Ordre de grandeur : 720 runs, dont 240 d'interview scriptée au coût non mesuré. **Nombres définitifs fixés en phase 2**, après un run d'essai par type de cas (un tour, interview, deux tours). À examiner alors : un bras « avant » réduit pour les cas 3 à 5, dont plusieurs attentes échouent par construction | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `SKILL.md` l. 1-7 | `model: sonnet` retiré ; `argument-hint` retiré ; `allowed-tools: Read, Write, Edit, Glob, Bash(ls:*), Bash(find:*)` | E7 (rappel), CL4, CL8 |
| `SKILL.md` l. 11 | « complet » retiré | CL6 |
| `SKILL.md` l. 17-31 | « étendre » défini ; une ligne de contrat en plus | CL4 |
| `SKILL.md` l. 35-45 ; `instance-aware-flow.md` l. 11 | instance = `.cruft.json` ou `PRD.md` ; arborescence seule : interview standard | CL1 |
| `SKILL.md` l. 96-116 | Bloc 2 : ligne Phase 9, l. 100 vraie avec ou sans Cruft, l. 101 accordée à CL7 ; l. 116 réécrite | CL2, CL5, CL7 |
| `SKILL.md`, avant la Phase 3 | question du track léger, sauf réponse déjà donnée à la gate | CL3, CL5 |
| `SKILL.md` Phases 3, 5, 6 | deux formes : par dérogation (track léger), entière (sinon) | CL5 |
| `SKILL.md` l. 213 | « règles `Read` de `permissions.deny` » | C12 |
| `SKILL.md` l. 244-282 ; `instance-aware-flow.md` l. 66-103 | arbre de la Phase 11 : `.claude/rules/` à `paths:` à la place de `.claude/reference/` ; une seule copie, renvoi dans la référence | CL5 |
| `instance-aware-flow.md` l. 57-62 | pré-proposition de la Phase 8 : renvoi à `/catchup` et `/progress` ; « figée » retiré | CL7 |
| `output-format.md` | « Structure du projet », « Exemple », « Reference Documentation » et le gabarit de référence retirés ; section « track léger » ajoutée ; stack Cruft en renvoi ; gabarit de règle à `paths:` | CL3, CL5, CL6 |
| `validation-checklist.md` | ligne « track léger » ; filtre à deux questions ; lignes `.claude/reference/` remplacées | CL3, CL5, CL6 |
| `evals/claude-md-skill/README.md` | modèle et effort en paramètres ; corpus sur Opus 5.5 et Fable 5.2 ; juge par identifiant | XL1 |
| `evals/claude-md-skill/` | cinq cas neufs (deux au runner, trois au pilote maison) | XL2 |
| `claude/templates/`, `install.sh` l. 68, deux README, lien `~/.claude/templates` | retrait complet, **au lot L7** | TP1 |

Ordre :

1. README du corpus (XL1), puis les cinq cas neufs (XL2). La skill n'est
   pas encore touchée.
2. Bras « avant » : les huit cas sur les deux modèles.
3. Les changements de la skill, un à la fois, chacun avec ses lignes de
   contrat dans le bloc `#### Test` concerné. CL7 après l'application de
   CA1 (`L3-progress-catchup.md`).
4. Bras « après ».
5. Sonde manuelle pour CL8 (pré-flight sans demande d'autorisation).

Rien de ce dossier n'est versé au lot L6. Versé au lot L7 : TP1.

**Le dossier `skills/claude-md` est clos pour la phase 1 le 2026-12-22. Le
renvoi C12 de L2 est clos.**

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes des quatre fichiers de la skill, des quatre templates
  et du README du corpus ; 11 fichiers suivis dans le corpus ;
- historique de `SKILL.md` à travers ses renommages (`git log --follow`),
  `git blame` des l. 1-7, 21-25, 94, 116, 127-133, et des l. 27 et 58 de
  la référence ;
- absence de toute lecture d'argument dans la skill (`grep`) ;
- absence de toute mention de `claude/templates/` dans la skill, et les
  cinq mentions des deux README ;
- les 15 clés de `cookiecutter.json` du template local : les six champs
  lus par le pré-flight (l. 39) existent ; un script `post_gen_project.py`
  existe (l. 40) ;
- les trois fichiers de `claude/rules/`, les l. 15, 27, 56 et 59-75 de la
  matrice, l'ADR-0011 en entier ;
- l'identité des deux copies de l'arbre de la Phase 11 (`diff`) ;
- le décompte des lignes de contrat : 6 blocs, 20 lignes, dont 6
  couvertes par les trois cas ;
- les 9 CLAUDE.md de projet sous `~` à profondeur 3, hors `dotfiles` et
  `.claude` : comptés et mesurés, **contenu non lu** ; trois `grep` sur
  des titres (« Code skeleton origin », « Banking Constraints »,
  « .claude/reference »).

Non vérifié, et dit comme tel dans les constats :

- tout comportement de la skill sur Opus 5.5 ou Fable 5.2 (aucune sonde) ;
- le modèle et l'effort des runs du 2026-09-23 autrement que par le
  README (les JSON de résultats ne portent pas de clé `model`) ;
- l'effet du champ `allowed-tools` d'une skill en mode auto ;
- lesquels des CLAUDE.md de projet existants sortent de la skill ;
- ce que fait réellement `post_gen_project.py` (« supprime les dossiers
  non retenus », l. 40) ;
- la grille elle-même, lue par ses résumés du lot L0.

Relevé en passant, hors périmètre : les configurations de runs d'eval
d'octobre (`claude/evals/results/`, ignoré par git) contiennent une skill
synchronisée `conventions-interview`, ancêtre de celle-ci, qui cite
encore `.claudeignore`. `~/.claude/skills/synced` n'existe pas
aujourd'hui. À rapprocher du reste « isolation des runs » de
`progress.md` (point 12).
