## Dernière mise à jour
Date : 2026-12-04 15:08
Session : 6c37f90b-3df1-44c6-bbc3-ad485db9ee7f (ouverte le 2026-11-29, reprise les 2026-11-30, 2026-12-03 et 2026-12-04)

## Tâches complétées

Tout est sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié.**

- **Lot L0 clos** (`L0-lectures.md`). Relevé de Greg : `effortLevel: xhigh` ne
  s'applique à aucun des quatre modèles (Fable 5.2 à `high`, les trois autres à
  `medium`). Essai de `/doctor prompt-audit` sur `code-mentor` dépouillé (§13) :
  cinq points que l'audit d'août n'avait pas relevés.
- **Décisions de cadrage ajoutées** (`plan.md` §0) : D6, audit dossier par
  dossier pour les deux cibles Fable 5.2 et Opus 5.5 ; D7, politique
  d'évaluation bornée, livrée dans L1.
- **Effort, R1 à R6 tranchées** (`L1-effort.md` §4.8) : retirer les clés
  `effortLevel: xhigh` et `alwaysThinkingEnabled: false` (R1, R6) ; Fable 5.2
  reste à `high` (R2) ; jamais de `xhigh` enregistré (R3) ; Opus 5.5 à `high`
  par défaut, sur preuve documentaire (R4) ; `effort` écrit dans les surfaces
  épinglées (R5, portée réduite par E1).
- **Orientation de Greg : Opus 5.5 par défaut** plutôt que Fable 5.2, à
  confirmer par la comparaison. Cadre visé : déléguer davantage, n'être
  consulté que sur le stratégique.
- **Protocole d'évaluation** (`L1-evaluation.md`) : règles P1 à P4 tranchées
  (Opus retenu sauf si Fable réussit un cas qu'Opus échoue en majorité ; pas de
  balayage d'effort ; plafond de 30 $ ; corpus de travail délégué après cinq
  tâches déléguées, collecte dans `tasks/insights-actions.md` item 8). **Plan
  de run validé par Greg** (§6) et script enveloppe `run-comparison.sh` écrit,
  vérifié à blanc. Aucun run de modèle lancé.
- **Épinglages, E1 à E10 tranchés** (`L1-epinglages.md`, bilan en §6) : un
  modèle ne s'épingle que sur `catchup` et sur les agents ; retrait des lignes
  `model` de `progress`, `immunize`, `grill`, `prd`, `planning`, `adr` et de la
  skill `claude-md` ; `effort: medium` écrit sur `catchup`, `progress` et
  l'agent `tech-watch` ; les evals d'une surface suivent le modèle qui la lit
  (E10).
- **Constats mesurés dans le transcript de la session** : un épinglage `model`
  ne vaut que pour le tour d'invocation, puis la session reprend son modèle ;
  il fait relire toute la conversation sans cache (`/progress` du 30/11 :
  1,37 $ sur Sonnet contre 0,48 $ estimé sur Fable). Changer l'effort ne coûte
  pas le cache. Note de calcul hors repo :
  `~/claude-audit-notes/progress-pin-cost-2026-12.md`.

## En cours

- **Audit, phase 1, lot L1** : il ne reste que la comparaison Opus 5.5 /
  Fable 5.2, validée et non lancée. L2 à L7 : non commencés.
- `zsh/.zshrc` : une ligne `export LC_MESSAGES=en_US.UTF-8` non commitée depuis
  le 09/11, à la main de Greg, hors de tout commit de l'audit.

## Prochaines étapes

1. **Lancer la comparaison** en suivant `L1-evaluation.md` §6.3 : d'abord
   l'essai (`run-comparison.sh <ws> claude-md claude-opus-5-5`, puis `cost`),
   contrôler que le transcript porte un coût et que modèle et effort sont ceux
   demandés ; ensuite le bras Opus, puis le bras Fable. Espace de travail :
   `~/.cache/dotfiles-evals/model-default-2026-12/`. Arrêt à 30 $. Corriger en
   citant les transcripts (§6.5), appliquer P1 (§6.6), livrer
   `L1-evaluation-resultats.md`. Greg rend le verdict sur le modèle par défaut.
