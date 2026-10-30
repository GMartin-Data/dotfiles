## Dernière mise à jour
Date : 2026-10-30 14:07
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

---

## Checkpoint précédent — 2026-10-29 12:42
Session : e093589c-f287-4a54-ad93-367c84504061

## Tâches complétées

- **Chantier annexe « métadonnées pour `~/explain` » bouclé de bout en bout**
  (déclenché par un tutoriel Claude.ai « frontmatter typé + index DuckDB »).
  Avis rédigé dans `~/explain/tasks/avis-metadonnees-2026-10-29.md` (mesures :
  54 `.md`, 0 frontmatter, 0 appel Grep/Glob vers `~/explain` en 30 jours ;
  tutoriel jugé sur-dimensionné), puis un point par tour :
  - **A retenue** : frontmatter minimal `origine` / `date` / `verifie`, sans
    index. Backfill de **44/44 fiches** (`date` 44/44, `origine` 43/44 —
    absente sur `concepts/shell/env-et-shebang.md`, source introuvable, champ
    omis plutôt que deviné ; `verifie` sur 8 fiches rejouées).
  - **B armée** : déclencheur nommé dans `~/explain/CLAUDE.md` (≥ 3 commandes
    pour localiser une fiche, question fraîcheur/provenance sans réponse en une
    commande, ou > ~200 fiches). Aucun code d'index.
  - **Racine rangée** : 9 fichiers de pilotage DataTalent → `archive/datatalent/`
    (`git mv`), 33 références absolues + 2 relatives réécrites. Liens cassés : 2
    avant, 2 après (fiche `cloud-run-job-command-passing.md` jamais écrite).
  - `~/explain/CLAUDE.md` créé ; une ligne ajoutée au CLAUDE.md global
    (section Documentary Methodology) ; mémoire `explain-learning-folder`
    (projet sf_airflow) mise à jour.
- **Cinq commits, tous poussés** : `~/explain` `0fa6903`, `ea991ac`, `458df55` ;
  `~/dotfiles` `db8cc87` ; `datatalent` `017f867` via **PR #99 mergée**
  (`main` protégé : mon premier commit direct sur `main` était une erreur,
  rattrapée par branche + PR).
- `CLAUDE.md` local non versionné de `datatalent` : deux pointeurs
  (`decisions-terraform.md`, `roadmap-terraform.md`) corrigés.

## En cours

- Rien d'ouvert sur ce chantier. Chantier mods inchangé : aucun code écrit.

## Prochaines étapes

1. **Branche `feat/context-ledger-mod`**, puis `/coach-pedagogique` avec le
   registre comme artefact. Spec v0 dans `tasks/mods-2026-10/synthese.md` §8.
   Premier tour du coach : objectif d'apprentissage (modèle événements / `$` /
   `next` / pinned / fail-open, pas les noms de champs) et calibrage du
   scaffolding selon l'aisance TypeScript (si bases à acquérir : `/teach` court
   avant). Optionnel avant : 30 min de `code-mentor` sur `examples/tool-call.ts`
   de la skill bundled `plugin-authoring`.
2. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6, un critère de vérification par palier) **avant** tout fichier dans
   `claude/mods/`. Décisions à y prendre : mécanisme de chargement définitif
   (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`, marketplace
   dossier — candidat ADR si 4ᵉ famille dans `install.sh` / README), emplacement
   du script d'analyse, chemin du JSONL. Dev loop : `claude --plugin-dir
   ~/dotfiles/claude/mods/context-ledger`.
3. Rituel du chantier mods : `claude plugin test` + un run réel vérifié contre
   le JSONL ; `/code-review` sur le diff avant PR ; checklist multi-fichiers
   (famille `**Mods**` dans les deux README) ; `validate` + `tsc` à chaque bump
   nocturne de Claude Code.
4. **Petits restes `~/explain`** (sans urgence) : renseigner l'`origine` de
   `env-et-shebang.md` si Greg s'en souvient ; `/progress` à lancer dans
   `~/explain` (son `progress.md` date du 2026-10-04 et ne mentionne rien de
   cette session) ; lien mort `cloud-run-job-command-passing.md` toujours à
   trancher (écrire la fiche ou retirer les mentions).
5. **`datatalent`, hors périmètre** : son `CLAUDE.md` local (non versionné)
   décrit encore `~/explain/` comme espace propre au projet, avec `journal.md`
   et `rétro-todo.md` à la racine (l. 54, 129, 168-204, 228, 266-267) — doctrine
   périmée depuis le rangement du 18/09, à purger ou laisser mourir (projet clos).
6. Second mod, une autre semaine : rédaction des secrets dans les résultats
   d'outils (incident 2026-10-11), spec dans la synthèse §5.
7. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh`
   (purge des trois liens morts), `~/.zshrc.local` (mode 600) avec `export
   TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine actuelle —
   jamais via le chat ni `gcloud … describe`.
8. Points tech-watch pour Greg (`plan.md` §5 Phase 4) : dates sans année,
   égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
   budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au
   seuil.
9. Purge des logs fuités (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
   effective au plus tard le 2026-11-08 ; vérification facultative après.
10. Items dormants et cycle `/insights` du 2026-11-26 : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). Le chantier
    `~/explain` ajoute un chantier méta de plus à compter dans le ratio
    méta/produit (46 % au cycle du 26/10).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — chantier `~/explain` du 2026-10-29. Source :
  `~/explain/tasks/avis-metadonnees-2026-10-29.md` (sections « Décision » et
  « Exécution »).
  - **Greg** : A retenue ; B armée via le CLAUDE.md d'explain uniquement ;
    racine → `archive/datatalent/`.
  - **Claude, signalées** : slugs `origine` = nom du dossier projet sans
    `brief_` (`explain` pour l'étude autonome) ; dates backfillées depuis le
    contexte des fiches puis le journal DataTalent, premier commit en dernier
    recours ; `progress.md` d'explain laissé tel quel (checkpoints datés citant
    les anciens noms) ; règle frontmatter répétée dans le CLAUDE.md global parce
    que celui d'explain n'est pas chargé quand le CWD est un autre repo.
  - **Claude, erreur corrigée** : commit direct sur `main` protégé de
    `datatalent` (aucune exemption déclarée là-bas) → branche + PR #99.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-26 08:57
Session : b905eafa-527b-4718-be1e-80446a0a5fd1

## Tâches complétées

- **Cycle /insights 2026-10-26 fait** (rapport
  `~/.claude/usage-data/report-2026-10-26-075720.html`, 48 sessions
  analysées sur 64, fenêtre 25/09 → 26/10), protocole v3, un point par
  tour :
  - fiche `check-before-delivery` **validée à n = 1** (une seule session
    `/teach` après le fix, Go leçon 0001 du 21/10, ligne `Checked:` présente
    avec 4 corrections, zéro correction utilisateur, leçon non encore
    exercée) ; `/immunize` de « forme > prohibition » reporté au 26/11 ;
  - roadmap hors repo : §6 P4 « archivé, n = 0 », T3 et ligne §3 alignées ;
  - option `candide-*` (~1,7 $) retirée de l'agenda → event-driven ; règle 7
    actée à n = 1 dans le seul README de `claude-md-skill` ;
  - ratio méta/produit : **46 % des tokens de sortie** (vs 28 %), signal muet
    car un chantier méta ouvert à chaque cycle ; condition conservée telle
    quelle ;
  - scoring 3 axes de 10 candidats, règle « une seule action » contestée
    (trois candidats à coût 1) puis confirmée ; **action unique S1** :
    `"attribution": false` dans `claude/settings.json`, test A/B en bac à
    sable concluant (trailer présent sans setting, absent avec ; l'instruction
    injectée bascule à chaud). Fiche `attribution-setting`, revue le
    2026-11-26.
  - Issue #7 fermée.
- **Cinq commits poussés** sur `main` (`131e073` → `fb00606`) : synthèse
  mods et checkpoint du 14/10 jamais poussés, setting d'attribution, cycle
  /insights, leçon inbox ADR-0008 venue de learning-dlt.
- Mémoire : `feedback_no_coauthor` pointe vers le setting ; mémoire roadmap
  et index mis à jour (§6 corrigé).

## En cours

- **Chantier mods ouvert, aucun code écrit** : premier mod = registre de
  contexte (observe-only, JSONL par session + script d'analyse pour
  `/insights`), sous `/coach-pedagogique`. Spec v0 dans
  `tasks/mods-2026-10/synthese.md` §8.
- `tasks/lessons-inbox.md` : une entrée à n = 1 (ADR-0008 ne couvre pas le
  workspace teach en CWD, dérogation learning-dlt), à trier au prochain
  `/immunize`.

## Prochaines étapes

1. **Branche `feat/context-ledger-mod`**, puis `/coach-pedagogique` avec le
   registre comme artefact. Premier tour du coach : objectif d'apprentissage
   (modèle événements / `$` / `next` / pinned / fail-open, pas les noms de
   champs) et calibrage du scaffolding selon l'aisance TypeScript (si bases à
   acquérir : `/teach` court avant). Optionnel avant : 30 min de
   `code-mentor` sur `examples/tool-call.ts` de la skill bundled
   `plugin-authoring`.
2. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6, un critère de vérification par palier) **avant** tout fichier dans
   `claude/mods/`. Décisions à y prendre : mécanisme de chargement définitif
   (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`, marketplace
   dossier — candidat ADR si 4ᵉ famille dans `install.sh` / README),
   emplacement du script d'analyse, chemin du JSONL (à côté de
   `~/.claude/usage-data/session-meta/` ?). Dev loop : `claude --plugin-dir
   ~/dotfiles/claude/mods/context-ledger`, pas le dossier `dev-mods`.
