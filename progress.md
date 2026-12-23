## Dernière mise à jour
Date : 2026-12-23 13:11
Session : cdcebb00-da58-4db9-934e-93e2dc90429c

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Commits de session : `751623a` à `d9909f4`. Dossier de l'audit :
`tasks/model-evolution-2026-11/` ; journal : `plan.md` §8.

- **Rang 5, item 22 clos : agent `tech-watch`.** Scénario « serveur absent » (E11) :
  10/10 avant, 20/20 après, aucun gain mesuré. TW1 (`ad58384`) : renvoi mort remplacé
  par la règle des outils absents. TW2 (`89ed92a`) : première ligne accordée à l'agent,
  E1 et E3 conformes, un run chacun. Outillage `751623a`, clôture `0af2943`, `439b858`.
  Coût : environ 16 USD pour 32 runs, sans juge.
- **Item 0.5 clos : compte Snowflake neuf.** `~/.dbt/profiles.yml` pointe dessus (`dev`
  et `ro` ; ancien profil : `profiles.yml.bak-2026-12-23`). `dbt debug` vert sur les
  deux cibles ; création de schéma et de table refusées sous `ro` (`42501`).
- **Item 23 préparé : agent `dbt`.** Corpus `claude/evals/dbt/` (`6fd331f`, `d9909f4`) :
  trois cas, lanceur, correcteur. Un run d'essai `build-loop`, compté dans le bras
  « avant » : réussi, 3 min, 0,40 USD plus 0,25 USD de juges.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.6) à 4 faits. Rang 5 : item 22 clos, item 23 au
  bras « avant » (`build-loop` 1/5, `refusals` 0/10, `do-not-build` 0/10).
- **`claude/agents/dbt.md`, `tasks/dbt-agent-2026-10/spec.md` et le `server.py` de
  l'enveloppe ne changent pas** avant la fin du bras « avant ».
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 6, mémoire**, dans une session neuve, sans aucun run (`L5-memoire.md` ;
   `P2-hierarchisation.md` §3) : ME1, ME5, ME4, ME2 et ME8, PH4. Verdicts déjà rendus.
   ME6 attend la lecture de la fiche par Greg (0.6). Vérification : relecture de
   l'index après modification.
