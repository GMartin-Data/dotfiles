# Évolution des modèles et workflow — dossier de sources

> Recherche ciblée du 2026-11-29, préparatoire à une session d'étude « comment
> l'évolution des modèles récents impacte notre workflow ». Ce fichier **recense
> et résume les documents officiels Anthropic** ; il ne conclut rien sur le
> workflow. La section 5 liste des points d'accroche à instruire, pas des
> décisions.

## 1. Périmètre et méthode

- **Deux axes** : (A) adapter le prompting aux modèles frontière actuels ;
  (B) choisir le modèle (et l'effort) selon la tâche.
- **Gamme en vigueur** (référence Anthropic embarquée, cache du 2026-11-03) :
  Fable 5.2 (frontière, 8 $ / 40 $ par MTok), Opus 5.5 (4 $ / 20 $, modèle par
  défaut), Sonnet 5.5 (2 $ / 10 $), Haiku 5.5 (0,10 $ / 0,50 $ jusqu'à 100K
  tokens de prompt). Fable 5.1, Opus 5, Sonnet 5, Haiku 4.5 restent servis.
- **Niveaux de lecture** (colonne « Lu » des tableaux) :
  - **intégral** : texte lu en entier dans cette session ;
  - **partiel** : sections ciblées lues, le reste non ;
  - **résumé** : page résumée par l'outil de fetch (petit modèle) — fidélité
    non garantie, à relire avant de s'appuyer sur un chiffre ;
  - **non lu** : repéré, pas ouvert.
- **Limites** : les pages de documentation ne portent pas de date ; deux pages
  ont été tronquées par l'outil (coût/intelligence : 100K caractères lus sur
  196K ; model-config : 100K sur 135K). Les chiffres de benchmark de la page
  coût viennent d'un résumé.

## 2. Sources

### 2.1 Axe A — prompting des modèles actuels

| # | Document | URL | Lu | Apport |
|---|---|---|---|---|
| A1 | Prompting Claude Fable 5.2 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2 | intégral | Guide propre à notre modèle par défaut : effort, arrêts prématurés, approbations, propriété du code, mises à jour, sous-agents, prudence accumulée, **revue des prompts écrits pour les modèles antérieurs**, rapports finaux |
| A2 | Prompting best practices (référence toutes générations) | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices | partiel | Table des guides par modèle ; principes généraux ; orchestration de sous-agents ; « Migration considerations » |
| A3 | Best practices for Claude Code | https://code.claude.com/docs/en/best-practices | intégral (2026-11-29, texte brut) | Déterministe vs non déterministe ; CLAUDE.md court ; skills ; checks ; coût des sous-agents ; **table « What you can stop doing »** |
| A4 | Guide d'audit de prompts (skill `claude-api`, `shared/prompt-audit.md`) | local, embarqué dans Claude Code 2.1.332 | intégral | Méthode complète d'audit des patterns datés, applicable aux fichiers de config d'un agent de code (CLAUDE.md, skills, commands, subagents) ; keep-list |
| A5 | Guide de migration (skill `claude-api`, `shared/model-migration.md`) | local | partiel (sections Fable 5.1, 5.2, Opus 5.5, Sonnet 5.5, Haiku 5.5 : effort + behavioral shifts) | Comportements par modèle et textes correctifs, avec chiffres de test Anthropic |
| A6 | Prompting Claude Opus 5.5 / Sonnet 5.5 / Haiku 5.5 / Fable 5.1 | `…/prompt-engineering/prompting-claude-opus-5-5` (et `-sonnet-5-5`, `-haiku-5-5`, `-fable-5-1`) | intégral pour Opus 5.5, Sonnet 5.5 et Haiku 5.5 (2026-11-29, texte brut) ; Fable 5.1 écarté | Guides par modèle, utiles pour les agents et commands épinglés sur un autre tier |
| A7 | When to fold subagents into your main agent loop (D. Sarkis, 2026-10-22) | https://claude.com/fr/resources/articles/building-agents-when-to-fold-subagents-into-your-main-agent-loop | résumé (session du 2026-10-30) | Déjà instruit : R1 amendé « fold-first » |
| A8 | Memory guide (instructions efficaces, `/doctor prompt-audit`) | https://code.claude.com/docs/en/memory | intégral (2026-11-29, texte brut) | Cité par A3 : limite « under 200 » lignes, audit des fichiers d'instructions |