3. Rituel : `claude plugin test` + un run réel vérifié contre le JSONL ;
   `/code-review` sur le diff avant PR ; checklist multi-fichiers (famille
   `**Mods**` à créer dans les deux README) ; `validate` + `tsc` à chaque bump
   nocturne de Claude Code.
4. **Second mod, une autre semaine** : rédaction des secrets dans les
   résultats d'outils (incident 2026-10-11), spec dans la synthèse §5.
5. **Autre machine** : `git pull`, `install.sh` (purge des trois liens morts),
   `~/.zshrc.local` (mode 600) avec `export TECH_WATCH_MCP_TOKEN=…`, valeur
   lue dans un terminal de la machine actuelle — jamais via le chat ni
   `gcloud … describe`. Le setting `attribution: false` y arrive par le pull.
6. **Points tech-watch pour Greg** (`plan.md` §5 Phase 4) : dates sans année,
   égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
   budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au
   seuil.
7. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`)
   : effective au plus tard le 2026-11-08 ; vérification facultative après.
8. Cycle `/insights` du 2026-11-26 : item 1 de l'ordre du jour reconduit dans
   `tasks/insights-actions.md` (revue `attribution-setting`, `/immunize`
   « forme > prohibition » après deux ou trois leçons Go, constat 1 de
   `TODO.md` à fermer par renvoi au déclencheur mods, ratio à remesurer).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — cycle /insights du 2026-10-26 :
  - **Greg** : `check-before-delivery` validée à n = 1 avec réserve,
    `/immunize` reporté au 26/11 ; condition du signal méta/produit laissée
    telle quelle (compte de chantiers par cycle proposé, non retenu).
  - **Greg** : option `candide-*` non dépensée → event-driven ; règle 7 actée
    sans généralisation ; ligne §3 de la roadmap rayée.
  - **Greg** : règle « une seule action » maintenue après contestation ;
    **Claude** : l'amendement « une comportementale + une mécanique
    vérifiable le jour même » formulé, non adopté faute de cas (B1 et D ne
    tenaient pas au scoring : impact surnoté).
  - **Greg** : S1 setting plutôt que hook F1 (supprimer la cause, pas
    intercepter l'effet ; un seul mécanisme par règle). G (`/review-fix`) et
    H (rejeu headless) non retenus : boucle déjà encodée trois fois / chantier
    fermé, coût 3 ; conservés en event-driven avec déclencheur nommé.
  - **Claude, signalée** : facets et session-meta de `~/.claude/usage-data/`
    conservent des sessions de septembre dont les transcripts sont purgés ;
    la revue d'une fiche ne peut s'appuyer que sur les transcripts encore
    présents. Les 16 sessions `dbt-agent-testbed` sont des micro-tests
    (0,02 M tokens) : la lecture en tokens du ratio est la fiable.

## Blocages

- Aucun.