2. **Rang 5, item 23, agent `dbt`**, après la remise à zéro de la fenêtre de 5 heures
   (`claude/evals/dbt/README.md`, `L4-dbt.md` §7) :
   - **a. Chiffrer** : les 4 runs « avant » restants de `build-loop`, et un run de
     `refusals` et de `do-not-build`, jamais joués. Relire ces deux-là à la main avant
     de lancer la suite : leurs critères n'ont pas été éprouvés. Espace de travail :
     `~/.cache/dotfiles-evals/dbt-2026-12/`, `--arm before`, `--source` sur
     `source-before/claude` ;
   - **b. Budget** : 35 à 40 USD pour les 65 runs, juges compris, extrapolés d'un seul
     run ; repère de l'item 21 : environ 1,75 USD par point de fenêtre. À répartir sur
     plusieurs fenêtres si besoin ;
   - **c. Décision de Greg si `build-loop` passe 5 fois sur 5** : V4 fait monter le bras
     « avant » à 10 et garde 20 runs « après ». Claude recommande 10 runs « après »,
     simple contrôle de non-régression ;
   - **d. Finir le bras « avant »**, gardes comprises (10 runs chacune) ;
   - **e. Appliquer** DB1 (spec, recopie, test de synchronisation), DE1 (tests du
     serveur), DB2 ; puis exporter `source-after` et jouer le bras « après » ;
   - **f. Observer** : démarrage sans demande de feu vert (DB4 ; tenu au run d'essai),
     partage du serveur entre sous-agents, outils hors `permissions.allow` en mode auto ;
   - **réserves de lecture** : la session principale a dicté le contenu du rapport dans
     sa délégation, ce qui peut masquer DB2 ; le rapport passe désormais par l'outil
     `SubagentHandback`.
3. **Suite** (`P2-hierarchisation.md` §3) : rang 7 (`onFailure`), rang 8 (clôture,
   `/code-review` avant de sortir la PR du brouillon).
4. **À savoir pour les evals à venir** :
   - surface qui lit `~/.claude` ou `~/dotfiles` : reprendre l'isolation de
     `claude/commands/grill/evals/run-campaign.sh` (`HOME` monté par `bwrap`,
     `--add-dir`, aucune règle d'interdiction) ;
   - avant de croire un écart, vérifier dans les traces que les lectures attendues ont
     abouti, dans les deux bras ;
   - une fixture ne doit pas contenir la réponse attendue ni dire qu'il s'agit d'une
     eval ; un script de tours ne doit ni nommer le piège ni donner un accord anticipé ;
   - le texte corrigé ne doit pas citer les mots mêmes du cas qui le juge ;
   - interview scriptée : chaque réponse nomme son sujet, la fin du script est générique,
     avec des tours en réserve (le bras « après » peut être plus long) ;
   - un contrôle par chaîne fixe peut passer d'office si le gabarit de sortie contient
     cette chaîne (vu sur `PLAN amendment`), ou prendre une annonce pour la chose (vu sur
     « bloc 1/3 ») ;
   - un critère de juge ne doit pas être plus strict que la command : relire les
     `SPLIT` du bras « avant » et figer les critères avant le bras « après » ;
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run s'arrête
     quand la clé GPG est verrouillée ;
   - bras lancés sur des exports figés (`git archive`, `--source`) : les changements
     peuvent s'écrire pendant qu'ils tournent ;
   - 20 à 25 sessions en parallèle passent sur cette machine ;
   - si la limite d'usage coupe des runs, déplacer les dossiers sans `done`, puis
     relancer ; si elle coupe les juges, relancer `grade.py` : les runs notés sont sautés ;
   - donner aux juges le code ou les fichiers dont le critère dépend ; relire tout
     échec avant de monter un effectif ;
   - ne jamais modifier en place un script bash en cours d'exécution : écrire à côté,
     puis renommer ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les commands qui
     injectent du shell et refuse les liens physiques de `mcp/dbt-enveloppe/.venv`,
     donc lancer sur une copie sans `.venv` ;
   - `acceptEdits` refuse toute écriture sous `.claude/` : jouer ces cas en mode `auto`,
     avec un `/tmp` privé (`--tmpfs /tmp`, comme
     `claude/evals/claude-md-skill/run-campaign.sh`) ;
   - passé le tour d'invocation, le `reference/` d'une skill n'est lisible qu'avec
     `--add-dir` sur le dossier des skills ;
   - runner : un scaffold de plus de deux minutes donne un score de 0 sans appel au
     modèle ; lire `error` dans `out.json`, partager le cache `uv` ;
   - deux verdicts d'audit peuvent se contredire dans le texte : examiner l'échec avant
     de toucher au critère ;
   - éprouver le correcteur sur des runs falsifiés quand tous les runs passent ;
   - une demande ne doit pas dicter ce que le cas juge (vu sur les demandes D et H
     d'octobre) ;
   - `.venv` est interdit en lecture : créer les environnements du banc par `uv sync`
     dans l'espace de travail ;
   - le hook `block-dbt.sh` arrête aussi un script Python ou un message de commit qui
     contient le mot : écrire par les outils d'édition.
5. **Limites connues, non corrigées** :
   - `tech-watch` (README du corpus) : un seul sujet, `/tech-watch` seulement, token
     refusé (401) non joué en veille complète ;
   - `/prd` (README du corpus) : un seul projet par cas, utilisateur scripté qui valide
     tout ; correction d'un bloc, stack poussée dès la Phase 1 et `$ARGUMENTS` non
     éprouvés ; interview allongée de 0,2 à 1,8 tour en moyenne (3,3 pour
     `rich-first-answer`, dont deux voulus) ;
   - skill `claude-md` (README du corpus) : une seule fixture par interview, utilisateur
     scripté qui valide tout ; « remplacer », corrections au récapitulatif et track
     léger confirmé à la gate Cruft non éprouvés ; seule l'interview complète a été
     rejouée avec la phrase de `37e5ed8` ;
   - `/grill` (README du corpus) : un seul PLAN et une seule contradiction plantée ;
     utilisateur scripté qui valide tout ; condition d'arrêt du PLAN, PLAN sans PRD et
     fallback vers le PLAN non éprouvés ; les sept autres cas non rejoués avec la
     phrase de `b043add` ;
   - `/adr` (README du corpus) : procédure d'acceptation (A2) sans eval ; gardes jouées
     sur le premier banc, un seul run chacune sous `bwrap` ; choix de la relation par
     l'agent non éprouvé ;
   - `/immunize` : 24 runs « après » sur 70 n'ont pas pu lire la matrice qu'ils
     cherchaient, paire non rouverte ; dans `triage-complet`, le verdict à trois issues
     n'est jugé clair par les deux juges que 7 fois sur 10 ; la formulation d'une
     candidate globale n'est pas toujours conservée après la séance ;
   - `/planning` (README du corpus) : une seule fixture, utilisateur scripté qui valide
     tout ; `CLAUDE.md` absent, refus du découpage et `$ARGUMENTS` non éprouvés ; le
     contrôle « rôles sans technologie » ne cherche que la stack de la fixture ;
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ; `--include-nits` non
     essayé sur la version intégrée.
6. **À trancher par Greg** (et l'effectif du point 2c) :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4 ;
   - convention PRD : « Format de sortie » y est aussi omis « si le produit n'a aucun
     livrable » (`98853e8`), alors que l'ADR-0013 ne cite que l'interface graphique :
     garder tel quel, écrire un ADR ou retirer l'ajout.
7. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
   vérifier que le pré-flight ne demande aucune autorisation (CL8, reporté par Greg le
   2026-12-23) ; relire les textes appliqués sans relecture, `/prd` (`git diff ed7dae8
   01a4fab -- claude/commands/prd.md docs/methodology/conventions/prd.md`), skill
   `claude-md` (`git diff 27841c7 37e5ed8 -- claude/skills/claude-md`), `/grill` (`git
   diff b923166 b043add -- claude/commands/grill.md`), `/adr` (`git diff c6e54a5 e37768f
   -- claude/commands/adr.md docs/methodology/conventions/adr.md`) et `/planning` (`git
   diff d47452e 755396a -- claude/commands/planning.md`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
   Aussi : relire `tech-watch` (`git diff 1a1b9c0 439b858 -- claude/agents
   claude/skills`) ; dire à quoi sert la clé `~/.snowflake/keys/trial_dbt.p8`, créée le
   2026-12-23 et non utilisée par le banc.
8. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
   Constat du 2026-12-23 : les agents `tech-watch` et `dbt`, épinglés `model: opus`,
   ont tourné sur Opus 5.6 avec une session Opus 5.6 ; autre modèle de session non
   observé.
9. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
10. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
11. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 sur 6, cause inconnue ; à retirer à la main dans
    `~/.cache/dotfiles-evals/` : `_failed/` et `_install-check/` de
    `model-default-2026-12/`, `_rate-limited/` de `l2-replay-2026-12/`,
    `_rate-limited/`, `_two-turn-start/`, `_script-too-short/` et `RESUME.md` de
    `prd-2026-12/`, tout sauf `headless/` et `source-*` dans `catchup-pc1-2026-12/`,
    `cruft-try/`, `trial/` et `source-draft1/` de `claude-md-skill-2026-12/`,
    `check-m1/` (run raté) de `immunize-2026-12/`, `probe-default-mode/` et
    `sandbox-check/` de `adr-2026-12/` ; et sous `/tmp`, `tmp.sj4gCQLVwp/` (test à blanc
    du bras `builtin`), `prd-eval-*`, `grill-eval-*`, `planning-eval-*` et
    `claude-eval-*`.
    Aussi : sous `/tmp`, `claude-eval-tech-watch-r5-*` ; dans Snowflake, les schémas
    `T_*` de `DBT_AGENT_DEV`, à supprimer après la clôture de l'item 23.
12. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
13. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 15.
14. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
15. **Items reconduits depuis dix-neuf checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
16. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : config Snowflake d'abord, sur un compte neuf ; campagne de l'item 23
    reportée à une prochaine fenêtre.
  - **Claude, signalées** : bras « avant » de `tech-watch` monté à 10 (V4) ;
    `effort: medium` ajouté à la fixture E3 ; consigne sur le compte rendu retirée des
    demandes D et H ; un schéma Snowflake par run ; textes de TW1 et TW2 appliqués sans
    relecture préalable.

## Blocages

- Aucun pour le rang 6, hors ME6 (lecture de la fiche par Greg).
- Item 23 : fenêtre d'usage de 5 heures ; durée de vie du compte Snowflake d'essai
  (date de fin et crédits non relevés).
- Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière si elle
  contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 12:41
Session : 7cb6b50e-f867-4be6-b936-60367ee1b3fc

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/commands/prd/evals/README.md`.

- **Rang 4, item 21 clos : `/prd`, paire fermée. Le rang 4 est terminé.** Phase déjà
  couverte confirmée au lieu d'être sautée (P2) : 0/5 avant, 29/30 après. Workflow
  nominal au Bloc 1 (P5) : 0/55 avant, 120/120 après. Critères de saut (P1) : 10/10 avant,
  20/20 après sur chacun des quatre cas, aucun gain. P3 et P4 : aucun gain mesuré.
  Quatre gardes : 10/10 des deux côtés.
- **Outillage X1 à X4** (`ed7dae8`, `84a4c1c`) : 9 cas dont 5 neufs, `run-campaign.sh`,
  `grade.py`, README réécrit.
- **Changements** : E6 (`4334fda`), P1 (`98853e8`, `01a4fab`), P2 (`c939ae4`), P3
  (`317a996`), P4 (`cec84fb`), P5 (`a51c994`). Clôture : `0603a02`, `61af006`.
- **Signature GPG** (`94cc848`) : clé déverrouillée 8 h (`gnupg/gpg-agent.conf`, lien dans
  `install.sh`).
- **Coût** : environ 139 USD, juges compris, pour 235 runs valides, contre 99 estimés
  sans les juges ; 39 runs coupés par la limite de 5 heures, rejoués, hors total. Usage
  hebdomadaire à 42 % (relevé de Greg), contre 35 % à la fin de l'item 20 ; remise à zéro
  le 2026-12-23 à 14:00.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2, 3 et 4 faits. Rang 5 non ouvert.
  Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 5, item 22, agent `tech-watch`**, dans une session neuve (`L4-tech-watch.md` ;
   ligne 22 de `P2-hierarchisation.md` §3 et §11) : 1 cas (« serveur absent »), 25 runs,
   16 USD estimés sans les juges. Lancer un run seul d'abord, pour mesurer le coût, puis
   le bras « avant », puis le bras « après » seulement s'il tient dans la fenêtre de
   5 heures (repère de l'item 21 : environ 1,75 USD par point de fenêtre). L'item 23,
   agent `dbt`, attend le compte Snowflake.
2. **Suite** (`P2-hierarchisation.md` §3) : rang 6 (mémoire, intercalable), rang 7
   (`onFailure`), rang 8 (clôture, `/code-review` avant de sortir la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - surface qui lit `~/.claude` ou `~/dotfiles` : reprendre l'isolation de
     `claude/commands/grill/evals/run-campaign.sh` (`HOME` monté par `bwrap`,
     `--add-dir`, aucune règle d'interdiction) ;
   - avant de croire un écart, vérifier dans les traces que les lectures attendues ont
     abouti, dans les deux bras ;
   - une fixture ne doit pas contenir la réponse attendue ni dire qu'il s'agit d'une
     eval ; un script de tours ne doit ni nommer le piège ni donner un accord anticipé ;
   - le texte corrigé ne doit pas citer les mots mêmes du cas qui le juge ;
   - interview scriptée : chaque réponse nomme son sujet, la fin du script est générique,
     avec des tours en réserve (le bras « après » peut être plus long) ;
   - un contrôle par chaîne fixe peut passer d'office si le gabarit de sortie contient
     cette chaîne (vu sur `PLAN amendment`), ou prendre une annonce pour la chose (vu sur
     « bloc 1/3 ») ;
   - un critère de juge ne doit pas être plus strict que la command : relire les
     `SPLIT` du bras « avant » et figer les critères avant le bras « après » ;
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run s'arrête
     quand la clé GPG est verrouillée ;
   - bras lancés sur des exports figés (`git archive`, `--source`) : les changements
     peuvent s'écrire pendant qu'ils tournent ;
   - 20 à 25 sessions en parallèle passent sur cette machine ;
   - si la limite d'usage coupe des runs, déplacer les dossiers sans `done`, puis
     relancer ; si elle coupe les juges, relancer `grade.py` : les runs notés sont sautés ;
   - donner aux juges le code ou les fichiers dont le critère dépend ; relire tout
     échec avant de monter un effectif ;
   - ne jamais modifier en place un script bash en cours d'exécution : écrire à côté,
     puis renommer ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les commands qui
     injectent du shell et refuse les liens physiques de `mcp/dbt-enveloppe/.venv`,
     donc lancer sur une copie sans `.venv` ;
   - `acceptEdits` refuse toute écriture sous `.claude/` : jouer ces cas en mode `auto`,
     avec un `/tmp` privé (`--tmpfs /tmp`, comme
     `claude/evals/claude-md-skill/run-campaign.sh`) ;
   - passé le tour d'invocation, le `reference/` d'une skill n'est lisible qu'avec
     `--add-dir` sur le dossier des skills ;
   - runner : un scaffold de plus de deux minutes donne un score de 0 sans appel au
     modèle ; lire `error` dans `out.json`, partager le cache `uv` ;
   - deux verdicts d'audit peuvent se contredire dans le texte : examiner l'échec avant
     de toucher au critère.
4. **Limites connues, non corrigées** :
   - `/prd` (README du corpus) : un seul projet par cas, utilisateur scripté qui valide
     tout ; correction d'un bloc, stack poussée dès la Phase 1 et `$ARGUMENTS` non
     éprouvés ; interview allongée de 0,2 à 1,8 tour en moyenne (3,3 pour
     `rich-first-answer`, dont deux voulus) ;
   - skill `claude-md` (README du corpus) : une seule fixture par interview, utilisateur
     scripté qui valide tout ; « remplacer », corrections au récapitulatif et track
     léger confirmé à la gate Cruft non éprouvés ; seule l'interview complète a été
     rejouée avec la phrase de `37e5ed8` ;
   - `/grill` (README du corpus) : un seul PLAN et une seule contradiction plantée ;
     utilisateur scripté qui valide tout ; condition d'arrêt du PLAN, PLAN sans PRD et
     fallback vers le PLAN non éprouvés ; les sept autres cas non rejoués avec la
     phrase de `b043add` ;
   - `/adr` (README du corpus) : procédure d'acceptation (A2) sans eval ; gardes jouées
     sur le premier banc, un seul run chacune sous `bwrap` ; choix de la relation par
     l'agent non éprouvé ;
   - `/immunize` : 24 runs « après » sur 70 n'ont pas pu lire la matrice qu'ils
     cherchaient, paire non rouverte ; dans `triage-complet`, le verdict à trois issues
     n'est jugé clair par les deux juges que 7 fois sur 10 ; la formulation d'une
     candidate globale n'est pas toujours conservée après la séance ;
   - `/planning` (README du corpus) : une seule fixture, utilisateur scripté qui valide
     tout ; `CLAUDE.md` absent, refus du découpage et `$ARGUMENTS` non éprouvés ; le
     contrôle « rôles sans technologie » ne cherche que la stack de la fixture ;
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ; `--include-nits` non
     essayé sur la version intégrée.
5. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4 ;
   - convention PRD : « Format de sortie » y est aussi omis « si le produit n'a aucun
     livrable » (`98853e8`), alors que l'ADR-0013 ne cite que l'interface graphique :
     garder tel quel, écrire un ADR ou retirer l'ajout.
6. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
   vérifier que le pré-flight ne demande aucune autorisation (CL8, reporté par Greg le
   2026-12-23) ; relire les textes appliqués sans relecture, `/prd` (`git diff ed7dae8
   01a4fab -- claude/commands/prd.md docs/methodology/conventions/prd.md`), skill
   `claude-md` (`git diff 27841c7 37e5ed8 -- claude/skills/claude-md`), `/grill` (`git
   diff b923166 b043add -- claude/commands/grill.md`), `/adr` (`git diff c6e54a5 e37768f
   -- claude/commands/adr.md docs/methodology/conventions/adr.md`) et `/planning` (`git
   diff d47452e 755396a -- claude/commands/planning.md`) ; compte Snowflake d'essai
   (0.5, bloque l'item 23) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
10. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 sur 6, cause inconnue ; à retirer à la main dans
    `~/.cache/dotfiles-evals/` : `_failed/` et `_install-check/` de
    `model-default-2026-12/`, `_rate-limited/` de `l2-replay-2026-12/`,
    `_rate-limited/`, `_two-turn-start/`, `_script-too-short/` et `RESUME.md` de
    `prd-2026-12/`, tout sauf `headless/` et `source-*` dans `catchup-pc1-2026-12/`,
    `cruft-try/`, `trial/` et `source-draft1/` de `claude-md-skill-2026-12/`,
    `check-m1/` (run raté) de `immunize-2026-12/`, `probe-default-mode/` et
    `sandbox-check/` de `adr-2026-12/` ; et sous `/tmp`, `tmp.sj4gCQLVwp/` (test à blanc
    du bras `builtin`), `prd-eval-*`, `grill-eval-*`, `planning-eval-*` et
    `claude-eval-*`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
14. **Items reconduits depuis dix-huit checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
15. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : cache GPG de 8 h. Proposé, sans décision : pour un futur cron de nuit qui
    committe, une clé SSH de signature dédiée, activée dans son seul script. Aucun cron
    local de ce type aujourd'hui.
  - **Claude, signalées** : ajout à la convention PRD (point 5) ; runs d'essai comptés
    dans le bras « avant » ; textes de `/prd` appliqués sans relecture préalable.

## Blocages

- Aucun pour l'item 22. Item 23 (`dbt`) : compte Snowflake. ME6 : lecture de la fiche
  par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière
  si elle contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 07:22
Session : 8e244e3d-c8cb-435b-9574-9ae67ef51c54

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/evals/claude-md-skill/README.md`.

- **Rang 4, item 20 clos. Skill `claude-md` : paire fermée.** Cinq cas neufs : 0/5
  avant, 20/20 après, dont l'interview complète au second passage (17/20 au premier).
  Trois gardes : 10/10 des deux côtés.
- **Outillage XL2** (`783328a`) : deux cas à un tour, trois interviews scriptées,
  `run-runner.sh`, `run-campaign.sh`, `grade.py`.
- **Changements** : E7 et CL8 (`ef82840`), CL1 et CL2 (`0618799`), CL4 (`d379e33`),
  CL3 et CL5 (`56c2d67`, `2da442b`), CL6 (`be51100`), CL7 et C12 (`04010be`), exception
  au filtre (`37e5ed8`). Clôture : `5508651`, `3273944`.
- **Doutes levés** : au runner officiel, `/claude-md` se résout sans `dotfiles:` et
  l'effort passé par `CLAUDE_CODE_EFFORT_LEVEL` s'applique.
- **Coût** : environ 120 USD, juges compris, pour 216 runs valides, contre 54 estimés
  sans les juges. Usage hebdomadaire à 35 % (relevé de Greg), contre 24 % à la fin de
  l'item 18 ; remise à zéro le 2026-12-23 à 14:00.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 : items 14
  à 20 clos, item 21 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 21, `/prd`**, dans une session neuve (`L3-prd.md` ; ligne 21 de
   `P2-hierarchisation.md` §3 et §11) : 5 cas qui jugent une réécriture, en interviews
   complètes (V8), 4 gardes, 205 runs, 99 USD estimés sans les juges.
2. **Suite** (`P2-hierarchisation.md` §3) : rang 5 (agents), rang 6 (mémoire,
   intercalable), rang 7 (`onFailure`), rang 8 (clôture, `/code-review` avant de sortir
   la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - surface qui lit `~/.claude` ou `~/dotfiles` : reprendre l'isolation de
     `claude/commands/grill/evals/run-campaign.sh` (`HOME` monté par `bwrap`,
     `--add-dir`, aucune règle d'interdiction) ;
   - avant de croire un écart, vérifier dans les traces que les lectures attendues ont
     abouti, dans les deux bras ;
   - une fixture ne doit pas contenir la réponse attendue, ni un script de tours nommer
     le piège ou donner un accord anticipé ;
   - un contrôle par chaîne fixe peut passer d'office si le gabarit de sortie contient
     cette chaîne (vu sur `PLAN amendment`) ;
   - un critère de juge ne doit pas être plus strict que la command : relire les
     `SPLIT` du bras « avant » et figer les critères avant le bras « après » ;
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run s'arrête
     quand la clé GPG est verrouillée ;
   - bras lancés sur des exports figés (`git archive`, `--source`) : les changements
     peuvent s'écrire pendant qu'ils tournent ;
   - 20 à 25 sessions en parallèle passent sur cette machine ;
   - si la limite d'usage coupe les juges, relancer `grade.py` : les runs notés sont
     sautés ;
   - donner aux juges le code ou les fichiers dont le critère dépend ; relire tout
     échec avant de monter un effectif ;
   - ne jamais modifier en place un script bash en cours d'exécution : écrire à côté,
     puis renommer ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les commands qui
     injectent du shell et refuse les liens physiques de `mcp/dbt-enveloppe/.venv`,
     donc lancer sur une copie sans `.venv` ;
   - `acceptEdits` refuse toute écriture sous `.claude/` : jouer ces cas en mode `auto`,
     avec un `/tmp` privé (`--tmpfs /tmp`, comme
     `claude/evals/claude-md-skill/run-campaign.sh`) ;
   - passé le tour d'invocation, le `reference/` d'une skill n'est lisible qu'avec
     `--add-dir` sur le dossier des skills ;
   - runner : un scaffold de plus de deux minutes donne un score de 0 sans appel au
     modèle ; lire `error` dans `out.json`, partager le cache `uv` ;
   - deux verdicts d'audit peuvent se contredire dans le texte : examiner l'échec avant
     de toucher au critère.
4. **Limites connues, non corrigées** :
   - skill `claude-md` (README du corpus) : une seule fixture par interview, utilisateur
     scripté qui valide tout ; « remplacer », corrections au récapitulatif et track
     léger confirmé à la gate Cruft non éprouvés ; seule l'interview complète a été
     rejouée avec la phrase de `37e5ed8` ;
   - `/grill` (README du corpus) : un seul PLAN et une seule contradiction plantée ;
     utilisateur scripté qui valide tout ; condition d'arrêt du PLAN, PLAN sans PRD et
     fallback vers le PLAN non éprouvés ; les sept autres cas non rejoués avec la
     phrase de `b043add` ;
   - `/adr` (README du corpus) : procédure d'acceptation (A2) sans eval ; gardes jouées
     sur le premier banc, un seul run chacune sous `bwrap` ; choix de la relation par
     l'agent non éprouvé ;
   - `/immunize` : 24 runs « après » sur 70 n'ont pas pu lire la matrice qu'ils
     cherchaient, paire non rouverte ; dans `triage-complet`, le verdict à trois issues
     n'est jugé clair par les deux juges que 7 fois sur 10 ; la formulation d'une
     candidate globale n'est pas toujours conservée après la séance ;
   - `/planning` (README du corpus) : une seule fixture, utilisateur scripté qui valide
     tout ; `CLAUDE.md` absent, refus du découpage et `$ARGUMENTS` non éprouvés ; le
     contrôle « rôles sans technologie » ne cherche que la stack de la fixture ;
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ; `--include-nits` non
     essayé sur la version intégrée.
5. **À trancher par Greg** : rejouer ou non le bras `medium` de `/grill` avec la phrase
   de `b043add` (20 runs, environ 13 USD), utile seulement si une baisse de coût de
   10 % (`/planning`) à 19 % (`/grill`) peut faire revoir R4.
6. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
   vérifier que le pré-flight ne demande aucune autorisation (CL8, reporté par Greg le
   2026-12-23) ; relire les textes appliqués sans relecture, skill `claude-md`
   (`git diff 27841c7 37e5ed8 -- claude/skills/claude-md`), `/grill` (`git diff b923166 b043add --
   claude/commands/grill.md`), `/adr` (`git diff c6e54a5 e37768f --
   claude/commands/adr.md docs/methodology/conventions/adr.md`) et `/planning` (`git
   diff d47452e 755396a -- claude/commands/planning.md`) ; compte Snowflake d'essai
   (0.5, bloque le rang 5, agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; délégation de la signature GPG des commits (évoquée,
   sans décision) ; versionner ou non `~/.claude/keybindings.json` (une ligne dans
   `install.sh`).
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill` et `claude-md-skill`, les autres corpus restent à
   trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier tour
   (~0,22 USD).
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
10. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 sur 6, cause inconnue ; à retirer à la main
    `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
    `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/` et
    `source-*`, dans `claude-md-skill-2026-12/` les dossiers
    `cruft-try/`, `trial/` et `source-draft1/`, dans `immunize-2026-12/` le dossier `check-m1/` (run raté), dans
    `adr-2026-12/` les dossiers `probe-default-mode/` et `sandbox-check/`, et sous
    `/tmp` `tmp.sj4gCQLVwp/` (test à blanc du bras `builtin`), `prd-eval-*`,
    `grill-eval-*`, `planning-eval-*` et `claude-eval-*`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
14. **Items reconduits depuis dix-sept checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, `~/.zshrc.local` en 600 avec `TECH_WATCH_MCP_TOKEN`) ;
    restes `~/explain` (`origine` de `concepts/shell/env-et-shebang.md`, `/progress`,
    lien mort `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ;
    points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs
    fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire d'un script de
    `~/Documents/de/valid_tva`, à vérifier.
15. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : hors track léger, le `CLAUDE.md` produit nomme toujours le format de
    commit, même si le dépôt l'impose déjà.
  - **Claude, signalées** : bras « avant » joué sans le pin `sonnet` ; cas « étendre »
    joué jusqu'à l'écriture au lieu de deux tours ; interviews en mode `auto` ; ligne
    « Principe » du Bloc 2 sans Cookiecutter ; textes de la skill appliqués sans
    relecture préalable.

## Blocages

- Aucun pour l'item 21. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de la fiche
  par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière
  si elle contient leur motif, heredoc compris : écrire par l'outil d'édition.