### 2.2 Axe B — choix du modèle et de l'effort

| # | Document | URL | Lu | Apport |
|---|---|---|---|---|
| B1 | Choosing the right model | https://platform.claude.com/docs/en/about-claude/models/choosing-a-model | intégral | Critères, deux approches de départ, **matrice de sélection** |
| B2 | Optimizing for cost and intelligence | https://platform.claude.com/docs/en/about-claude/models/optimizing-for-cost-and-intelligence | partiel, texte brut (2026-11-30) : sections de compromis lues, chiffres confirmés | Point de départ recommandé, coût par tâche résolue par modèle × effort, multi-modèles |
| B3 | Model configuration (Claude Code) | https://code.claude.com/docs/en/model-config | intégral (2026-11-30, texte brut) | Alias, défauts d'effort **dans Claude Code**, ordre de résolution, modèles des sous-agents, `ultrathink` |
| B4 | Guide d'optimisation de coût (skill `claude-api`, `shared/cost-optimization.md` §2.6-2.7) | local | partiel | Ordre des leviers : effort avant modèle ; méthode de descente d'un tier ; quand deux modèles battent un seul |
| B5 | Catalogue de modèles (skill `claude-api`, `shared/models.md`) | local | partiel | Descriptions et positionnement de chaque modèle |
| B6 | Choosing a Claude model and effort level in Claude Code (L. Hallie, 2026-07-07) | https://claude.com/blog/claude-model-and-effort-level-in-claude-code | résumé | Heuristique « pas assez essayé » vs « pas assez su ». **Antérieur à Opus 5.5 et Fable 5.2** |
| B7 | Maximizing the value of your Claude Code sessions (L. Hallie, 2026-08-14) | https://claude.com/resources/articles/maximizing-the-value-of-your-claude-code-sessions | résumé | Six habitudes de coût ; effets de cache d'un changement de modèle ou d'effort |
| B8 | Effort parameter ; Per-message effort | https://platform.claude.com/docs/en/build-with-claude/effort | partiel, texte brut (2026-11-30) : recommandations par modèle lues | Détail API de l'effort |
| B9 | Choosing the right effort level in Claude Code (Claude Academy) | https://academy.claude.com/tutorials/choosing-the-right-effort-level-in-claude-code | non lu | Tutoriel, repéré par la recherche |
| B10 | Sub-agents (Claude Code) | https://code.claude.com/docs/en/sub-agents | partiel, texte brut (2026-11-30) : modèle, effort, contexte | Choix du modèle d'un sous-agent, fork |

## 3. Axe A — ce que disent les sources

### 3.1 Thèse commune

Les modèles actuels suivent les instructions **plus fidèlement et plus
littéralement** que ceux pour lesquels beaucoup de prompts ont été écrits. Le
texte hérité n'est donc pas seulement du poids mort : certaines instructions
datées dégradent le comportement (A4). Trois formulations convergentes :

- A4 : « *specific outdated instructions actively degrade behavior
  (over-triggering, over-planning, rigid responses in gray areas), while merely
  irrelevant text is comparatively harmless* ». Le but de l'audit est
  l'ajustement, pas la brièveté : « *Cruft != length* ».
- A5 (Fable 5.1) : « *Prompts and skills written for prior models are often too
  prescriptive […] and reduce output quality* » — préférer but et contraintes à
  l'énumération d'étapes.
- A3 : « *Most of the time, you want Claude to decide* » ; ce qui ne souffre
  aucune exception passe en **hook, deny rule ou managed setting**.

### 3.2 Ce qu'il faut retirer ou re-tester (A1, A3, A4)

