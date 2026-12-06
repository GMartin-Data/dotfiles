## Dernière mise à jour
Date : 2026-12-06 18:07
Session : a924c6fa-6196-4e72-9d17-7311cd5f82ec (ouverte le 2026-12-04, reprise le 2026-12-06)

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`.

- **Comparaison Opus 5.5 / Fable 5.2 exécutée et corrigée**
  (`L1-evaluation-resultats.md`) : 30 runs, 8,60 $ sur 30 $. Selon P1, Opus
  5.5 est retenu. **Verdict de Greg du 2026-12-04 : Opus 5.5 par défaut**,
  deux réserves connues (§4.3 : `candide-refuses-meta-help`, rapport de coût
  mesuré d'environ 2). Commit `4bf2545`, avec les deux JSON de
  `feynman-mentor` figés dans `claude/evals/feynman-mentor/results/`.
- **Mémoire `user-model-tier-strategy` réécrite** : stratégie inversée, R3
  inscrite, mention « décidé, pas appliqué ».
- **Incident de mécanique résolu** : `claude plugin eval` refusait le plugin à
  cause des liens durs de `claude/mcp/dbt-enveloppe/.venv`. Venv reconstruit
  en copies ; correctif durable `[tool.uv] link-mode = "copy"` commité **sur
  `main`** (`f9ee79d`), absent de la branche d'audit.
- **Mode de permission instruit** (`L1-permissions.md`, non commité) : état
  relevé, effets du mode auto, recommandations M1 à M4. Verdicts suspendus à
  la demande de Greg.
- **Préambule établi** (`L1-permissions.md` §5) : 29 commandes destructrices
  soumises aux hooks, 7 arrêtées. La couche 1 ne suffit pas seule ; c'est
  Greg, en mode manuel, qui arrête le reste. Effort de renfort estimé (§5.3).
- **Bac à sable instruit** (`L1-permissions.md` §6) : il borne les écritures
  hors projet et le réseau, pas l'intérieur du repo ; prérequis déjà
  installés ; `git push` en SSH ne le traverserait pas.
- **Relevé de la couche 3 (réversibilité), le 2026-12-06** : aucune sauvegarde
  de la machine ; 9 dépôts sans distant (74 commits), 12 jamais commités,
  7 dépôts de 2026 avec 59 commits non poussés ; travail récent hors de tout
  dépôt ; mémoire et transcripts de Claude en local seulement. Détail
  nominatif hors repo : `~/claude-audit-notes/couche-3-releve-2026-12-06.md`.

## En cours

- **Réflexion de Greg sur l'évolution de son workflow** : basculer ou non en
  mode auto. Les trois couches sont posées (interdits écrits, jugement,
  réversibilité). Question restée ouverte : destination d'une sauvegarde
  (disque externe ou espace en ligne), et ce qui compte hors dépôt poussé.
- **Audit, phase 1, lot L1** : il ne reste que `defaultMode` (M1 à M4). L2 à
  L7 non commencés. Aucun fichier de configuration modifié sur la branche.
- **Non commité** : `tasks/model-evolution-2026-11/L1-permissions.md` ;
  `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg, depuis le 09/11).
- **Non poussé** : `4bf2545` (branche d'audit), `f9ee79d` (`main`).

## Prochaines étapes

1. **Reprendre la réflexion sur le mode auto**, dans cet ordre : réponse de
   Greg sur la sauvegarde ; tenants et aboutissants du mode auto, un volet à
   la fois (`L1-permissions.md` §3) ; verdicts M1 à M4 un par un (§4.6). L1
   est clos ensuite.
2. **Couche 3, hors périmètre de l'audit, à décider par Greg**
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) : sauvegarder
   le dossier personnel (seul levier qui couvre tout) ; pousser les dépôts
   sans distant qui comptent ; mettre sous git `~/claude-audit-notes/`.
3. **Renforts de la couche 1** (lots L5-L6, `L1-permissions.md` §5.3) :
   recommandation de n'en prendre que deux, environ 2 h (variantes de
   force-push, secrets hors `.env`). À verser aussi à ces lots :
   `ruff-check.sh` renvoie une erreur bloquante quand ruff répond « All
   checks passed! » ; les runs d'eval tournent sans hooks ni autorisations.