2. **Après ce verdict** : réécrire la mémoire `user-model-tier-strategy`
   (la stratégie s'inverse ; y inscrire R3). Reste aussi à instruire dans L1 le
   mode de permission par défaut (`defaultMode`, `plan.md` §3.7 : manuel
   aujourd'hui, mode auto à peser pour un travail plus délégué). L1 est clos
   ensuite.
3. **L2** : `claude/CLAUDE.md` et `claude/rules/`, au grain D6. À instruire :
   Sonnet ne lit plus le CLAUDE.md global une fois E3, E4 et E7 appliqués.
4. **L3** : commands, skills, templates. Y entrent les constats C1, C2, C3, S1
   et S2 de `essai-doctor-prompt-audit.md`, et la **correction demandée par
   Greg** du réglage d'effort sans effet dans quatre corpus d'evals
   (`plan.md` §3.7), à faire avant tout rejeu ; modèle et effort deviennent des
   paramètres des commandes d'eval (E10).
5. **L4 à L6**, puis la hiérarchisation (phase 2), l'application un changement
   à la fois (phase 3) et L7. Changements déjà décidés pour la phase 3 :
   `L1-effort.md` §4.8 et `L1-epinglages.md` §6.
6. **Avant la phase 3** : trancher la question des liens `~/.claude/CLAUDE.md`
   et `~/.claude/settings.json` vers `~/dotfiles/claude/` (la configuration
   active suit la branche extraite ; `plan.md` §0 bis). Avant de sortir la PR
   du brouillon : `/code-review` sur le diff de la branche.
7. **Prérequis du run de contrôle de l'agent `dbt`** (L4, phase 3) : compte
   Snowflake d'essai neuf, car l'actuel serait hors essai. À faire le moment
   venu seulement ; aucun appel `dbt` d'ici là.
8. **Dans le repo, sur cette branche** : si Greg travaille sur autre chose,
   repasser d'abord sur `main` (`git switch main`) ; un `/progress` fait sur
   `main` entrerait en conflit avec celui-ci à la fusion.
9. **Chantier mods** (en suspens, aucun code écrit ; prérequis : autonomie
   TypeScript de Greg, autoformation) : spec v0 et déclencheurs dans
   `tasks/mods-2026-10/synthese.md` §7-8 ; à la reprise, branche
   `feat/context-ledger-mod` puis `/coach-pedagogique`.
10. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh` (purge
    des trois liens morts), `~/.zshrc.local` (mode 600) avec
    `export TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
    actuelle, jamais via le chat.
11. **Petits restes `~/explain`** : `origine` de
    `concepts/shell/env-et-shebang.md` ; `/progress` à lancer dans `~/explain`
    (son `progress.md` date du 2026-10-04) ; lien mort
    `cloud-run-job-command-passing.md` (écrire la fiche ou retirer les
    mentions).
12. **`datatalent`, hors périmètre** : son `CLAUDE.md` local non versionné décrit
    encore l'ancienne doctrine `~/explain/` (projet clos) ; à purger ou laisser
    mourir.
13. **Points tech-watch** (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) : dates
    sans année, égalités sans signal d'engagement, `Owner domains` sans
    propriétaire ; budget de 10 pages à mesurer sur deux ou trois sujets avant
    de toucher au seuil.
14. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
    échéance du 2026-11-08 passée, vérification facultative non faite.
15. **Cycle `/insights` du 2026-12-26** et items dormants : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). L'audit compte
    comme chantier méta dans le ratio de ce cycle.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-11-29 au 2026-12-04. Les verdicts
  vivent dans le dossier de l'audit ; ce qui suit n'en est que l'index.
  - **Greg** : D6 et D7 (`plan.md` §0) ; R1 à R6 (`L1-effort.md` §4.8) ; P1 à
    P4 et validation du plan de run (`L1-evaluation.md` §4 et §6) ; E1 à E10
    (`L1-epinglages.md` §4 et §5) ; orientation « Opus 5.5 par défaut » ;
    correction du réglage d'effort des evals à faire (`plan.md` §3.7) ;
    enchaînement épinglages, `/progress`, `/clear`, `/catchup`, puis lancement.
  - **Claude, signalées** : script enveloppe écrit plutôt qu'une modification
    des scripts d'evals ; règle d'application de P1 pour les effectifs faibles
    (`L1-evaluation.md` §6.6) ; correction suivie dans le plan et non en
    mémoire entre sessions ; piste « `tech-watch` sur Sonnet » notée, non
    ouverte.
  - **Claude, erreurs corrigées** : R5 présentée trop largement (un champ
    `effort` ne vaut que pour le premier tour d'une command à plusieurs
    tours) ; mise en garde sur un cache de cinq minutes démentie par le
    transcript (écritures au régime d'une heure) ; verdicts du 04/12 datés
    du 03/12, rectifiés.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-11-30 08:31 (amendé le 2026-12-03)
Session : 6c37f90b-3df1-44c6-bbc3-ad485db9ee7f (ouverte le 2026-11-29, reprise le 2026-11-30 et le 2026-12-03)

## Tâches complétées

- **Audit du workflow : plan validé** (`tasks/model-evolution-2026-11/plan.md`).
  Décisions de cadrage D1 à D5 tranchées par Greg : périmètre dotfiles seuls ;
  chaque fichier audité pour le modèle qui le lit (Fable 5.2 et Opus 5.5 pour le
  non épinglé) ; grille de départage à cinq colonnes avec règle par défaut
  (« heuristique + vérifiable par rien » = fichier laissé tel quel) ; trois
  phases (audit, hiérarchisation, application) et lots L0 à L7 ; liste de
  lectures.
- **Branche dédiée et PR** : `chore/workflow-audit-2026-11`, PR #9 en brouillon
  (https://github.com/GMartin-Data/dotfiles/pull/9). Dérogation
  ponctuelle à l'exemption « direct sur `main` », décidée par Greg pour la
  traçabilité et pour éviter toute interférence.
- **Lot L0 clos le 2026-12-03** (`L0-lectures.md`) : audit du 2026-08-07, grille
  `prompt-audit.md`, guides Opus 5.5 / Sonnet 5.5 / Haiku 5.5, Memory guide,
  Best practices, Model configuration (en entier), Effort, Sub-agents et Coût
  et intelligence (sections utiles, reste écarté avec motif). Chiffres de coût
  de `sources.md` confirmés à la source ; colonne « Lu » mise à jour. Essai de
  `/doctor prompt-audit` fait par Greg sur `claude/skills/code-mentor` (rapport
  brut : `essai-doctor-prompt-audit.md` ; dépouillement : `L0-lectures.md` §13).
- **Réglage de l'effort** (`L1-effort.md`, rédigé à la demande de Greg) : état
  relevé, six recommandations R1 à R6 avec tableau de départage, et un mémo pour
  changer l'effort temporairement (`ultrathink`, `--effort`, touche `s`,
  `/effort auto`). Aucune n'est appliquée.
- **Constats à retenir** : `effortLevel: xhigh` de premier niveau ne s'applique
  à aucun des quatre modèles en service (relevé de Greg du 2026-11-30 : Fable
  5.2 à `high`, Opus 5.5, Sonnet 5.5 et Haiku 5.5 à `medium` ; `L1-effort.md`
  §2), donc R1 est un nettoyage ; l'essai d'outil relève cinq points sur
  `code-mentor`, tous présents lors de l'audit d'août qui n'en avait relevé
  aucun ;
  `/doctor prompt-audit` et `/claude-api prompt-audit` sont un seul audit ; le
  hook `block-dbt.sh` a un faux positif (bloque une commande qui contient le mot
  sans exécuter dbt).

## En cours

- **Audit, phase 1.** L0 : clos. L1 : l'effort est rédigé (`L1-effort.md`),
  verdicts R1 à R6 à rendre ; restent le modèle par défaut
  et les épinglages `model` / `effort` des commands, skills et agents. L2 à L7 :
  non commencés. **Aucune configuration modifiée.**
- `zsh/.zshrc` : une ligne `export LC_MESSAGES=en_US.UTF-8` non commitée depuis le
  09/11, à la main de Greg, hors de tout commit de l'audit.

## Prochaines étapes

1. **Grain d'audit tranché par Greg le 2026-12-03** (`plan.md` D6) : dossier par
   dossier, les deux cibles nommées (Fable 5.2 et Opus 5.5), chaque rapport
   contrôlé. À appliquer dès L2.
2. **Matière versée au lot L3, sans verdict** : les constats C1, C2, C3, S1 et S2
   de `essai-doctor-prompt-audit.md` sur `code-mentor`.
3. **Trancher R1 à R6 un par un** (`L1-effort.md` §4). Verdicts en phase 1,
   application en phase 3. R2 (Fable 5.2 à `high` ou `medium`) se tranche par un
   balayage sur les evals existantes, pas par la documentation.
4. **Finir L1** : modèle par défaut (Fable ou Opus 5.5, `plan.md` §5.2) et
   épinglages, puis L2 à L6 dans l'ordre de `plan.md` §5.2, un rapport par lot.
   Ensuite la hiérarchisation (phase 2), l'application un changement à la fois
   (phase 3) et L7 en clôture.
5. **Avant la phase 3** : trancher la question des liens `~/.claude/CLAUDE.md` et
   `~/.claude/settings.json` vers `~/dotfiles/claude/` (la configuration active
   suit la branche extraite ; `plan.md` §0 bis). Avant de sortir la PR du
   brouillon : `/code-review` sur le diff de la branche.
6. **Prérequis du run de contrôle de l'agent `dbt`** (L4, phase 3) : compte
   Snowflake d'essai neuf, car l'actuel serait hors essai. À faire le moment venu
   seulement ; aucun appel `dbt` d'ici là.
7. **Dans le repo, sur cette branche** : si Greg travaille sur autre chose, repasser
   d'abord sur `main` (`git switch main`) ; un `/progress` fait sur `main` entrerait
   en conflit avec celui-ci à la fusion.
8. **Chantier mods** (en suspens, aucun code écrit ; prérequis : autonomie
   TypeScript de Greg, autoformation) : spec v0 et déclencheurs dans
   `tasks/mods-2026-10/synthese.md` §7-8 ; à la reprise, branche
   `feat/context-ledger-mod` puis `/coach-pedagogique`.
9. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh` (purge des
   trois liens morts), `~/.zshrc.local` (mode 600) avec
   `export TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
   actuelle, jamais via le chat.
10. **Petits restes `~/explain`** : `origine` de `concepts/shell/env-et-shebang.md` ;
    `/progress` à lancer dans `~/explain` (son `progress.md` date du 2026-10-04) ;
    lien mort `cloud-run-job-command-passing.md` (écrire la fiche ou retirer les
    mentions).
11. **`datatalent`, hors périmètre** : son `CLAUDE.md` local non versionné décrit
    encore l'ancienne doctrine `~/explain/` (projet clos) ; à purger ou laisser
    mourir.
12. **Points tech-watch** (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) : dates sans
    année, égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
    budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au seuil.
13. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
    échéance du 2026-11-08 passée, vérification facultative non faite.
14. **Cycle `/insights` du 2026-12-26** et items dormants : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). L'audit compte comme
    chantier méta dans le ratio de ce cycle.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-11-29 au 2026-11-30. Détail dans
  `tasks/model-evolution-2026-11/plan.md` §0 et §0 bis.
  - **Greg** : D1 périmètre A (dotfiles seuls ; la skill `claude-md` couvre les
    CLAUDE.md de projets) ; D2 modèle cible A (modèle lecteur) ; D3 grille A
    (cinq colonnes + règle par défaut) ; D4 découpage A (trois phases, L0 à L7) ;
    D5 lectures A. Branche dédiée soumise à PR, PR en brouillon dès maintenant.
    Consigne Snowflake (compte d'essai neuf, le moment venu seulement).
  - **Claude, signalées** : pas de mode plan du harness (le livrable est un fichier
    du repo, que ce mode interdit d'écrire) ; L1 avant la prose, ses verdicts en
    phase 1 et leur application en phase 3 ; `docs/methodology/` non audité avec la
    grille de prompts, seulement resynchronisé par L7 ; `plugin.json` hors audit ;
    R2 renvoyée à une mesure plutôt que tranchée par la documentation.
  - **Claude, erreur corrigée** : le plan et `sources.md` §3.5 présentaient deux
    outils d'audit ; ce n'en est qu'un (`/doctor prompt-audit` passe par
    `/claude-api`).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-11-29 14:49
Session : 3842b1e2-8978-4d71-82bf-06944021e2d5 (ouverte le 2026-10-30, reprise le 2026-11-29)

## Tâches complétées

- **Revue de l'article Anthropic « When to fold subagents into your main agent
  loop » (2026-10-22)**, le 30/10 : aucun impact sur la configuration (les
  agents `dbt` et `tech-watch` entrent dans les cas légitimes) ; **R1 amendé
  « fold-first »** dans `~/claude-audit-notes/adoption-roadmap.md` (§3.B et §6)
  et dans la mémoire `project_aidd_framework_review`.
- **Cycle /insights du 2026-11-26 exécuté le 29/11, clos, issue #8 fermée.**
  Détail dans `tasks/insights-actions.md` (fiches et « Ordre du jour
  reconduit », bullet « Cycle 2026-11-26, fait le 29/11 ») :
  - fiche `attribution-setting` **validée** (158 commits sur 6 dépôts, zéro
    trailer, zéro mention dans 24 facets) ;
  - **action unique C3 resserrée** : règle « User's last message first » en
    tête de `## Response Style` du CLAUDE.md global, fiche
    `user-message-first`, revue le 2026-12-26 ;
  - leçon « forme > prohibition » non reversée (zéro leçon Go), déclencheur
    élargi à toute leçon `/teach`, dernière reconduction ;
  - ratio méta/produit **1 %** des tokens de sortie (46 % au cycle précédent) ;
  - `TODO.md` : hook `/clear` clos par renvoi à la synthèse mods ; skill `/pr`
    et audit « mettre de l'ordre » clos, chacun avec déclencheur de
    réouverture ; `dmi: true` sur les commands rituelles rejeté ; S10 effort
    clos.
- **Réglages commités** (`e973a00`) : effort `high` sur Fable 5.2, clé
  `attribution` en forme objet, `skipWorkflowUsageWarning`.
- **Quatre commits poussés** sur `main` : `124411e` (checkpoint du 30/10, resté
  local un mois), `0088721` (action insights, `Closes #8`), `e973a00`,
  `369c18d` (fin de cycle).
- **Dossier de sources « évolution des modèles et workflow »** :
  `tasks/model-evolution-2026-11/sources.md` — 18 documents officiels Anthropic
  recensés sur deux axes (prompting des modèles actuels ; choix du modèle et de
  l'effort), niveau de lecture marqué par source, 8 points d'accroche factuels
  sans verdict, contradictions entre sources listées.
- Mémoire : `feedback_insights_protocol` commence désormais par la lecture du
  corps de l'issue de rappel.

## En cours

- **Chantier « audit du workflow » ouvert, aucune modification faite.** But
  fixé par Greg : audit méticuleux et exhaustif pour aligner la pratique sur
  les best practices Anthropic. Matière première : `sources.md` ci-dessus.
  Chantier méta : il comptera dans le ratio du cycle du 26/12.
- Chantier mods toujours en suspens, aucun code écrit (prérequis : autonomie
  TypeScript de Greg, autoformation). Spec v0 et déclencheurs dans
  `tasks/mods-2026-10/synthese.md` §7-8.
- `zsh/.zshrc` : une ligne `export LC_MESSAGES=en_US.UTF-8` non commitée
  depuis le 09/11, à la main de Greg.

## Prochaines étapes

1. **Audit du workflow — commencer par un mode plan.** La tâche est
   d'envergure (CLAUDE.md global, 8 skills, 7 commands, 2 agents, 5 hooks,
   `settings.json`, 15 mémoires, `tasks/lessons-inbox.md`,
   `docs/methodology/`) : pas de modification avant un plan écrit et validé.
   Livrable du mode plan : **`tasks/model-evolution-2026-11/plan.md`**,
   consigné et reprenable sur plusieurs sessions, qui fixe :
   - le **périmètre** (dotfiles seuls, ou aussi les CLAUDE.md de projets et la
     mémoire des autres projets) et le **modèle cible** de l'audit ;
   - l'**inventaire** de la surface, fichier par fichier, avec un statut
     (à auditer / audité / modifié / laissé tel quel) ;
   - la **méthode** : grille de `shared/prompt-audit.md` (skill `claude-api`),
     constats au format localisation / texte cité / pattern / raison /
     confiance ; rapport d'audit séparé du diff proposé ; un retrait est une
     hypothèse, testée sur les evals existants avant d'être gardée ;
   - le **découpage en lots** (par exemple : réglages et modèles épinglés ;
     CLAUDE.md global ; commands et skills ; agents ; mémoire et inbox ;
     prose vers hook), un critère de vérification par lot ;
   - les **sources restant à lire** avant de conclure (pages résumées ou
     tronquées de `sources.md` §2, guides Opus 5.5 / Sonnet 5.5 / Haiku 5.5,
     memory guide, sub-agents).
2. **Hiérarchiser les modifications avant d'en appliquer une seule.** Les plus
   impactantes d'abord. Quand le compromis n'est pas évident, tableau de
   départage soumis à Greg, grille du cycle /insights (Impact / Coût / Risque
   de régression, 1-3, sans score composite) augmentée de deux colonnes :
   **Preuve** (documenté et mesuré par Anthropic / documenté / heuristique)
   et **Vérifiable par** (eval existante, commande, ou rien). Verdicts un
   point par tour.
3. **Points d'accroche déjà relevés**, à instruire dans l'audit
   (`sources.md` §5) : effort global `xhigh` contre défaut `medium` ; Fable
   par défaut contre Opus 5.5 recommandé comme point de départ ; modèles
   épinglés sans effort fixé ; mentions d'historique dans le CLAUDE.md
   global ; procédures d'interview longues ; règles en prose candidates à un
   hook. Deux outils non testés : `/claude-api prompt-audit` et
   `/doctor prompt-audit`.
4. **Chantier mods, à la reprise** (quand Greg se déclare prêt en
   TypeScript) : branche `feat/context-ledger-mod`, puis `/coach-pedagogique`
   avec le registre de contexte comme artefact ; premier tour sur l'objectif
   d'apprentissage (modèle événements / `$` / `next` / pinned / fail-open) et
   le calibrage du scaffolding. L'étape 1-2 du coach produit
   `tasks/mods-2026-10/plan.md` (paliers M0–M6, un critère par palier)
   **avant** tout fichier dans `claude/mods/` ; décisions à y prendre :
   mécanisme de chargement (dossier de skills auto-chargé,
   `CLAUDE_CODE_PLUGIN_DIRS`, marketplace dossier — candidat ADR si 4ᵉ famille
   dans `install.sh` / README), emplacement du script d'analyse, chemin du
   JSONL. Dev loop : `claude --plugin-dir ~/dotfiles/claude/mods/context-ledger`.
   Rituel : `claude plugin test` + un run réel vérifié contre le JSONL ;
   `/code-review` avant PR ; famille `**Mods**` dans les deux README ;
   `validate` + `tsc` à chaque bump de Claude Code. Second mod ensuite :
   rédaction des secrets dans les résultats d'outils (synthèse §5).
5. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh`
   (purge des trois liens morts), `~/.zshrc.local` (mode 600) avec
   `export TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
   actuelle — jamais via le chat ni `gcloud … describe`. Le pull apporte la
   règle `user-message-first` et les réglages du 29/11.
6. **Petits restes `~/explain`** (sans urgence) : `origine` de
   `concepts/shell/env-et-shebang.md` ; `/progress` à lancer dans `~/explain`
   (son `progress.md` date du 2026-10-04) ; lien mort
   `cloud-run-job-command-passing.md` (écrire la fiche ou retirer les
   mentions).
7. **`datatalent`, hors périmètre** : `CLAUDE.md` local non versionné encore
   aligné sur l'ancienne doctrine `~/explain/` (l. 54, 129, 168-204, 228,
   266-267) — à purger ou laisser mourir (projet clos).
8. Points tech-watch pour Greg (`tasks/tech-watch-2026-10/plan.md` §5
   Phase 4) : dates sans année, égalités sans signal d'engagement,
   `Owner domains` sans propriétaire ; budget de 10 pages à mesurer sur deux
   ou trois sujets avant de toucher au seuil.
9. Purge des logs fuités (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
   échéance du 2026-11-08 passée ; vérification facultative non faite.
10. Cycle `/insights` du 2026-12-26 et items dormants : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-10-30 au 2026-11-29 :
  - **Greg** : R1 amendé « fold-first » (30/10).
  - **Greg** (cycle insights, un point par tour) : `attribution-setting`
    validée ; C3 retenue comme action unique ; leçon « forme > prohibition »
    reconduite une dernière fois ; ligne de ratio ajoutée ; hook `/clear`,
    skill `/pr` et audit workflow clos ; `dmi: true` rejeté ; S10 clos et
    réglages commités ; push après la fin de l'ordre du jour.
  - **Greg** : prochain chantier = audit du workflow, mode plan d'abord,
    modifications hiérarchisées, tableau de départage quand le compromis
    n'est pas évident.
  - **Claude, signalées** : C3 resserrée de quatre règles à une seule,
    prescrite comme forme ; déclencheur de la leçon élargi à toute leçon
    `/teach` ; grille de départage de l'audit augmentée des colonnes Preuve
    et Vérifiable par (proposition, à confirmer dans le plan).
  - **Claude, erreurs corrigées** : cycle entamé sans lire le corps de
    l'issue #8 (mémoire du protocole amendée) ; premier décompte des commits
    à 70, corrigé à 158 (dépôts sous `~/Documents/de/` omis).

## Blocages

- Aucun.
