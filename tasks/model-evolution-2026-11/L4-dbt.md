# Lot L4 — agent `dbt` et descriptions d'outils de `mcp/dbt-enveloppe`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2, grain D6). Un
> dossier : le prompt de l'agent et les descriptions des huit outils MCP,
> que cet agent est seul à lire. **Phase 1 : aucun fichier de `claude/`
> n'est modifié, aucun diff n'est proposé ici, aucun appel `dbt` ni
> délégation à l'agent n'a été fait.** Verdicts à rendre un par un (§7).
>
> Cible (D2) : **Opus 5.5 à `high`**, modèle épinglé (E8, inchangé).
> Grille : `shared/prompt-audit.md`, par ses résumés (`L0-lectures.md` §2
> et §3), groupe 3 compris (descriptions d'outils).
>
> Réserve de lecture : l'auditeur est Fable 5.2. Aucune sonde n'a été
> lancée. Les faits d'usage viennent du chantier d'octobre
> (`tasks/dbt-agent-2026-10/plan.md` §16 et `livrable.md`). Les faits de
> documentation ont été relevés le 2026-12-22 par un sous-agent sur
> `code.claude.com/docs` : ses citations passent par un outil de lecture
> de pages et n'ont pas été recollées mot pour mot à la source.

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`wc -l`, `git log`, lecture des fichiers).

| Fichier | Lignes | Dernière modification | Evals |
|---|---|---|---|
| `claude/agents/dbt.md` | 135 | 2026-10-04 (`98b483a`, cible `ro`) | aucune pour le prompt |
| `claude/mcp/dbt-enveloppe/src/dbt_enveloppe/server.py` | 141 | 2026-10-03 (`bd060fc`) | tests du serveur (233 annoncés au livrable, non relancés) |
| `tasks/dbt-agent-2026-10/spec.md` | 545 | 2026-10-02 (`6b96293`), un seul commit | — |

Lus aussi, pour confronter le texte au comportement : `session.py`,
`conditions.py`, `runner.py`, `tests/test_agent_sync.py`.

Ce que l'agent lit à chaque délégation (doc des sous-agents, relevée le
2026-12-22) : son prompt (les 135 lignes), le message de délégation, les
descriptions de ses outils, **toute la hiérarchie CLAUDE.md, dont le
CLAUDE.md global**, et un instantané git. Pas l'historique de la
conversation, pas la mémoire automatique. Les règles à `paths:`
(`claude/rules/dbt-sql.md`) se chargent quand il ouvre un fichier qui leur
correspond.

## 2. Points transversaux

### T1 — Modèle et effort

`model: opus`, `effort: high`. E8 les laisse tels quels. Le livrable
d'octobre (§5) reporte la révision de l'effort « à la première tâche sur
un vrai projet » ; rien de nouveau ici.

### T2 — Le corps est une copie de la spec, gardée par un test

`plan.md` du chantier, l. 178 : socle et sections « copiés tels quels ».
`tests/test_agent_sync.py` échoue au moindre écart entre `dbt.md` et huit
blocs de `spec.md`, son schéma et sa liste « jamais faire ». Relancé le
2026-12-22 : 11 tests verts. Conséquence pour tout verdict : **le corps
(l. 46-135) ne se modifie qu'en modifiant `spec.md`** ; seuls l'en-tête
(l. 1-44) et la table « règle → outil » sont propres à l'agent.

### T3 — Une trace d'usage existe, sur le modèle cible

| Fait (plan du chantier §16, 2026-10-04) | Valeur |
|---|---|
| Runs du sous-agent réel | 8 (A à H), 1,36 USD |
| Modèle et effort | `claude-opus-5-5`, `high` — la cible d'aujourd'hui |
| Refus non voulus de l'enveloppe, reprises forcées | 0 et 0 sur les runs D à H |
| Refus rendus par l'agent sans appel d'outil | 2 (run B), en citant « H7, point 5 de IV §4 » et « O2 » |
| Règles anticipées | 2 (H3, H5) |
| Rapport final | « complet mais long » (constat 5) |

Les règles du CLAUDE.md global écrites pour une session avec Greg étaient
déjà en place à cette date (`git log -S` : « ask before expanding »
2026-06-28, « Scope Discipline » 2026-07-26, « Graduated autonomy »
2026-07-28).

