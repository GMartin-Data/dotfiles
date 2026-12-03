## Dernière mise à jour
Date : 2026-11-30 08:31, amendé le 2026-12-03 (relevés de Greg intégrés, L0 clos)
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

1. **Trancher le grain d'audit avant L2** (`L0-lectures.md` §13.5) : dossier par
   dossier plutôt que surface entière, les deux cibles nommées (Fable 5.2 et
   Opus 5.5), chaque rapport contrôlé.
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

---

## Checkpoint précédent — 2026-10-30 14:07
Session : f435921f-3079-4cba-9c2a-90cf46dc08b1

## Tâches complétées

- **Question « /teach TypeScript en dossier annexe ? » instruite** : réponse
  oui au regard d'ADR-0007 (workspace teach = repo dédié hors dotfiles, motif
  `~/learning-<sujet>`, 16 existants) et de la leçon inbox ADR-0008 (un
  `~/learning-typescript` séparé de la branche du mod évite un second
  workspace hybride coaching + teach). Prompt de lancement borné rédigé
  (périmètre « lire `claude-code.d.ts`, écrire `register.ts` », 3 à 5 leçons,
  critère de sortie binaire sur `examples/tool-call.ts`). **Non utilisé** :
  Greg choisit d'apprendre TypeScript par ses propres moyens, hors outillage
  learning. Aucun fichier créé, rien à committer.
- Vérifié au passage : `examples/tool-call.ts` n'existe pas sur disque (skill
  bundled) ; seule copie locale des types :
  `~/.claude/plugins/marketplaces/claude-code-plugins/mods/types/claude-code.d.ts`.

## En cours

- **Chantier mods en suspens**, aucun code écrit. Prérequis déclaré :
  autonomie TypeScript acquise par Greg hors session (autoformation, pas de
  `/teach`). Spec v0 du registre de contexte dans
  `tasks/mods-2026-10/synthese.md` §8 ; déclencheurs de réouverture en §7.

## Prochaines étapes

1. **Reprise du chantier mods, quand Greg se déclare prêt en TypeScript** :
   branche `feat/context-ledger-mod`, puis `/coach-pedagogique` avec le
   registre comme artefact. Premier tour du coach : objectif d'apprentissage
   (modèle événements / `$` / `next` / pinned / fail-open, pas les noms de
   champs) et calibrage du scaffolding, désormais sur une base TS acquise.
   Optionnel avant : 30 min de `code-mentor` sur `examples/tool-call.ts` de la
   skill bundled `plugin-authoring` (à charger via la skill, absent du disque).
2. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6, un critère de vérification par palier) **avant** tout fichier dans
   `claude/mods/`. Décisions à y prendre : mécanisme de chargement définitif
   (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`, marketplace
   dossier — candidat ADR si 4ᵉ famille dans `install.sh` / README),
   emplacement du script d'analyse, chemin du JSONL. Dev loop :
   `claude --plugin-dir ~/dotfiles/claude/mods/context-ledger`.
3. Rituel du chantier mods : `claude plugin test` + un run réel vérifié contre
   le JSONL ; `/code-review` sur le diff avant PR ; checklist multi-fichiers
   (famille `**Mods**` dans les deux README) ; `validate` + `tsc` à chaque
   bump nocturne de Claude Code.
4. **Petits restes `~/explain`** (sans urgence) : renseigner l'`origine` de
   `concepts/shell/env-et-shebang.md` si Greg s'en souvient ; `/progress` à
   lancer dans `~/explain` (son `progress.md` date du 2026-10-04) ; lien mort
   `cloud-run-job-command-passing.md` à trancher (écrire la fiche ou retirer
   les mentions).
5. **`datatalent`, hors périmètre** : son `CLAUDE.md` local (non versionné)
   décrit encore `~/explain/` comme espace propre au projet, avec `journal.md`
   et `rétro-todo.md` à la racine (l. 54, 129, 168-204, 228, 266-267) —
   doctrine périmée depuis le 18/09, à purger ou laisser mourir (projet clos).
6. Second mod, après le premier : rédaction des secrets dans les résultats
   d'outils (incident 2026-10-11), spec dans la synthèse §5.
7. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh`
   (purge des trois liens morts), `~/.zshrc.local` (mode 600) avec `export
   TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
   actuelle — jamais via le chat ni `gcloud … describe`.
8. Points tech-watch pour Greg (`plan.md` §5 Phase 4) : dates sans année,
   égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
   budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au
   seuil.
9. Purge des logs fuités (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
   effective au plus tard le 2026-11-08 ; vérification facultative après.
10. Items dormants et cycle `/insights` du 2026-11-26 : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). Le chantier
    mods compte toujours comme chantier méta ouvert dans le ratio
    méta/produit (46 % au cycle du 26/10), même en suspens.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session 2026-10-30 :
  - **Greg** : TypeScript s'apprend en autonomie, hors `/teach` et hors
    workspace `~/learning-*` ; le chantier mods attend ce prérequis. Motif :
    productivité future, sujet jugé trop large pour un `/teach` court.
  - **Claude, signalée** : si l'autoformation est reprise plus tard via
    `/teach`, le dossier est `~/learning-typescript` (ADR-0007), jamais la
    branche du mod — un second workspace hybride déclencherait la refonte
    d'ADR-0008 (leçon inbox du 2026-10-26).

## Blocages

- Aucun. Le chantier mods est en attente volontaire, pas bloqué.