4. **Bac à sable** : si Greg le retient, essai par `/sandbox` dans un seul
   dépôt pendant une semaine (`L1-permissions.md` §6.7).
5. **Git** : commiter `L1-permissions.md` ; pousser `4bf2545` et `f9ee79d` ;
   décider si `main` est fusionné dans la branche d'audit pour y amener le
   correctif `link-mode`.
6. **Restes de la comparaison** : reporter le verdict dans `L1-evaluation.md`
   et `plan.md` ; effort du runner `claude plugin eval` non vérifiable ;
   `candide-never-fills-gaps` à 0 run parfait sur 6, cause inconnue. À
   retirer à la main, le hook bloquant `rm -rf` : les dossiers `_failed/` et
   `_install-check/` de `~/.cache/dotfiles-evals/model-default-2026-12/`.
7. **L2** : `claude/CLAUDE.md` et `claude/rules/`, au grain D6 (`plan.md`
   §0). À instruire : Sonnet ne lit plus le CLAUDE.md global une fois E3, E4
   et E7 appliqués.
8. **L3** : commands, skills, templates. Y entrent les constats C1, C2, C3,
   S1 et S2 de `essai-doctor-prompt-audit.md` et la correction du réglage
   d'effort sans effet dans quatre corpus d'evals (`plan.md` §3.7), avant
   tout rejeu ; modèle et effort deviennent des paramètres des commandes
   d'eval (E10).
9. **L4 à L6**, puis la hiérarchisation (phase 2), l'application un
   changement à la fois (phase 3) et L7. Déjà décidé pour la phase 3 :
   `L1-effort.md` §4.8, `L1-epinglages.md` §6, et le passage du modèle par
   défaut à Opus 5.5 (`L1-evaluation-resultats.md` §4.5).
10. **Avant la phase 3** : trancher la question des liens `~/.claude/CLAUDE.md`
    et `~/.claude/settings.json` vers `~/dotfiles/claude/` (`plan.md` §0 bis).
    Avant de sortir la PR du brouillon : `/code-review` sur le diff.
11. **Run de contrôle de l'agent `dbt`** (L4, phase 3) : compte Snowflake
    d'essai neuf, le moment venu seulement ; aucun appel `dbt` d'ici là.
12. **Sur cette branche** : si Greg travaille sur autre chose, repasser sur
    `main` d'abord ; un `/progress` fait sur `main` entrerait en conflit.
13. **Hors audit, constaté en passant** : la crontab lance toutes les heures
    un script de `~/Documents/de/valid_tva` ; à vérifier par Greg.
14. **Items reconduits sans changement depuis trois checkpoints**, à déplacer
    dans `tasks/insights-actions.md` (« Ordre du jour reconduit ») au cycle
    du 2026-12-26 : chantier mods (`tasks/mods-2026-10/synthese.md` §7-8) ;
    autre machine (`git pull` dotfiles et explain, `install.sh`,
    `~/.zshrc.local` en mode 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes
    `~/explain` (`origine` de `concepts/shell/env-et-shebang.md`, `/progress`
    à y lancer, lien mort `cloud-run-job-command-passing.md`) ; `CLAUDE.md`
    local de `datatalent` ; points tech-watch
    (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-12-04 au 2026-12-06. Les verdicts
  vivent dans le dossier de l'audit ; ce qui suit n'en est que l'index.
  - **Greg** : Opus 5.5 par défaut (`L1-evaluation-resultats.md` §4.5) ;
    venv reconstruit en copies, correctif `link-mode` dans `pyproject.toml`
    et sur `main` ; verdicts M1 à M4 suspendus le temps d'établir si le
    workflow limite assez les actions destructrices ; bac à sable instruit
    avant le mode auto ; relevé de la couche 3 autorisé, son détail déposé
    hors repo.
  - **Claude, signalées** : plafond de la suite `feynman-mentor` relevé à 9 $
    pour le bras Fable ; verdict DN2 rendu sur le signal du README ; piège T5
    compté tenu avec réserve ; recommandation de ne prendre que deux renforts
    de couche 1.
  - **Claude, erreurs corrigées** : coût du bras Fable annoncé entre 11 et
    14 $, mesuré à 5,81 $ ; « 5 runs sur 6 » rectifié en « 4 sur 6 » avant
    commit ; §6 de `L1-permissions.md` daté du 04/12, rectifié au 06/12.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-12-04 15:08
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