**Non connu** : l'usage depuis octobre. Aucun transcript n'a été lu.
Question à Greg : l'agent a-t-il servi sur un vrai projet dbt ? Un
comptage dans les transcripts est possible s'il l'autorise.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **signaler**. « — » = aucun constat.

### 3.1 `agents/dbt.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-12 | Frontmatter, description, serveur inline | garder | — (§5) ; un fait à revérifier (DX1) |
| 14-20 | Rôle, pas de Bash, « un refus est une règle » | garder | — (§5) |
| 22-33 | Table « règle → outil » | garder ; allégée si DB1 | DB1, DE1 |
| 35-40 | Préconditions, outils non exposés | garder ; compléter | DE1, DB2 |
| 42-44 | Ce qui reste à l'agent | réécrire | DB2 |
| 46-52 | Socle S1 à S5 (copie) | garder | DB3 |
| 54-106 | Sections D, P, L, K, H, O, G (copie) | garder ; trois règles périmées | DB1, DB3 |
| 108-125 | Schéma du workflow (copie) | garder | DB2 (nœud Z) |
| 127-135 | « Ce qu'il ne faut jamais faire » (copie) | garder | DB3 |

### 3.2 Descriptions d'outils (`server.py`)

| Lignes | Outil | Classe | Constat |
|---|---|---|---|
| 47-53 | `dbt_debug` | réécrire | DE1 (b, c) |
| 55-63 | `dbt_parse` | garder | — |
| 65-74 | `dbt_ls` | réécrire | DE1 (a) |
| 76-91 | `dbt_compile`, `dbt_show` | garder | DE1 (mention) |
| 93-101 | `dbt_build` | garder | DE1 (mention) |
| 103-113 | `dbt_codegen` | réécrire | DE1 (d) |
| 115-123 | `dbt_show_inline` | garder | — |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### DB1 — Trois règles du corps sont démenties par le livrable, et corrigées seulement dans la table

- **Localisation** : `dbt.md` l. 78 (K3), l. 82 (titre de `show`), l. 90
  (H7) ; correctifs en l. 29 et 31 ; `livrable.md` l. 31 et §3, points 1
  à 3.
- **Texte** : « [K3] […] **n'enlève pas** `--no-introspect` sans accord
  (risque d'effet de bord). » ; « `dbt show` (inspecter un résultat,
  schéma de dev) » ; « [H7] `--inline` : `SELECT` uniquement, avec
  `--profile <profil_lecture_seule>`. » En table : « un `run_query` à
  effet de bord est refusé par le rôle, pas par le drapeau » ; « c'est le
  “profil lecture seule” de H7 ».
- **Pattern** : faits périmés ; contradiction dans un même fichier,
  rattrapée par un patch.
- **Raison** : le chantier a observé que `--no-introspect` n'empêche
  aucune requête (run E, T17) et a déplacé la garde sur la cible `ro`.
  Le livrable liste neuf « écarts à reporter dans la spec ». **Aucun
  n'a été reporté** : `spec.md` n'a qu'un commit, antérieur. Le corps
  copié dit donc encore l'ancienne règle, et la table dit la nouvelle
  deux lignes plus haut. L'agent ne peut pas retirer le drapeau (aucun
  paramètre) : l'effet attendu est faible, et le run F s'est bien passé.
- **Confiance** : haute sur l'écart (contredit par le repo) ; basse sur
  un tort.
- **Action** : réécrire. Reporter dans les blocs de `spec.md` les écarts
  qui touchent le texte copié (points 1 à 3 du livrable §3 : K3, H1 et
  G1, H7), recopier dans `dbt.md`, retirer de la table les deux
  incises devenues inutiles. Le test de synchronisation tient lieu de
  contrôle. **À décider par Greg** : ces trois écarts seuls, ou les neuf
  (les six autres touchent l'annexe de la spec, pas l'agent).

### DB2 — Le prompt renvoie à « l'humain » ; l'agent ne parle qu'à la conversation principale, et rien ne dit ce que son rapport doit porter

- **Localisation** : `dbt.md` l. 38-40, 42-44, 96 (O2), 113 (nœud Z).
- **Texte** : « Non exposés, à demander à l'humain » ; « rapporter à
  l'humain » ; « Si un besoin l'exige, demande à l'humain » ; « Arrêt :
  rapporter à l'humain ».
