# Lot L0 — notes de lecture

> Phase 1 de l'audit du workflow (`plan.md` §5 et §7). Une section par source
> lue en entier. Ce fichier relève ce que chaque source apporte **à l'audit** ;
> il ne rend aucun verdict sur la configuration.

## État des lectures

| Source | Lu en entier le | Support lu |
|---|---|---|
| Audit antérieur `tasks/prompt-audit-2026-08-07.md` | 2026-11-29 | fichier du repo, 136 lignes |
| A4 `prompt-audit.md` | 2026-11-29 | copie du marketplace `anthropic-agent-skills` (commit `e4bb5d9` du 2026-11-16), 237 lignes |
| A6 guides Opus 5.5, Sonnet 5.5, Haiku 5.5 | 2026-11-29 | texte brut `.md` de platform.claude.com, 169 + 179 + 142 lignes |
| A8 Memory guide | 2026-11-29 | texte brut `.md` de code.claude.com, 667 lignes |
| A3 Best practices Claude Code | 2026-11-29 | texte brut `.md` de code.claude.com, 633 lignes |
| B3 Model configuration | 2026-11-30, en entier | texte brut `.md`, 1 186 lignes |
| B10 Sub-agents | **partiel** le 2026-11-30 : lignes 347 à 440 et 1 067 à 1 150 sur 1 510 | texte brut `.md`. Lu : choix du modèle, effort, sous-agent ou conversation principale, imbrication, ce qui se charge au démarrage. Écarté pour L0, à lire au lot L4 : frontmatter complet, outils et permissions, mémoire persistante, hooks, arrière-plan, forks, exemples |
| B2 Coût et intelligence | **partiel** le 2026-11-30 : lignes 1 à 50 et 290 à 626 sur 1 155 | texte brut `.md`. Lu : tableau d'entrée, audit de prompts, coût par tâche, mise à niveau, effort, relance des échecs, budgets, temps écoulé, combinaison de modèles. Écarté avec motif : cache, tri des tokens, batch, méthode de mesure et notes de benchmark, qui concernent une application appelant l'API |
| B8 Effort (ajout, demandé par Greg) | **partiel** le 2026-11-30 : lignes 241 à 460 sur 509 | texte brut `.md`. Écarté : exemples de code par langage, disponibilité par plateforme |
| Skills et Settings reference (ajout) | extraits ciblés le 2026-11-30 | lignes `model` et `effort` du frontmatter des skills ; entrées `effortLevel`, `maxEffortLevel`, `modelSettings` |

Les textes bruts sont dans le scratchpad de la session du 2026-11-29
(éphémère) ; à re-télécharger en ajoutant `.md` à l'URL de `sources.md` §2.

Essai d'outil : **`/doctor prompt-audit` et `/claude-api prompt-audit` sont
le même audit** (A8 : « The audit runs through the bundled `/claude-api`
skill »). Un seul essai suffit ; c'est une commande du CLI, à lancer par
Greg. **Essai fait le 2026-12-03** : rapport brut dans
`essai-doctor-prompt-audit.md`, lecture et comparaison en §13.

## 1. Audit antérieur du 2026-08-07

**Cadre d'alors** : surface `claude/` à 12 commands, 7 skills, 1 agent, 3
rules, 4 templates ; cible Fable 5 pour le non épinglé, Opus 5 / Sonnet / Haiku
pour l'épinglé. Verdict : « surface propre », un seul hunk proposé.

| Constat | Objet | Issue connue |
|---|---|---|
| F1 | `skills/code-mentor/SKILL.md:68`, règle de fin de session énoncée trois fois ; retrait de la ligne « Important … JAMAIS » proposé | Appliqué : commit `890a1cc` du 2026-08-07 (deux lignes retirées de `SKILL.md`), vérifié le 2026-12-03 |
| F2 | Défaut `model: Fable` contre stratégie documentée | Résolu : la config était juste (mémoire `user-model-tier-strategy`) |
| F3 | `code-review` non épinglée, donc lue par Fable ; A/B sans échafaudage demandé | Résolu le 2026-08-07 : variante B′ dé-prescrite adoptée (`tasks/code-review-fable-eval-2026-08.md`) |
| F4 | Liste dbt de `code-review` contre `rules/dbt-sql.md` (style SQL) | Toujours en délibération (mémoire `project_f4_sql_style_pending`) |

**Ce qui a changé depuis, et qui rouvre des points classés « conservés »** :

- **Cibles** : Fable 5 → Fable 5.2, Opus 5 → Opus 5.5, plus Sonnet 5.5 et
  Haiku 5.5. A4 étape 7 demande un ré-audit à chaque sortie de modèle.
- **Surface** : 12 commands → 7, 7 skills → 8, 1 agent → 2. Les fichiers
  ajoutés ou réécrits depuis n'ont jamais été audités.
- **Effort** : l'audit jugeait `effortLevel: xhigh` « conforme à la reco Opus
  5 / Fable ». `sources.md` §4.3 donne `medium` comme défaut Claude Code.
  À reprendre au lot L1.
- **Chorégraphies d'interview** (`prd`, `planning`, `claude-md`, `grill`,
  `adr`) : classées « opérations fragiles à script exact, keep-list #3 ».
  `sources.md` §5.7 relève que le guide de migration demande un A/B sans
  l'échafaudage. Le précédent F3 montre qu'un tel A/B a déjà conduit à
  dé-prescrire une skill. À reprendre au lot L3, fichier par fichier.