| Pattern | Pourquoi | Source |
|---|---|---|
| Emphase `MUST / NEVER / IMPORTANT / CRITICAL` | Sur-application de la règle ; un « never » est traité comme absolu | A3 (table), A4 §1a, A1 |
| Listes de prohibitions sans raison | Une prohibition contre un échec que le modèle n'allait pas commettre peut l'y ancrer ; garder celles dont l'échec se reproduit, avec leur raison | A4 §1c, §1e |
| Chorégraphies `STEP 1… STEP 2…` pour des tâches de jugement | Le plan du modèle bat en général le script écrit à la main ; garder les étapes numérotées seulement si l'ordre compte vraiment | A4 §1c |
| « think hard », « be thorough », « don't be lazy », « keep going » | L'effort est le contrôle ; ces lignes poussent au sur-travail. Seul `ultrathink` reste un mot-clé | A3 (table), A4 §1b |
| Instructions de penser moins | Sans effet sur Fable 5.2 à partir de `medium` ; baisser l'effort | A1, A5 |
| Lignes qui poussent à déléguer | À relire en premier si le modèle délègue trop | A1 |
| Budget de tokens montré au modèle | Change la dépense ; le retirer a baissé le coût à performance égale | A1 |
| Règles de style dures (« 20 words or fewer ») | Suivies au point de hacher la prose | A1 |
| Cautions accumulées dans mémoire, notes, fichiers d'instructions | Le modèle les suit de près ; certaines ont été écrites par le modèle lui-même | A1 |
| Décrire l'architecture et l'arborescence dans CLAUDE.md | Claude lit le repo ; n'écrire que ce qui n'y est pas | A3 |
| « Piège de la récence » : la trébuche d'une session encodée en règle permanente | Test : la règle aurait-elle aidé la plupart des sessions récentes, ou seulement celle qui l'a écrite ? | A4 groupe 2 |
| Récits d'historique dans les fichiers d'instructions (dates, incidents, numéros de PR) | L'autorité d'une règle est le comportement prescrit, pas l'incident d'origine | A4 groupe 2 |
| Accrétion de patchs : beaucoup de conditionnelles étroites, une par incident | Le modèle navigue un labyrinthe de cas ; généraliser le principe, tester les retraits et pas seulement les ajouts | A4 §1d |
| Règles que rien ne vérifie | Faire appliquer par le code ce qui peut l'être ; supprimer ce que rien n'applique et qui ne manque à personne | A4 §1d |

### 3.3 Ce qu'il faut garder ou ajouter (keep-list A4, textes A1/A5)

- **Le contexte n'est jamais du cruft** : audience, environnement, barre de
  qualité, contraintes **et leurs raisons**.
- **Les opérations fragiles gardent leurs scripts exacts** (commandes
  destructrices, étapes de conformité).
- **Le texte de routage peut porter une urgence calibrée** : description de
  skill, bloc déclencheur. Classer par fonction avant de signaler.
- **La redondance qui fonctionne n'est pas du cruft** : ne dédupliquer que si
  les copies se contredisent.
- **Ré-étalonner, c'est aussi ajouter**. Textes fournis pour Fable 5.2, à
  n'ajouter que si le comportement est observé, un à la fois, en mesurant
  (A1) :

| Comportement observé | Remède | Coût mesuré par Anthropic |
|---|---|---|
| Arrêt avant la fin (plus fréquent à `low` / `medium`) | Bloc `# Finishing work` | ≈ moitié moins de sessions inachevées ; +30 % de tokens de sortie |
| Ajoute au code existant au lieu de restructurer | Phrase de propriété du code | Consolidation dans ≈ 75 % des essais contre < 10 % ; +70 à 80 % de tokens ; changements non demandés |
| Tours longs silencieux | Ligne « avant de commencer… récap autonome » ; rappel de harness | +20 % de tokens par tâche pour la ligne ; rappel sans surcoût notable |
| Trop de sous-agents | Réécrire la description de l'outil de délégation, coût d'abord | ≈ un tiers à moitié moins de sous-agents à succès égal |
| Approbations inutiles | Nommer les étapes qui n'en demandent pas ; écrire l'exception dans la règle | Sous une règle « never », étape approuvée exécutée ≈ 1 fois sur 10 contre 9 sur 10 avec « demander avant » |
| Rapports finaux denses | Bloc `# Communicating clearly` | Rapports moins denses |