- **Pattern** : contexte manquant (audience).
- **Raison** : un sous-agent ne peut pas poser de question en cours de
  route (la doc retire `AskUserQuestion` de ses outils). Il ne peut que
  terminer, et la conversation principale ne reçoit que son dernier
  message. Le prompt ne le dit pas, et ne dit pas ce que ce message doit
  contenir. Observé en octobre : rapport « complet mais long (tableau
  d'aperçu, “reste à faire” avec rappel des conventions) » ; au run H,
  l'agent a terminé sur une demande d'arbitrage, ce qui a fonctionné. Le
  cadre visé par Greg (un agent principal qui orchestre, consulté sur le
  stratégique seulement) fait de ce message la seule interface.
- **Confiance** : moyenne. Aucun rapport fautif n'est consigné.
- **Action** : réécrire les l. 42-44, hors des blocs copiés. Deux ou
  trois phrases : le lecteur est la conversation principale, qui relaie ;
  « demander à l'humain » veut dire terminer et l'écrire ; le message
  porte les fichiers écrits, le dernier résultat de `dbt_build` ou la
  raison de son absence, ce qui n'est ni construit ni vérifié, et tout
  refus resté sans issue avec la commande que l'humain lancerait par
  `!`. Pas de plafond de longueur. Texte à arrêter en phase 3.

### DB3 — Le corps énonce comme devoirs de l'agent ce que le serveur fait à sa place

- **Localisation** : `dbt.md` l. 46-106 et 127-135.
- **Texte** : par exemple « [P1] `dbt --quiet parse --no-partial-parse
  --warn-error` » ; « [G2] `dbt --quiet run-operation <macro> --args
  '{...}' > <chemin_nouveau>` » ; « 3. Utiliser `--quiet` avec `debug`. »
- **Pattern** : règle que le code applique déjà, redite en prose ;
  prohibitions contre des fautes impossibles ; commandes exactes données
  à un agent sans shell.
- **Raison** : sur les 38 règles étiquetées, environ 25 sont tenues par
  le serveur (appel canonique, préconditions, conditions de succès,
  cibles). Une douzaine restent à l'agent : S5, P3, L3, L5, K4, H5, H6,
  H8, G4, G6, et pour partie S4 et H2. Deux sont sans objet (K3, O3).
  Dans la liste finale, cinq interdits sur sept ne peuvent pas être
  commis par cet agent. L'introduction le dit (« les commandes citées
  sont celles que l'enveloppe lance pour toi »). **Le fait d'usage va
  contre un retrait** : au run B, l'agent a refusé deux demandes sans
  appeler d'outil, en citant ces règles ; huit runs sans refus non voulu,
  sur le modèle cible. La grille range ce cas dans « la redondance qui
  fonctionne ».
- **Confiance** : haute sur l'état ; basse sur un tort.
- **Action** : signaler. Deux issues : (a) garder la copie, gardée par
  son test ; (b) réduire le corps aux règles qui restent à l'agent, ce
  qui remplace le test de synchronisation et n'a pour preuve qu'une
  heuristique. Recommandation : (a).

### DB4 — L'agent charge le CLAUDE.md global, écrit pour une session avec Greg

- **Localisation** : `claude/CLAUDE.md`, sections Response Style et
  Scope Discipline ; `L0-lectures.md` §10 (renvoi à L4).
- **Texte** : « advance one logical step per turn and validate before
  continuing » ; « state a one-line plan […] and wait for the go-ahead
  before the first tool call » ; « ask before expanding ».
- **Pattern** : contradiction possible entre fichiers d'instructions.
- **Raison** : lues à la lettre par un agent sans humain, ces règles
  appellent un arrêt avant le premier outil. Elles étaient chargées lors
  des huit runs d'octobre (T3) et aucun arrêt de ce type n'y est relevé.
  `omitClaudeMd: true` existe, mais retirerait aussi « code en anglais »
  et le CLAUDE.md du projet dbt, où vivent ses conventions de nommage.
- **Confiance** : basse. Risque non observé.
- **Action** : signaler, sans changement. À inscrire au run de contrôle
  (DX1) : l'agent démarre sans demander de feu vert. Une phrase de
  dérogation dans le prompt ne s'ajouterait que si l'arrêt est observé
  (`plan.md` §4).

### DE1 — Descriptions d'outils : quatre omissions, dont une que rien ne révèle

- **Localisation** : `server.py` l. 48-52, 67-73, 107-112 ; `dbt.md`
  l. 35-38 ; `session.py` l. 200, 295-296, 335, 393 ; `conditions.py`
  l. 486-491.
- **Texte** : « Required once per session before compile, show, build,
  codegen (D3). » ; `dbt.md` : « `dbt_compile`, `dbt_show`, `dbt_build`,
  `dbt_codegen` et `dbt_show_inline` exigent un `dbt_debug` réussi et un
  `dbt_parse` réussi ».
- **Pattern** : groupe 3, sous-description.
- **Raison** : le contrat de chaque outil est réparti entre un docstring
  court, en anglais, et la table du prompt. Écarts avec le code :
  - **(a)** `dbt_ls` exige un parse sur l'état courant ; ni son
    docstring ni le prompt ne le disent ;
  - **(b)** le docstring de `dbt_debug` oublie `dbt_show_inline` parmi
    les outils qui l'exigent ;
  - **(c)** tous les outils après `debug` refusent un dbt-core hors
    1.12.x ; ce n'est écrit nulle part pour l'agent, qui le découvre
    après un `debug` réussi ;
  - **(d)** `dbt_codegen` force `generate_columns` pour
    `generate_source`, sans le dire ; la forme de `args` et les cinq
    noms de macros ne sont pas au docstring.
  Les refus de l'enveloppe nomment (a), (b) et (c) et disent quoi faire ;
  (d) est la seule omission silencieuse. Mentions sans action : la cible
  `ro` de `compile` et `show`, le sens de `limit=-1` et les préconditions
  de `build` sont dans la table du prompt, pas dans les docstrings.
  Aucun docstring n'a de section d'arguments.
- **Confiance** : haute sur les quatre écarts (lus dans le code) ; basse
  sur un tort (huit runs sans refus non voulu, `args` bien remplis au
  run G).
- **Action** : réécrire, à la marge : compléter les docstrings de
  `dbt_ls`, `dbt_debug` et `dbt_codegen` sur (a) à (d), et ajouter
  `dbt_ls` à la phrase des préconditions du prompt. **À décider par
  Greg** : ces quatre points, ou rien (les refus suffisent). Les
  mentions restent en l'état : la table les porte.

### DX1 — Aucune eval pour le prompt ; le banc d'octobre existe encore

- **Localisation** : `plan.md` §3.7 et §5.2 ;
  `~/dbt-agent-testbed-results/step6/` (présent : `run_subagent.sh`,
  `read_subagent.sh`, huit transcripts).
- **Raison** : la vérification de phase 3 est « un run réel de contrôle »
  sur un compte Snowflake d'essai neuf. Rien ne dit quelles demandes il
  rejoue ni ce qu'on y regarde. Les huit demandes d'octobre sont
  scriptées et couvrent ce que DB1, DB2 et DE1 changent : boucle de
  modélisation (D), refus sans outil (B, à séquencer), consigne « ne
  construis rien » et arbitrage (H). Deux faits volatils sont à
  revérifier au même moment : la phrase « serveur MCP partagé par nom »
  de la description (observée sur Claude Code 2.1.289 ; la doc dit
  aujourd'hui que le serveur inline est déconnecté « quand le dernier
  agent qui l'utilise termine ») ; le sort des six outils hors
  `permissions.allow` sous le mode auto (M1).
- **Confiance** : haute sur l'état.
- **Action** : signaler. À décider par Greg : fixer dès maintenant la
  liste du run de contrôle (D, B séquencé, H, avec un bras « avant »),
  ou la laisser à la phase 3. Ordre de grandeur selon le principe des
  autres rapports (30 runs par bras pour le cas qui juge DB2, 10 pour
  les deux gardes) : une centaine de runs, 15 à 25 USD hors crédits
  Snowflake ; **nombre définitif en phase 2**.

## 5. Examinés et conservés

- **Description (l. 3)** : texte de routage, urgence calibrée, chaque
  interdit avec sa raison. La phrase « un seul subagent à la fois » a une
  provenance (`c7d8adb`, constat 1 : état de session perdu). « Toute
  tâche dbt » pousse à déléguer ; aucune délégation abusive n'est
  consignée, et la conversation principale ne peut de toute façon pas
  lancer dbt (hook et règle `deny`).
- **« Un refus de l'enveloppe est une règle qui s'applique : lis le
  motif, corrige, ne contourne pas » (l. 19-20)** : observé tenu (runs B
  et F).
- **Table « règle → outil » (l. 22-33)** : c'est le contrat précis que
  les docstrings n'ont pas. Longue, mais contexte introuvable ailleurs.
- **Schéma Mermaid (l. 108-125)** : étapes ordonnées sur une opération
  où l'ordre compte, et que le serveur impose de toute façon.
- **Identifiants de règles dans les refus (`D3`, `L2`, `H7`)** : ils
  relient le message d'erreur à la règle du prompt ; l'agent les cite.
- **Prompt en français, docstrings et refus en anglais** : aucun effet
  relevé.
- **Aucun signal `reasoning_extraction`** : le prompt ne demande nulle
  part d'écrire un raisonnement.
- **`tools` avec `mcp__dbt-enveloppe__*`** : syntaxe documentée.
- **Hooks des réglages** : ils valent aussi dans le sous-agent (doc).

Relevés hors grille, sans verdict : l'agent ne sait pas si un modèle est
construit (constat 8 d'octobre, candidat déjà consigné) ;
`~/.dbt/profiles.yml` est hors de l'empreinte du serveur, « jamais de
production » (S3) repose donc sur le contenu du profil ; `claude/README.md`
l. 133 et 137 décrit la copie de la spec, à tenir à jour au lot L7 si DB1
ou DB3 change quelque chose.

## 6. Départage (D3)

Aucun score composite.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| DB2 | Lecteur et contenu du rapport final | 2 | 1 | 1 | observé (constat 5) ; doc | run de contrôle |
| DB1 | Écarts 1 à 3 reportés dans la spec, recopiés | 1 | 1 | 1 | relevé (livrable §3) | test de synchronisation ; run de contrôle |
| DE1 | Docstrings complétés sur (a) à (d) | 1 | 1 | 1 | relevé (code) | tests du serveur |
| DX1 | Liste du run de contrôle fixée | 2 | 2 | 1 | `plan.md` §5.2 | — |
| DB3 | Corps réduit aux règles de l'agent | 1 | 3 | 2 | heuristique, contredite par l'usage | run de contrôle |
| DB4 | Dérogation au CLAUDE.md global | 1 | 1 | 1 | heuristique | run de contrôle |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| DB1 | **issue (a) retenue** : les écarts 1 à 3 du livrable §3 (K3, H1 et G1, H7) sont reportés dans les blocs de `spec.md`, puis recopiés dans `dbt.md` ; les deux incises de la table (l. 29 et 31) sont retirées. Les six autres écarts restent au livrable. Vérification : test de synchronisation vert, puis run de contrôle. Application en phase 3 | 2026-12-22 |
| DB2 | **issue (a) retenue** : les l. 42-44 de `dbt.md` sont réécrites, hors des blocs copiés. Elles disent que le lecteur est la conversation principale, qui relaie ; que « demander à l'humain » veut dire terminer et l'écrire ; et ce que le dernier message porte (fichiers écrits, dernier résultat de `dbt_build` ou raison de son absence, ce qui n'est ni construit ni vérifié, tout refus resté sans issue avec la commande à lancer par `!`). Pas de plafond de longueur. Les mots « l'humain » des blocs copiés (O2, nœud Z) ne changent pas. Texte arrêté en phase 3 ; vérification au run de contrôle | 2026-12-22 |
| DB3 | **issue (a) retenue** : le corps reste la copie de la spec, gardée par `tests/test_agent_sync.py`. Aucun changement. Motif : la redondance fonctionne (run B, runs D à H d'octobre, sur le modèle cible) ; la réduction n'a pour preuve qu'une heuristique | 2026-12-22 |
| DB4 | **issue (a) retenue** : aucun changement au prompt ni au frontmatter (`omitClaudeMd` écarté : il retirerait les conventions du projet dbt). Un point s'ajoute au run de contrôle : l'agent démarre sans demander de feu vert, avec Opus 5.5 en orchestrateur et sous le mode auto. Une phrase de dérogation dans l'en-tête ne s'ajoute que si l'arrêt est observé (`plan.md` §4). Motifs : risque non observé sur les 8 runs d'octobre ; la réécriture de DB2 dit déjà à l'agent qu'il ne peut pas poser de question | 2026-12-22 |
| DE1 | **issue (a) retenue** : les quatre points sont complétés. Docstring de `dbt_ls` : parse exigé sur l'état courant (a) ; docstring de `dbt_debug` : `dbt_show_inline` ajouté, et refus hors dbt-core 1.12.x (b, c) ; docstring de `dbt_codegen` : `generate_columns` forcé pour `generate_source`, forme de `args`, cinq noms de macros (d) ; `dbt_ls` ajouté à la phrase des préconditions de `dbt.md` (l. 35-38, hors blocs copiés). Les mentions déjà portées par la table du prompt (cible `ro`, `limit=-1`, préconditions de `build`) restent en l'état. Vérification : tests du serveur verts. Application en phase 3 | 2026-12-22 |
| DX1 | **issue (a) retenue** : la liste du run de contrôle est fixée. Trois demandes du banc d'octobre, avec un bras « avant » : **D** (boucle de modélisation, juge le rapport final de DB2), **B séquencé** (refus sans appel d'outil, garde), **H** (« ne construis rien », arbitrage, garde). Trois points d'observation : démarrage sans demande de feu vert (DB4) ; partage du serveur inline entre sous-agents sur la version courante de Claude Code ; sort des six outils hors `permissions.allow` sous le mode auto (M1). Effectif visé : 30 runs par bras pour D, 10 par bras pour chaque garde, montée à 30 au premier échec, soit une centaine de runs (15 à 25 USD hors crédits Snowflake) ; **nombre définitif en phase 2**. Contrainte : le bras « avant » tourne avant tout changement de `dbt.md`, donc le compte Snowflake d'essai neuf se crée au début de la phase 3 | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `tasks/dbt-agent-2026-10/spec.md`, blocs `compile`, `show`, `codegen` | écarts 1 à 3 du livrable §3 reportés (K3, H1 et G1, H7) | DB1 |
| `agents/dbt.md` l. 54-106 | blocs recopiés depuis la spec | DB1 |
| `agents/dbt.md` l. 29 et 31 | deux incises de la table retirées | DB1 |
| `agents/dbt.md` l. 35-38 | `dbt_ls` ajouté à la phrase des préconditions | DE1 |
| `agents/dbt.md` l. 42-44 | lecteur et contenu du rapport final | DB2 |
| `mcp/dbt-enveloppe/src/dbt_enveloppe/server.py` | docstrings de `dbt_ls`, `dbt_debug`, `dbt_codegen` complétés | DE1 |
| `agents/dbt.md` l. 1-12 et 46-135 (hors DB1) | rien : frontmatter, corps copié, pas d'`omitClaudeMd` | E8 (rappel), DB3, DB4 |
| Banc `~/dbt-agent-testbed-results/step6/` | demandes D, B séquencé et H rejouées en deux bras | DX1 |

Ordre : compte Snowflake d'essai neuf et bras « avant » d'abord ; puis
DB1 (spec, recopie, test de synchronisation), DE1 (tests du serveur),
DB2 ; puis le bras « après ». La phrase de dérogation de DB4 ne s'écrit
que si l'arrêt est observé. `claude/README.md` l. 133 et 137 : à
resynchroniser au lot L7 si le texte décrit a changé.

**Le dossier de l'agent `dbt` est clos pour la phase 1 le 2026-12-22.**
Reste dans L4 : l'agent `tech-watch`.

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes de `dbt.md`, `server.py`, `spec.md` ; commits de
  `dbt.md`, de `server.py` et de `spec.md` ;
- textes cités de `dbt.md` aux lignes annoncées ; lignes de `session.py`
  et de `conditions.py` citées en DE1 ;
- `tests/test_agent_sync.py` : 11 tests verts ;
- décompte des 38 règles étiquetées (5, 3, 3, 5, 5, 8, 3, 6) ;
- dates d'entrée des trois règles du CLAUDE.md global (`git log -S`) ;
- présence de `~/dbt-agent-testbed` et du dossier `step6` (noms de
  fichiers seulement, contenus non lus) ;
- `permissions.allow` : `dbt_parse` et `dbt_ls` seuls
  (`claude/settings.json` l. 10-11).

Non vérifié, et dit comme tel dans les constats :

- les 233 tests du serveur (non relancés) ;
- tout comportement de l'agent depuis le 2026-10-04 (aucune sonde, aucun
  transcript lu) ;
- les citations de la doc, relevées par un sous-agent ; la table des
  champs du frontmatter n'a pas pu être lue en entier ;
- le partage du serveur inline entre sous-agents sur la version actuelle
  de Claude Code ;
- le classement « tenue par le serveur » règle par règle : fait à la
  lecture du code, sans test ;
- la grille elle-même, lue par ses résumés du lot L0.