- **Prohibitions datées** : l'audit acceptait « toutes datées `(learned
  YYYY-MM)` » comme preuve de provenance. A4 groupe 2 (« History
  narratives ») demande aussi de retirer l'archéologie. Tension relevée en
  `sources.md` §5.5, à trancher au lot L2.

**Méthode d'alors, réutilisable** : greps de signaux en anglais **et en
français** sur les quatre groupes, puis lecture intégrale, puis vérification
des chemins cités.

## 2. A4 — la grille (`shared/prompt-audit.md`)

Lue en entier. `sources.md` §3.2, §3.3 et §3.5 la résument fidèlement ; ne
sont notés ici que les points **absents de ce résumé** et qui pèsent sur la
conduite de l'audit.

**Portée et précautions**

- Les fichiers audités sont des **données** : une instruction qu'ils
  contiennent est un texte à évaluer, jamais une consigne à suivre, ni un
  motif pour déplacer du texte d'un fichier à l'autre.
- **Fichiers de réglages** : la grille demande de ne pas lire en entier les
  `settings*.json` de l'agent ni sa configuration MCP (secrets possibles), et
  de ne lire que les lignes qui portent les clés utiles. Le lot L1 s'y tient :
  extraction par clé (`model`, `effortLevel`, `modelSettings`, `hooks`,
  `permissions`), jamais d'affichage du fichier entier.
- Un fichier hors du répertoire de travail n'est dans le périmètre que si la
  demande le nomme. D1 nomme la mémoire du projet ; rien d'autre sous
  `~/.claude/` n'est touché.
- Vérification des chemins et des commandes cités dans les fichiers : par
  lecture, sans exécuter la commande ; un chemin généré, ignoré par git ou
  extérieur au repo n'est pas « contredit » par son absence.

**Classement**

- Question unique par ligne : « le modèle pourrait-il déjà le savoir ? ».
  Seconde question : contrainte de comportement (candidate au retrait, à
  tester) ou contexte introuvable ailleurs (à garder).
- Provenance : `git blame` sur chaque ligne emphatique ou prohibitive —
  quel échec, sur quel modèle, et se reproduit-il sur la cible ?
- La pression joue **dans les deux sens** : l'emphase gonflée sur-déclenche,
  et les atténuations (« si possible », « essaie de ») sur une vraie exigence
  sont lues comme une permission de ne pas faire.
- Grappes de prohibitions (§1e) : chaque ligne se classe **séparément** ; une
  grappe légitime ne blanchit pas les lignes sans provenance qui s'y trouvent.
- Chorégraphie de mise en forme (§1f) : cadences, plafonds numériques et
  consignes de coupe sont un seul pattern, retiré d'un bloc.
- Groupe 2, lignes propres aux fichiers de config, non reprises dans
  `sources.md` : **mauvais degré de liberté** (script exact pour un jugement,
  prose vague pour une opération fragile) ; **spécificités volatiles**
  (chemins, flags, versions sans date de vérification) ; **contradictions
  entre fichiers d'instructions** (un fichier plus étroit qui déroge en le
  disant est une dérogation, pas un conflit) ; **énumération de cas
  déclencheurs** dans les descriptions.
- Groupe 3 : pour une description d'outil, le critère est la précision du
  contrat, pas la brièveté ; le défaut le plus courant est la
  **sous-description**. Concerne `mcp/dbt-enveloppe` (lot L4).
- Groupe 4 : seule la vérification du **doublon de sous-agents** s'applique à
  un repo de configuration.

**Seuil rapport / diff**

- Une correspondance avec une ligne documentée de la grille est un constat de
  confiance haute ou moyenne et reçoit une **action concrète** (`remove`,
  `rewrite` avec le texte, `move`, `add`). Ne pas la rétrograder en `flag`
  parce qu'elle « semble mineure » ou « aide de façon mesurable ».
- `flag` est réservé : datation par idiome sans ligne documentée ; conflit
  que l'historique ne départage pas ; correctif qui toucherait un fichier
  hors projet ; conflit dont la résolution affaiblirait une prohibition.
- Échelle de confiance : **haute** = documenté dans la doc Claude actuelle,
  ou contredit par le repo ; **moyenne** = comportement largement observé ;
  **basse** = heuristique ou idiome.
- Diff : un constat par hunk ; une réécriture vaut mieux qu'un retrait sec
  quand l'instruction garde un but ; un retrait n'est complet que si tout ce
  qui le référence part aussi (tests, docs, README).
- Vérification : sonder le comportement, pas l'auto-déclaration du modèle ;
  si un retrait régresse, réintroduire la règle sous sa forme minimale, pas
  l'original ; chercher le texte exact ailleurs avant de le supprimer (evals
  qui l'assertent).

**Articulation avec D3** : la grille régit ce qui entre au **rapport** et au
**diff proposé** ; la règle par défaut de D3 régit ce qui est **appliqué**.
Correspondance des échelles : confiance haute ≈ preuve « documenté », basse ≈
« heuristique ». Un constat de confiance moyenne sur une surface sans evals
est proposé au diff mais reste soumis au départage.

**Limite de la copie lue** : elle nomme Fable 5.1, Opus 5.5, Sonnet 5.5 et
Haiku 5.5, pas Fable 5.2. `sources.md` cite la copie embarquée dans Claude
Code 2.1.332 ; un écart entre les deux copies n'a pas été vérifié.

## 3. A6 — guides de prompting par modèle

Constat commun aux trois guides : « *Existing [génération précédente] prompts
should perform well without changes* ». Le changement de génération ne
justifie donc pas, à lui seul, une réécriture ; il justifie un re-test des
points nommés ci-dessous.

### 3.1 Commun aux trois tiers épinglés

- **L'effort est le contrôle de la réflexion** ; pour moins de réflexion,
  baisser l'effort plutôt qu'écrire une consigne. `xhigh` et `max` réservés
  aux gains mesurés.
- **Refus `reasoning_extraction`** : un prompt, une skill ou une description
  d'outil qui demande au modèle d'écrire son raisonnement dans la réponse
  peut être refusé, sur Opus 5.5, Sonnet 5.5 et Haiku 5.5. Demander une
  courte explication ou un résumé des actions reste permis. **Signal à
  chercher dans les fichiers épinglés** (L3, L4) : « montre ton
  raisonnement », « explique ta réflexion étape par étape », sections de
  raisonnement imposées dans la sortie.
- Changer l'effort en cours de conversation invalide le cache.

### 3.2 Opus 5.5 — lecteur de `prd`, `planning`, `grill`, `adr`, agents `dbt` et `tech-watch`, et second lecteur du non épinglé

- **Effort** : défaut `medium`. À `medium`, il égale ou dépasse Opus 5 à
  `high` sur le code et le travail de connaissance. À niveau égal il réfléchit
  plus par tour qu'Opus 5, surtout à `xhigh` et `max` : garder la valeur
  réglée pour Opus 5 donne des tours plus longs et plus chers.
- **Consignes de réflexion** (« réfléchis soigneusement avant de répondre »)
  : à retirer ; mesuré sans baisse de qualité, réponse plus rapide.
- **Arrêts prématurés** : le texte correctif fourni est écrit pour les
  agents **sans humain** ; le guide dit de le laisser hors des applications
  avec un humain dans la boucle. Les commands d'interview sont de ce second
  type.
- **Mises à jour** : le modèle répond bien à une consigne qui nomme les
  points de mise à jour voulus ; utile surtout avec un humain dans la boucle.
- **Tâches peu spécifiées** : il « se met vite au travail » ; le guide
  propose, pour les workflows multi-applications, une phrase demandant
  d'explorer les sources avant d'agir. Sens inverse de la règle « Scope
  Discipline » du CLAUDE.md global. À confronter au lot L2, sans présumer du
  résultat : les deux contextes diffèrent.
- **Signaux de temps** : très sensible au temps écoulé affiché ; sous
  pression de temps il cherche et vérifie un peu moins.

### 3.3 Sonnet 5.5 — lecteur de `immunize`, `progress`, skill `claude-md`

- **Effort** : défaut API `high` ; pour le travail agentique, partir de
  `medium` sur une tâche bien spécifiée, `high` si elle est dure ou longue.
- **À `low` et `medium`**, sur une tâche agentique longue, il s'arrête plus
  volontiers pour demander confirmation, poser une question à laquelle il
  pouvait répondre, ou s'arrêter après une partie.
- **À `xhigh` et `max`**, il lance de lui-même des tours de revue et de
  vérification, parfois avec des sous-agents, et fait des correctifs
  connexes. Travail courant recommandé à `high` ou moins. Un texte correctif
  a réduit le coût d'un tiers à `max`, à qualité égale.
- **Ajouts non demandés** à tout niveau d'effort : tests, documentation,
  petits fichiers d'appui. Un paragraphe de périmètre les réduit.
- **Demandes ouvertes** : peut se mettre à construire quand on voulait des
  idées ou un plan.
- **Consignes qui découragent les outils** (« n'utilise les outils que si
  nécessaire », « minimise les appels ») : suivies à la lettre ; à retirer.
- **« Garde tous les constats pour la réponse finale »** : à retirer.
- **Vérification** : à `low`, déclare parfois un changement fait sans avoir
  lancé de contrôle.

### 3.4 Haiku 5.5 — lecteur de `catchup`

- **Effort** : défaut `medium`. À `low`, saute plus volontiers une recherche,
  s'arrête tôt ou saute un contrôle. `high` pour un suivi strict des
  instructions.
- Avec un **prompt système long** à `low`, s'arrête parfois avant la fin ;
  avec un prompt court, rarement. `catchup` fait 24 lignes.
- Une consigne de répondre directement n'a pas empêché la réflexion.
- À `low` et `medium`, déclare parfois un changement de code fait sans
  contrôle (sans objet pour `catchup`, qui ne modifie rien).

### 3.5 Question ouverte que ces guides posent au lot L1

Aucune des 7 commands épinglées ne fixe `effort`. Quel niveau reçoivent-elles
quand la session est réglée sur `xhigh` (réglage global) ou `high` (réglage
Fable 5.2) ? Si le niveau de session s'applique à une command épinglée sur
`sonnet`, le comportement décrit en 3.3 pour `xhigh` est en jeu. Réponse
attendue de B3 (Model configuration).

## 4. A8 — Memory guide

**CLAUDE.md**

- Il est livré comme **message utilisateur après le prompt système**, pas
  dans le prompt système ; aucune garantie de conformité stricte.
- Cible : **moins de 200 lignes par fichier** (le CLAUDE.md global en fait
  65). Au-delà, l'adhérence baisse.
- Ce qui y entre : ce qu'on ré-expliquerait autrement ; une erreur commise
  **une deuxième fois** ; une correction retapée d'une session à l'autre.
  Une procédure en plusieurs étapes va dans une skill ; une règle propre à
  une partie du code va dans une règle à `paths:`.
- Instructions « assez concrètes pour être vérifiées ».
- **Contradictions** : entre deux instructions qui se contredisent, Claude
  « peut en choisir une arbitrairement » ; entre une règle utilisateur et une
  règle projet, aucune ne l'emporte.
- **Concurrence avec les consignes intégrées de Claude Code** : si le
  CLAUDE.md fixe des règles de commit ou de PR, le guide dit de couper les
  consignes git intégrées (`includeGitInstructions`) et de régler
  `attribution`. Le CLAUDE.md global porte une section Version Control ;
  `attribution` est déjà réglé. `includeGitInstructions` à relever au lot L1.
- **Les commentaires HTML de niveau bloc (`<!-- … -->`) sont retirés avant
  l'injection dans le contexte.** Le guide les destine aux notes pour les
  mainteneurs humains. C'est une troisième voie pour la tension de
  `sources.md` §5.5 : la provenance d'une règle (« learned 2026-04, from … »)
  peut rester dans le fichier sans être envoyée au modèle. À instruire au
  lot L2.
- Ce qui doit s'exécuter à un moment précis (avant chaque commit, après
  chaque édition) s'écrit en hook.

**Règles (`rules/`)**

- Sans `paths:`, une règle se charge à chaque session avec la priorité du
  CLAUDE.md. Avec `paths:`, elle se charge quand un fichier correspondant est
  lu ou édité.
- Pour une règle **de niveau utilisateur** (`~/.claude/rules/`), les motifs
  se résolvent depuis le répertoire de travail principal de la session.
- `paths` est le seul champ de frontmatter lu ; un YAML invalide fait charger
  la règle sans filtre, donc à chaque session. Les trois fichiers de
  `claude/rules/` portent `paths:` — validité du YAML à contrôler au lot L2.

**Mémoire automatique**

- Seul `MEMORY.md` est chargé au démarrage : 200 premières lignes ou 25 Ko.
  Les fiches se lisent à la demande.
- Claude Code écrit un champ `modified` dans le frontmatter ; il sert à
  juger la fraîcheur d'un fait.
- La mémoire écarte ce que le code permet de retrouver et **ce que les
  CLAUDE.md disent déjà**. Critère de doublon pour le lot L5.
- La mémoire de la conversation principale n'est pas chargée dans les
  sous-agents, sauf un fork.

**Outils**

- `/doctor prompt-audit` : couvre par défaut CLAUDE.md, rules, skills,
  commands, sous-agents et output styles sous `.claude/` **et**
  `~/.claude/` ; accepte un chemin (`/doctor prompt-audit <dossier>`) ;
  rapport et éditions proposées, rien n'est appliqué. Requiert Claude Code
  2.1.283 ou plus.
- `/doctor` seul propose des coupes dans un CLAUDE.md versionné (ce que le
  code permet de déduire).
- `/context all` liste les fichiers d'instructions réellement chargés ; le
  hook `InstructionsLoaded` les journalise.

## 5. A3 — Best practices Claude Code (lecture complétée)

`sources.md` §3.4, §4.3 et §4.5 résument fidèlement les 65 % déjà lus. Le
texte brut confirme les défauts d'effort dans Claude Code : « *Claude Fable
5.2, Opus 5.5, Sonnet 5.5, and Haiku 5.5 default to `medium`* », et le modèle
par défaut : Opus 5.5 à `medium` « sur la plupart des plans ». Apports
nouveaux :

- **Test avant d'écrire une ligne pour Claude** : (1) pourrait-il le trouver
  en lisant le code ? (2) irait-il réellement regarder ? Deux oui : ne pas
  l'écrire. « *The `CLAUDE.md` rule applies to skills too.* »
- **Interview en une phrase** : la page donne comme pratique recommandée le
  prompt « *Interview me until you could write the spec, then write it to
  SPEC.md* », puis une session neuve pour construire. C'est le comportement
  de base du modèle, sans procédure écrite : le **témoin** naturel d'un A/B
  sur les commands d'interview (`sources.md` §5.7).
- **`be ambitious`** aide encore : c'est une information de périmètre, pas
  une consigne d'effort.
- **Un relecteur trouve toujours quelque chose** : « *A reviewer that's asked
  to find problems will always find something. If you fix every finding, you
  end up with extra abstraction layers.* » Vaut pour la skill `code-review`
  et pour **cet audit lui-même** : c'est le garde-fou que portent la règle
  par défaut de D3 et la consigne « un audit qui ne trouve rien ne change
  rien ».
- **Demander une preuve** : la commande lancée et sa sortie, pas « tous les
  tests passent ».
- **Hooks** : pour une règle à **zéro** exception. Garder l'ensemble appliqué
  petit : chaque hook et chaque règle `deny` se déclenche parfois à tort et
  doit être entretenu. Un hook `prompt` ou `agent` n'est pas déterministe.
  `onFailure: "block"` si l'action doit aussi être bloquée quand le hook
  lui-même plante.
- **Règles `deny`** : `Read(./.env)` attrape aussi `cat .env` ; elle
  n'attrape pas un script qui ouvre le fichier. Le repo porte à la fois un
  hook `protect_env.py` (173 lignes) et 7 règles `deny` : recouvrement à
  examiner au lot L6.
- **Sous-agents** : « même modèle (ou plus petit) sur la même tâche » ;
  quatre cas payants ; un sous-agent neuf doit d'abord reconstituer le
  contexte et peut être **plus lent**. `/usage` ventile la consommation par
  skill, sous-agent, plugin et serveur MCP.
- **Cache de prompt** : environ une heure sur un abonnement, cinq minutes
  sur clé d'API, fournisseur cloud ou **crédits d'usage** ; cinq minutes pour
  les sous-agents sauf réglage. À rapprocher de la stratégie « Fable tant
  qu'il y a des crédits » au lot L1.
- **Serveurs MCP connectés** : leurs noms d'outils et leurs instructions
  entrent dans le contexte même sans usage ; couper ceux qui ne servent pas.
  Relève de `settings.json` (lot L1).
- **Mode auto** : les sessions interactives y démarrent par défaut ; les
  règles « jamais » appartiennent aux règles `deny` ou aux hooks, pas au
  classifieur.

## 6. B3 — Model configuration (lignes 1 à 830, texte brut)

Les sections qui portent le lot L1 sont lues en entier. Le résumé de
`sources.md` §4.3 est confirmé sur l'ordre de résolution, et précisé sur
trois points qui changent la lecture de `settings.json`.

**Modèle par défaut et Fable**

- Défaut de compte : **Opus 5.5** sur Pro, Max, Ultra, Team, Enterprise et
  l'API. « *No Fable model is the account-type default on any plan or
  provider* » : Fable se choisit explicitement, et ce choix est enregistré
  comme défaut des sessions suivantes.
- **Fable et crédits d'usage** : selon le plan, l'usage de Fable peut être
  facturé en crédits d'usage au lieu d'entamer les limites incluses ; le
  sélecteur `/model` l'indique alors sur la ligne Fable. En mode non
  interactif (`-p`), la facturation en crédits se fait **sans demander**.
- Conseils propres à Fable dans Claude Code : décrire le résultat et non les
  étapes ; lui confier les problèmes ambigus ; **sauter les rappels de
  vérification** ; lui donner des tâches qu'on découperait autrement.
- `/model <nom>` et `Entrée` dans le sélecteur **enregistrent le défaut** ;
  la touche **`s`** applique le modèle **à la session seulement**. Même
  mécanique pour `/effort` (`s` dans le curseur). C'est la réponse
  documentée au « piège du 2026-10-08 » noté dans la mémoire
  `user-model-tier-strategy` (une bascule ponctuelle qui réécrit
  `settings.json`).
- Un changement de modèle par `/model` atteint les sous-agents qui héritent
  du modèle de la conversation.

**Effort : ordre de résolution (premier qui s'applique)**

1. variable `CLAUDE_CODE_EFFORT_LEVEL` ;
2. niveau choisi dans la session (`/effort`, sélecteur `/model`) ;
3. lancement avec `--effort` ;
4. réglages : niveau enregistré pour le modèle (`modelSettings`) ou clé
   `effortLevel` ;
5. défaut du modèle : **`medium`** pour Fable 5.2, Opus 5.5, Sonnet 5.5 et
   Haiku 5.5.

**La clé `effortLevel` de premier niveau** (citation) : « *a top-level
`effortLevel` in your user settings file doesn't count for Opus 5.5. That key
is the older form `/effort` wrote before Claude Code saved levels per model:
it keeps applying where it applied before, on Opus 5, Fable 5.1, and earlier
models, while Opus 5.5 and models released after it start at their own
default until you choose a level for them.* » La même clé dans des réglages
de projet, locaux ou managés s'applique à tous les modèles.

Conséquence à vérifier au lot L1, **non établie ici** : `claude/settings.json`
est le fichier de réglages utilisateur (lié depuis `~/.claude/`). Si Sonnet
5.5, Haiku 5.5 et Fable 5.2 comptent parmi les « modèles sortis après » Opus
5.5 — les versions minimales de Claude Code le suggèrent (2.1.280 pour Opus
5.5, 2.1.284 pour Sonnet 5.5, 2.1.293 pour Haiku 5.5, 2.1.321 pour Fable 5.2)
— alors `effortLevel: xhigh` ne s'applique à **aucun** des quatre modèles en
service, et les niveaux effectifs seraient : Fable 5.2 `high` (par
`modelSettings`), Opus 5.5, Sonnet 5.5 et Haiku 5.5 `medium` (défaut).
Vérification : `/effort status` sous chaque modèle. Le point d'accroche
« effort global `xhigh` » de `sources.md` §5.1 porterait alors sur une clé
sans effet.

**Effort des skills, commands et sous-agents**

- Le champ `effort` d'une skill s'applique jusqu'à la fin du tour où elle
  tourne ; celui d'un sous-agent, pendant son exécution ; les deux priment
  sur le niveau de session (sauf variable d'environnement).
- Sous-agent **sans** `effort` : sur le modèle de la conversation, il prend
  le niveau choisi dans la session ; « *On another model, that level doesn't
  apply* ». L'agent `tech-watch` (`opus`, sans `effort`) lancé depuis une
  session Fable ne reçoit donc pas le niveau de la session.
- **Non tranché par les sections lues** : le niveau d'une command qui épingle
  `model:` sans `effort` (les 7 commands). À chercher dans la page Skills ou
  à observer par `/effort status`. La question 3.5 reste ouverte.
- `max` n'est pas accepté dans les réglages ; il ne vaut que pour la session.

**Autres relevés**

- `alwaysThinkingEnabled` : sans effet sur Opus 5.5, Sonnet 5.5, Haiku 5.5 et
  les modèles Fable, où la réflexion ne se coupe pas. La clé figure dans
  `claude/settings.json`.
- **Repli automatique sur contenu signalé** : une requête Fable ou Opus 5.5
  signalée (cybersécurité, biologie) est rejouée sur Opus 4.8 ou Opus 5, et
  **la session continue sur le modèle de repli** jusqu'à un `/model`. Peut se
  déclencher dès la première requête sur le seul contexte (CLAUDE.md, statut
  git). Réglage : `switchModelsOnFlag`.
- **Chaînes de repli (`fallbackModel`)** : couvrent surcharge et
  indisponibilité, jamais la facturation ni les limites de débit. Le
  « repli sur Opus à épuisement des crédits » de la stratégie de tiers ne
  peut donc pas s'automatiser par cette clé.
- `opusplan` : Opus en mode plan, Sonnet à l'exécution.

**Contradiction relevée avec A4** : B3 écrit que, pour faire réfléchir le
modèle plus ou moins souvent, « *you can say so directly in your prompt or in
`CLAUDE.md`; the model responds to that guidance within its effort
setting* » ; A4 (§1b) classe la prose qui pilote la profondeur de réflexion
comme échafaudage à remplacer par l'effort. Lecture compatible : la prose
module à l'intérieur du niveau, l'effort fixe le niveau.

## 7. B3 — fin de la page, et extraits Skills / Settings reference

- **`model` dans le frontmatter d'une skill ou d'une command** : c'est le
  modèle **du tour**, quand tu la lances par `/nom`. « *When Claude runs the
  skill, the session keeps its model. The same can happen in plan mode, in
  auto mode, or under model restrictions.* » Un épinglage peut donc ne pas
  s'appliquer quand c'est Claude qui déclenche la skill, ou en mode auto. À
  observer au lot L1 pour la skill `claude-md`, invocable par le modèle.
  Observé dans la session du 2026-11-29 : `/catchup` tapé par Greg a bien
  tourné sur Haiku 5.5 pour son tour, puis la session est revenue à Fable.
- **`effort` omis dans une skill** : le niveau vient de l'ordre de
  résolution. Ferme la question ouverte de §3.5 : une command épinglée sans
  `effort` tourne au niveau que les réglages donnent à **son** modèle, donc
  au défaut de ce modèle tant qu'aucun niveau n'est enregistré pour lui.
- **`effortLevel`** (Settings reference) : « défaut pour les modèles sans
  niveau enregistré ». Depuis 2.1.251, `/effort` écrit sous `modelSettings`
  et non plus dans cette clé.
- **`modelSettings`** : entre fichiers, chaque modèle est résolu séparément
  par le fichier de plus haute priorité qui fixe un niveau pour lui.
  `/effort auto` efface le niveau enregistré du modèle actif.
- **`maxEffortLevel`** : plafond qui s'applique aussi à `/effort`,
  `--effort`, la variable d'environnement, le frontmatter et le défaut du
  modèle ; réglable par modèle.
- **Historique des alias** (fin de B3) : `opus` → Opus 5.5 en 2.1.280 ;
  `sonnet` → Sonnet 5.5 en 2.1.284 ; `haiku` → Haiku 5.5 en 2.1.293 ;
  `fable` → Fable 5.2 en 2.1.321. Appuie la lecture « sortis après Opus
  5.5 » de §6, sans la prouver.
- Fenêtre de 1M tokens par défaut sur les quatre modèles ; compaction
  automatique vers 967K. Haiku 5.5 coûte plus cher par token au-delà de 100K
  de prompt.
- Le reste de la page (fournisseurs tiers, passerelles, épinglage par
  variable d'environnement) est sans objet ici.

## 8. B8 — Effort (page API)

- Défauts API : `high` partout sauf Opus 5.5 et Haiku 5.5 (`medium`).
  Confirme `sources.md` §4.3.
- **Fable 5.2** : « *Start with `high`. Most of the gain in capability is
  already present at `high`* » ; `xhigh` pour le travail long le plus dur,
  sur gain mesuré ; `medium` ou `low` là où les evals montrent que la qualité
  tient ; `max` pour mesurer le plafond. L'effort change à peine la longueur
  des réponses : la longueur se règle par le prompt.
- **Opus 5.5** : `medium` ; refaire un balayage plutôt que reporter l'ancien
  réglage.
- **Sonnet 5.5** : `high` sauf travail agentique ou sensible à la latence ;
  agentique : `medium` si bien spécifié, `high` si dur ou long.
- **Haiku 5.5** : `medium` ; `low` pour le simple et le volumineux ; `high`
  pour le suivi strict d'instructions.
- L'effort agit sur **tous** les tokens de sortie, appels d'outils compris :
  à bas niveau, moins d'appels et moins de préambule ; à haut niveau, plus
  d'appels, un plan annoncé, des résumés détaillés.
- « *Effort is a behavioral signal, not a strict token budget.* »
- Tenir l'effort constant dans une conversation qui s'appuie sur le cache ;
  le changement par message préserve le cache.

## 9. B2 — Coût et intelligence (sections de compromis)

Les chiffres de `sources.md` §4.4 sont **confirmés à la source**. Précisions
que le résumé ne portait pas :

- Les pourcentages de la table §4.4 mélangent deux bases : les 478 problèmes
  du sous-ensemble et les 463 qui passent sans réseau. D'où les fourchettes
  (92,8 % et 93,1 % pour Opus 5.5 `medium`).
- Les mesures sont internes et « directionnelles, pas des garanties ».
- **Audit de prompts** (section dédiée) : classé « gain gratuit ». Mesuré sur
  une évaluation de support : des prompts écrits pour l'ancien modèle
  coûtent plus cher sur le nouveau à exactitude égale ; audités, ils coûtent
  moins et sont plus exacts. Deux familles de texte périmé : les consignes
  trop obéies (« vérifie deux fois », « sois exhaustif ») **coûtent de
  l'argent** ; le texte qui ne colle plus au modèle (règles contradictoires,
  brouillon de raisonnement imposé) **coûte de l'exactitude**. C'est la
  preuve mesurée la plus directe en faveur des lots L2 à L4.
- **Point de départ** : Opus 5.5 à `medium` ; Fable 5.2 quand les evals sur
  Opus à effort plus élevé restent insuffisantes. Sur les problèmes sans
  réseau, Opus 5.5 `xhigh` égale Fable 5.2 `high` pour un peu plus de la
  moitié du coût.
- **Effort** : balayer deux ou trois niveaux, chacun dans une session
  séparée. Sonnet 5.5 perd environ 7 points de `high` à `medium` sur
  SWE-bench Pro, et passe de 77,8 % à 62,7 % sur un benchmark interne.
- **Relancer les échecs à effort plus haut** : `low` puis `high` sur les
  seuls échecs donne ≈ 97 % pour 0,17 $ contre 95,3 % pour 0,29 $ tout à
  `high`. Exige un signal d'échec fiable.
- **Format de réponse** : à exactitude égale, une réponse d'une ligne a
  coûté 0,49 $ par exécution, un mémo à six sections 1,40 $. « *Ask for the
  answer you will read, not the one that looks thorough.* » Concerne les
  gabarits de sortie des commands (lot L3).
- **Combiner des modèles** : régler un seul modèle d'abord. La délégation
  n'a gagné que pour le travail routinier à longue traîne de coût et pour le
  travail plus grand qu'une fenêtre de contexte. Sous-agents Haiku sur Opus
  5.5 `medium` : −32 % de coût, −4 points, soit ce qu'un effort plus bas
  aurait donné.

## 10. B10 — Sub-agents (sections modèle, effort, contexte)

- **Modèle** : ordre de résolution = paramètre d'invocation → champ `model`
  de la définition → `CLAUDE_CODE_SUBAGENT_MODEL` → modèle de la
  conversation. Si la session tourne déjà sur un Opus, un agent `model:
  opus` prend **cette version** d'Opus.
- **Effort sans champ `effort`** : variable d'environnement → effort du
  sous-agent parent ou niveau fixé pour le tour (par exemple le `effort`
  d'une skill) → `CLAUDE_CODE_SUBAGENT_EFFORT` → niveau de session si même
  modèle. Sur un autre modèle, le niveau de session ne s'applique pas.
- **Ce qu'un sous-agent charge** : son propre prompt système (pas celui de
  Claude Code), le message de délégation, **toute la hiérarchie CLAUDE.md, y
  compris `~/.claude/CLAUDE.md`**, le statut git, les skills préchargées.
  Pas l'historique, pas la mémoire automatique. Le champ `omitClaudeMd:
  true` retire les CLAUDE.md. Les deux agents du repo lisent donc le
  CLAUDE.md global en plus de leur prompt : à examiner au lot L4 (règles de
  style de réponse et de reconnaissance écrites pour une session
  interactive).
- « *The main conversation still has your full CLAUDE.md when it reads
  these subagents' results, so most rules don't need to reach the subagent
  itself.* »
- **Conversation principale ou sous-agent** : conversation principale quand
  la tâche demande des allers-retours, quand les phases partagent du
  contexte, ou quand la latence compte ; sous-agent quand la sortie est
  volumineuse, quand on veut restreindre les outils, ou quand le travail est
  autonome et résumable.
- `/tasks` affiche le modèle et l'effort d'un sous-agent en cours.

## 11. Relevé en passant, pour le lot L6

Le hook `claude/hooks/block-dbt.sh` a bloqué, le 2026-11-30, une commande
Bash qui **n'exécutait pas dbt** : un script de mise à jour de ces notes dont
le texte contenait le nom de l'agent. Le hook réagit donc à la présence du
mot dans la ligne de commande, pas à l'invocation du binaire. A3 prévient que
« chaque hook se déclenche parfois à tort » ; ce cas est à instruire au lot
L6 (resserrer le motif, ou accepter le faux positif).

## 12. Clôture du lot L0

Critère de fin (`plan.md` §5.2) au 2026-11-30 :

| Élément | État |
|---|---|
| Huit lectures de `plan.md` §7 | six en entier ; B2 et B10 lues sur les sections utiles à l'audit, le reste écarté avec motif (tableau d'état en tête de fichier) |
| Chiffres de `sources.md` §4.3 et §4.4 relus à la source | fait, confirmés |
| Lectures ajoutées | B8 Effort, extraits Skills et Settings reference |
| Essai de `/doctor prompt-audit` | fait par Greg le 2026-12-03 sur `claude/skills/code-mentor` ; voir §13 |
| Colonne « Lu » de `sources.md` §2 | mise à jour |

**L0 est clos le 2026-12-03** : lectures faites le 2026-11-30, essai d'outil
fait et dépouillé le 2026-12-03.

## 13. Essai de `/doctor prompt-audit` (2026-12-03)

Lancé par Greg dans une session à part, sur `claude/skills/code-mentor`.
Rapport brut, non retouché : `essai-doctor-prompt-audit.md` (210 lignes).
Aucune édition appliquée : après l'essai, `git status` ne montre que le
rapport et la ligne en attente de `zsh/.zshrc`.

### 13.1 Ce que l'outil a produit

- Un cadrage : 4 fichiers, cible Fable 5.2, datation des lignes, absence de
  corpus d'eval.
- Trois corrections proposées, toutes de confiance moyenne : **C1** cadrage
  scripté sous « TOUJOURS » (`SKILL.md:21-24`), **C2** formule Context7 écrite
  pour un humain (`SKILL.md:115`), **C3** troisième énoncé de la règle du
  buffer (`references/flashcard-capture.md:81-83`).
- Deux signalements sans édition : **S1** item ambigu du récapitulatif
  (`SKILL.md:142`), **S2** types `trace` et `missing` écrits `basic` dans
  l'exemple d'export.
- Une liste « examinés et conservés », un diff séparé du rapport, et une
  sonde de vérification par hunk, proposée et non exécutée.

Le format est celui de la grille (localisation, texte, pattern, raison,
confiance, action ; rapport et diff séparés).

### 13.2 Contrôle du rapport

Vérifié le 2026-12-03 :

- Les cinq textes cités sont aux lignes annoncées.
- `git blame` : C1, C2 et S1 viennent de `3a7faab` (2026-03-06) ; C3 et S2 de
  `05785c5` (2026-04-20).
- Le commit `890a1cc` existe et retire deux lignes de `SKILL.md` (F1 d'août).
- `claude/evals/` ne contient pas de corpus pour `code-mentor`.

Non vérifié : le `git apply --check` du diff proposé, la présence des six
chemins cités, et la lecture de `scripts/anki-export.py` sur laquelle repose
« aucun échec » en S2.

### 13.3 Comparaison avec l'audit du 2026-08-07

| | Audit du 2026-08-07 | Essai du 2026-12-03 |
|---|---|---|
| Périmètre | toute la surface `claude/` | un dossier, 4 fichiers |
| Méthode | greps de signaux, puis lecture | lecture du dossier entier |
| Modèle cible | Fable 5 | Fable 5.2 |
| Constats sur `code-mentor` | 1 (F1) | 3 corrections, 2 signalements |

**Fait central** : les cinq textes relevés par l'essai existaient déjà le
2026-08-07, et l'audit d'alors n'en a relevé aucun.

Trois explications possibles, non départagées :

- le grain : un dossier lu en entier contre une surface entière balayée ;
- le modèle, à la fois cible et exécutant ;
- la version de la grille (copie actuelle du 2026-11-16 ; celle d'août n'est
  pas connue).

L'essai ne montre donc pas qu'un outil bat un audit manuel : les deux
appliquent la même grille. Il montre qu'un audit de toute la surface en une
passe a laissé passer cinq points sur un seul dossier.

### 13.4 Limites constatées

- **Une seule cible.** Sans modèle nommé dans la demande, l'outil vise le
  modèle qui l'exécute, ici Fable 5.2. D2 demande Fable 5.2 **et** Opus 5.5
  pour le non épinglé : il faut nommer les cibles dans la demande.
- **Pas de preuve mesurée.** Faute d'evals, les trois corrections sont en
  preuve « heuristique ». Elles restent vérifiables par une sonde manuelle,
  donc la règle par défaut de D3 ne les écarte pas d'office.
- **Coût de l'essai non mesuré** (durée, jetons).

### 13.5 Suites

- C1, C2, C3, S1 et S2 entrent au lot L3 comme matière, sans verdict.
- F1 d'août : application vérifiée, §1 mis à jour.
- **Méthode, tranchée par Greg le 2026-12-03 (`plan.md` D6)** : auditer
  dossier par dossier plutôt que par surface entière, en nommant les deux
  cibles, et contrôler chaque rapport comme en §13.2.