- **Approbations** (A1) : dire ce qui est approuvé plutôt qu'un « continue »
  nu ; les règles d'approbation sont appliquées telles qu'écrites, donc nommer
  les actions exactes.

### 3.4 Déterministe ou non (A3)

Tableau à deux colonnes : prompt, CLAUDE.md et skills d'un côté (Claude
décide) ; hooks, deny rules, sandbox, Stop hook, CI de l'autre (le harness
applique). Deux règles de bascule :

- « *If you keep adding emphasis to a CLAUDE.md line and Claude still misses
  it, that's a sign the line belongs in a hook.* »
- L'inverse : des hooks pour de simples préférences sont à supprimer.

CLAUDE.md ne garde que : commandes de vérification, endroits où le code est
trompeur, décisions absentes du repo, **ce qu'on a dû corriger deux fois**. Les
procédures d'équipe vont dans des skills, plus légères en contexte ;
`disable-model-invocation: true` pour les workflows à effets de bord.

### 3.5 Outils d'audit existants

- `/claude-api prompt-audit` : exécute A4 ; produit un rapport (localisation,
  pattern, raison, confiance) et un diff proposé, sans appliquer.
- `/doctor prompt-audit` (cité par A3) : signale les instructions écrites pour
  d'anciens modèles, les chemins morts et les contradictions. **Non testé.**
- A4 étape 7 : un retrait est une hypothèse ; sonder le comportement avant et
  après, un changement à la fois ; **ré-auditer à chaque sortie de modèle**.

## 4. Axe B — ce que disent les sources

### 4.1 Matrice de sélection (B1, citée)

« *Most workloads start with Claude Opus 5.5.* »

| Besoin | Modèle de départ | Exemples |
|---|---|---|
| Capacité maximale | Fable 5.2 | Sessions d'agent de plusieurs heures, recherche profonde multi-étapes, analyse menée jusqu'au livrable |
| Code agentique complexe, travail d'entreprise | Opus 5.5 | Agents de code autonomes, gros refactorings, vision, computer use |
| Vitesse et capacité au quotidien | Sonnet 5.5 | Génération de code, analyse de données, rédaction, usage d'outils |
| Latence et prix minimaux | Haiku 5.5 | Temps réel, gros volumes, **tâches de sous-agent** |

Passage à Fable 5.2 : quand les evals sur Opus 5.5 à `xhigh` ou `max` restent
insuffisantes (B1). Version Claude Code (B3) : Fable pour les tâches « plus
grandes qu'une séance » — décrire le résultat et non les étapes, lui confier
les problèmes ambigus, **sauter les rappels de vérification**.

### 4.2 Effort avant modèle

- B1 : « *Tuning effort is often a better lever than switching models.* »
- B4 : balayer l'effort avant de toucher au modèle ; le choix du modèle vient
  **en dernier** car il fixe le plafond d'intelligence ; comparer en **coût par
  tâche terminée**, jamais par token ; juger sur le dixième le plus dur de la
  charge.
- B6 (daté) : d'abord examiner le contexte fourni ; puis « pas assez essayé »
  → monter l'effort, « pas assez su » → modèle plus gros.
- B7 : fixer modèle et effort **en début de session** ; en changer en cours
  invalide le cache de prompt.

### 4.3 Défauts d'effort : API contre Claude Code

| Modèle | Défaut API (B1, A5) | Défaut Claude Code (B3, A3) |
|---|---|---|
| Fable 5.2 | `high` | `medium` |
| Opus 5.5 | `medium` | `medium` |
| Sonnet 5.5 | `high` | `medium` |
| Haiku 5.5 | `medium` | `medium` |

Repères Fable 5.2 (A1) : `low` pour échanges rapides et sous-agents ; `medium`
pour code interactif et travail courant ; `high` pour code difficile et longs
runs sans surveillance, l'essentiel du gain y est acquis ; `xhigh` seulement
sur gain mesuré ; `max` pour mesurer le plafond. À `high` et au-dessus le
modèle réfléchit avant presque chaque réponse, salutation comprise.

Repères Claude Code (A3) : `medium` suffit au travail courant à périmètre
clair ; monter à `high` / `xhigh` quand la justesse dépend de cas faciles à
manquer ; `low` pour les allers-retours relus un à un ; `max` tend à
sur-réfléchir ; `ultrathink` pour un seul message.

Particularités de résolution (B3, vérifié à la source le 2026-11-30, détail
dans `L1-effort.md` §2 ; la clé de premier niveau des réglages utilisateur
ne s'applique ni à Opus 5.5 ni aux modèles sortis après lui) : ordre
`CLAUDE_CODE_EFFORT_LEVEL` > choix de session > `--effort` > settings
(`modelSettings` par modèle, puis `effortLevel`) > défaut du modèle ; un
`effortLevel` de premier niveau **ne s'applique pas à Opus 5.5** ; un
sous-agent sur un autre modèle que la session **n'hérite pas** du niveau de la
session — fixer `effort` dans sa définition.

### 4.4 Chiffres de coût par tâche (B2, confirmés à la source le 2026-11-30)

Sous-ensemble SWE-bench Pro, coût par tâche résolue :

| Modèle, effort | Résolu | Coût |
|---|---|---|
| Sonnet 5.5 `high` | 87,6 % | 0,11 $ |
| Opus 5.5 `low` | 87,4 % | 0,12 $ |
| Opus 5.5 `medium` | 92,8 % à 93,1 % | 0,22 $ |
| Opus 5.5 `high` | 95,3 % à 95,5 % | 0,29 $ à 0,30 $ |
| Opus 5.5 `xhigh` | 96,5 % à 96,7 % | 0,74 $ à 0,75 $ |
| Fable 5.2 `low` | 94,6 % | 0,39 $ |
| Fable 5.2 `high` | 96,3 % | 1,39 $ |
| Fable 5.1 défaut | 92,4 % | 1,17 $ |

Recherche (DeepResearch Bench II) : Fable 5.2 a coûté 2,9 fois Opus 5.5 pour un
score inférieur de 1,9 point ; courbes d'effort presque plates en recherche.

### 4.5 Sous-agents et multi-modèles

- A3 : « *by default it's the same model (or a smaller one) on the same task.
  You get parallelism or a fresh pair of eyes out of it, but not a smarter
  answer.* » Quatre cas payants : parallélisme, sortie volumineuse tenue hors
  du fil, relecteur qui n'a pas vu l'écriture, outils restreints. `model:
  haiku` pour les jobs simples ; `/usage` ventile la consommation par
  sous-agent.
- A3, table des conseils périmés : « utiliser des sous-agents pour protéger la
  fenêtre de contexte » et « déléguer pour une meilleure réponse » sont
  retirés.
- A1 : vérifier sur quel modèle tournent les sous-agents par défaut ; à
  `xhigh` / `max` Fable 5.2 s'en sert pour relire son propre travail.
- B2, B4 : l'orchestrateur à workers moins chers ne paie que s'il y a du
  volume à déléguer, idéalement plus grand qu'une fenêtre ; sur une chaîne
  dépendante, le modèle seul à effort plus bas a gagné dans tous les cas
  mesurés. Sous-agents Haiku sur Opus 5.5 `medium` : −32 % de coût, −4 points.

## 5. Points d'accroche pour la session d'étude

Constats **factuels** relevés dans cette session, à instruire, sans verdict.
Aucun audit de la configuration n'a été fait.

1. **Effort global.** `claude/settings.json` porte `effortLevel: xhigh` et
   `modelSettings.claude-fable-5-2.effortLevel: high`. Les sources donnent
   `medium` comme défaut Claude Code et réservent `xhigh` aux gains mesurés.
   Le niveau global ne s'appliquerait pas à Opus 5.5 (B3, à vérifier).
2. **Modèles épinglés** (relevé `grep` du 2026-11-29) : `opus` sur les
   commands `prd`, `grill`, `planning`, `adr` et sur les agents `dbt` et
   `tech-watch` ; `sonnet` sur `progress`, `immunize` et la skill `claude-md` ;
   `haiku` sur `catchup`. Effort épinglé à `high` sur l'agent `dbt` et la
   skill `code-review` seulement. À confronter à la matrice 4.1, au défaut
   `medium` d'Opus 5.5 et à la règle « un sous-agent sur un autre modèle
   n'hérite pas de l'effort de la session ».
3. **Modèle par défaut.** Fable par défaut, Opus en repli (mémoire « stratégie
   de tiers »). Les sources recommandent Opus 5.5 comme point de départ et
   Fable quand les evals sur Opus restent courtes ; écart de coût par tâche
   résolue ≈ ×4 à ×6 (4.4).
4. **Fichiers d'instructions.** CLAUDE.md global, 8 skills, 7 commands,
   2 agents, mémoire (15 entrées), `tasks/lessons-inbox.md` : surface exacte que visent
   A4 et la section « prudence accumulée » de A1. Deux outils d'audit
   existent (3.5). Le cycle `/immunize` et les fiches `/insights` ajoutent des
   règles ; A4 demande de tester aussi les retraits.
5. **Règles datées et récits.** Le CLAUDE.md global porte des mentions
   « learned 2026-04, from … » et « adopted … » ; A4 groupe 2 classe les
   récits d'historique comme pattern à réécrire, et la keep-list protège les
   raisons. Tension à trancher.
6. **Prose ou hook.** Règle A3 : ce qui a été corrigé deux fois va dans
   CLAUDE.md ; ce qui résiste à l'emphase va dans un hook. Précédent maison :
   l'attribution, passée de la prose au setting le 2026-10-26.
7. **Procédures prescriptives.** Les fichiers d'interview sont longs et
   découpés en étapes : `prd` 345 lignes, `claude-md` 314, `planning` 259,
   `grill` 201, `adr` 189 (décompte brut, contenu non relu dans cette
   session). A4 garde les étapes quand l'ordre compte ; A5 demande un A/B sans
   l'échafaudage. Les corpus d'evals existants permettraient ce test.
8. **Sous-agents.** Déjà traité le 2026-10-30 (R1 fold-first). A1 et A3
   ajoutent le critère de coût et le modèle par défaut des sous-agents.

## 6. Contradictions et points datés entre sources

- **Défaut d'effort de Fable 5.2** : `high` côté API, `medium` côté Claude
  Code. Les repères d'A1 sont écrits pour l'API.
- **Délégation** : A5 (Fable 5.1) recommande d'utiliser souvent les
  sous-agents ; A1 (Fable 5.2) demande de limiter ceux qui ne servent pas ; A3
  retire deux conseils pro-délégation ; A7 plaide le repli. La tendance va
  vers moins de délégation, mais A5 n'est pas retiré.
- **Vérification** : la doc Opus 5 conseillait de supprimer les instructions
  de vérification ; A5 dit de les **garder** sur Fable 5.1 ; B3 dit de
  « sauter les rappels de vérification » avec Fable dans Claude Code.
- **« Continue jusqu'au bout »** : A3 classe ces lignes comme périmées ; A1
  fournit un bloc `# Finishing work` pour Fable 5.2 quand l'arrêt prématuré
  est **observé**. Compatible si l'on respecte la condition.
- **B6** (2026-07-07) précède Opus 5.5 et Fable 5.2 : garder l'heuristique,
  pas les chiffres.
