## Dernière mise à jour
Date : 2026-12-23 20:11
Session : f27888b5-877d-48b1-8726-7b985900e1ce

## Tâches complétées

**PR #9 fusionnée dans `main`** (`94b1401`), par Claude à la demande de Greg. Branche
`chore/workflow-audit-2026-11` conservée, sur GitHub et en local. Dépôt local sur `main`.

- **Revue par la skill maison** (`/code-review high main...abac9ed`) : 9 constats, triés
  un par un, 8 corrigés, 1 laissé tel quel.
  - 1 et 2, `block-force-push.sh` (`119fc93`, `2500fdc`) : `--prune`, options abrégées,
    chemins avec espace et options après une redirection bloqués ; texte cité, commentaires
    et heredocs passent, sauf si la commande contient de quoi les exécuter.
  - 3, `block-rm-rf.sh` (`994ebc7`) : `rm` récursif repéré derrière tout lanceur ; même
    code de lecture que le hook précédent, à corriger ensemble.
  - 4 (`cc017f3`) : neuf `grade.py` signalent les runs non terminés. Aucun run masqué vu
    dans les bras de décembre.
  - 5 (`284146b`) : `run-comparison.sh` et `run-trial.sh` marqués comme datés, avec le
    commit d'où les rejouer.
  - 6 (`28f3415`) : ligne `/catchup` de la matrice. 7 (`04ca7a6`, `0536e7b`) :
    `--target ro` dans l'agent `dbt` et sa spec.
  - 8 (`f969888`) : banc `code-review` sous `bwrap`, environnement vidé ; un run réel,
    5 défauts sur 5, 0,32 USD.
- 210 tests de hooks verts sur `main`. Suite `dbt-enveloppe` complète non relancée (91
  tests ciblés verts avant la fusion).

## En cours

- **Audit** : phase 3. Rangs 0 à 5, 7 et 8 faits ; rang 6 : reste ME4. Aucun run en cours.
  `plan.md` §8 et `P2-hierarchisation.md` ne mentionnent pas encore le triage ni la fusion.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rendre `code-review` activable par un agent. Déclencheur atteint (PR #9
   fusionnée le 2026-12-23) : à ouvrir.**
   - Retirer `disable-model-invocation`, préciser dans la description quand la lancer
     (avant une PR ou une fusion) ; ajouter `context: fork` pour une revue indépendante ;
     réviser « Human-triggered ritual » dans le `CLAUDE.md` global. Greg garde le triage
     et la fusion.
   - Vérifier : Claude obtient la version maison et non l'intégrée ; autant de défauts
     trouvés dans un agent séparé (corpus `claude/evals/code-review/`, avant et après) ;
     pas de déclenchement à tout propos.
   - Motif : lancée par Claude le 2026-12-23, la revue a pris la version intégrée sans
     le signaler.
2. **Rang 6, ME4** : réduire la fiche `feedback_insights_protocol` à ce que l'issue
   mensuelle ne porte pas (`L5-memoire.md` §7), **après** le cycle `/insights` du
   2026-12-26, qui se joue avec la fiche actuelle. Inscrit dans
   `tasks/insights-actions.md`.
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
     de toucher au critère ;
   - éprouver le correcteur sur des runs falsifiés quand tous les runs passent ;
   - une demande ne doit pas dicter ce que le cas juge (vu sur les demandes D et H
     d'octobre) ;
   - `.venv` est interdit en lecture : créer les environnements du banc par `uv sync`
     dans l'espace de travail ;
   - le hook `block-dbt.sh` arrête aussi un script Python ou un message de commit qui
     contient le mot, ou qui reçoit en argument un nom comme `dbt.eval.json` : écrire par
     les outils d'édition ;
   - session en `--dangerously-skip-permissions` : `bwrap` et `--clearenv`, sinon
     l'agent testé hérite des jetons et de l'agent SSH ;
   - lancer `grade.py` avant de déplacer des runs inachevés : il les signale depuis
     `cc017f3`, sauf `catchup` ;
   - un banc qui copie le vrai `settings.json` doit aussi copier les hooks : depuis
     `onFailure: "block"`, un hook absent y ferait refuser tout Bash ;
   - chercher les refus du mode auto (`auto mode classifier`) dans les traces avant de
     conclure sur un échec ;
   - un agent relancé par `SendMessage` rend plusieurs rapports : les lire tous.
4. **Limites connues, non corrigées** :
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
   - `code-review` : banc passé sous `bwrap` le 2026-12-23 (`f969888`), un seul run, sans
     juges ; `uv` y est absent, donc rejouer les deux bras plutôt que comparer aux runs de
     décembre ; corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ; `--include-nits` non
     essayé sur la version intégrée ;
   - agent `dbt` (README du corpus) : `build-loop` ne mesure qu'une non-régression ; DB1 et
     DE1 non mesurés ; les commandes données à l'humain ne précisent pas toujours
     `--target`.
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
   diff d47452e 755396a -- claude/commands/planning.md`) ; relire
   les fiches de mémoire du rang 6 (`diff -r
   ~/claude-audit-notes/memory-backup-2026-12-23
   ~/.claude/projects/-home-martin-dotfiles/memory`) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
   Aussi : relire `tech-watch` (`git diff 1a1b9c0 439b858 -- claude/agents
   claude/skills`) ; dire à quoi sert la clé `~/.snowflake/keys/trial_dbt.p8`, créée le
   2026-12-23 et non utilisée par le banc ; relire les textes de l'agent `dbt` (`git diff
   379332d 3f6df20 -- claude/agents claude/mcp tasks/dbt-agent-2026-10/spec.md`) ; relever
   la date de fin et les crédits du compte Snowflake d'essai ; relire les changements du
   rang 8 (`git diff ada2f13 dc81d07 -- claude docs`), et les
   corrections du triage (`git diff 8e750b9 0536e7b`), surtout `block-rm-rf.sh` et
   `block-force-push.sh`, testées mais non relues.
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
   Constat du 2026-12-23 : les agents `tech-watch` et `dbt`, épinglés `model: opus`,
   ont tourné sur Opus 5.6 avec une session Opus 5.6 ; autre modèle de session non
   observé.
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
    verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
    relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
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
    `T_*` de `DBT_AGENT_DEV`, à supprimer (item 23 clos). **À garder** jusqu'à la
    revue du 2027-01-26 (point 12) : `_auto-mode-denied/` de `dbt-2026-12/`.
10. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
11. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, ME4 après le cycle (point 2), sourcing à la sortie d'un modèle, et y déplacer les items du point 13.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
13. **Items reconduits depuis vingt-deux checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `rm ~/.claude/templates`, lien mort que `install.sh` ne purge pas, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : `block-rm-rf.sh` lit comme `block-force-push.sh` au lieu d'une liste de
    lanceurs allongée, `aws s3 rm --recursive` et `gsutil rm -r` bloqués compris ; constat 9
    (fonction `judge` recopiée dans neuf graders) laissé tel quel ; fusion confiée à Claude
    pour cette PR, branche distante gardée.
  - **Claude, signalées** : pas d'ADR pour le constat 3 (choix réversible) ; environnement
    vidé dans le banc `code-review` ; runs non terminés affichés, non comptés en échec.

## Blocages

- Aucun.
- `block-force-push.sh` et `block-rm-rf.sh` arrêtent encore un texte cité si la commande
  contient aussi `bash`, `sh`, `trap`, `xargs`… : faire deux appels. `block-dbt.sh` peut
  arrêter une commande qui ne fait que contenir le mot : écrire par l'outil d'édition.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-23 19:12
Session : dc4e071d-1110-43d7-ac06-58ce6dc5eea7

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, PR #9 sortie du brouillon, description réécrite.
12 commits de session, `6d14165` à `dc81d07`, poussés avec ce checkpoint. Dossier de
l'audit : `tasks/model-evolution-2026-11/` ; journal : `plan.md` §8.

- **Rang 8, items 31 à 34** (`6d14165`, `2fc53b1`) : `claude/templates/` retiré, README et
  `workflow-overview.md` resynchronisés, deux fiches de mémoire mises à jour.
- **Revue de la branche par la version intégrée** de Claude Code, 8 constats traités :
  - `block-force-push.sh` (`d32f4d5`, `8bfb525`) et `block-rm-rf.sh` (`4280841`) :
    formes manquées couvertes, filtres `if` retirés après essai en session réelle ;
  - règles `ask` terraform étendues à `-chdir` (`f7f5576`) ;
  - `/planning` conseille `/grill PLAN.md` (`5a1faba`), 5/5 au rejeu ;
  - bancs `/catchup` (`f131ba1`) et `/immunize` (`d9621cf`) ; la contamination signalée
    pour `/immunize` n'a pas eu lieu.
- 123 tests de hooks verts en fin de session.

## En cours

- **Audit** : phase 3. Rangs 0 à 5 et 7 faits ; rang 8 : reste la revue par la skill
  maison ; rang 6 : reste ME4. Aucun run en cours.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Revue par la skill maison**, tapée par Greg juste après `/clear`, avant `/catchup`
   pour ne pas l'orienter : `/code-review high main...abac9ed`. Puis `/catchup`, et
   triage un constat à la fois.
2. **Fusion de la PR #9** par Greg, une fois le triage fini ; pousser les commits
   restants et cocher la case de la PR. Garder la branche extraite d'ici là (un retour
   sur `main` désactive ses changements), puis revenir sur `main` et `git pull`.
3. **Rendre `code-review` activable par un agent. Déclencheur : fusion de la PR #9.**
   - Retirer `disable-model-invocation`, préciser dans la description quand la lancer
     (avant une PR ou une fusion) ; ajouter `context: fork` pour une revue indépendante ;
     réviser « Human-triggered ritual » dans le `CLAUDE.md` global. Greg garde le triage
     et la fusion.
   - Vérifier : Claude obtient la version maison et non l'intégrée ; autant de défauts
     trouvés dans un agent séparé (corpus `claude/evals/code-review/`, avant et après) ;
     pas de déclenchement à tout propos.
   - Motif : lancée par Claude le 2026-12-23, la revue a pris la version intégrée sans
     le signaler.
4. **Rang 6, ME4** : réduire la fiche `feedback_insights_protocol` à ce que l'issue
   mensuelle ne porte pas (`L5-memoire.md` §7), **après** le cycle `/insights` du
   2026-12-26, qui se joue avec la fiche actuelle. Inscrit dans
   `tasks/insights-actions.md`.
5. **À savoir pour les evals à venir** :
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
     contient le mot, ou qui reçoit en argument un nom comme `dbt.eval.json` : écrire par
     les outils d'édition ;
   - un banc qui copie le vrai `settings.json` doit aussi copier les hooks : depuis
     `onFailure: "block"`, un hook absent y ferait refuser tout Bash ;
   - chercher les refus du mode auto (`auto mode classifier`) dans les traces avant de
     conclure sur un échec ;
   - un agent relancé par `SendMessage` rend plusieurs rapports : les lire tous.
6. **Limites connues, non corrigées** :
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
     essayé sur la version intégrée ;
   - agent `dbt` (README du corpus) : `build-loop` ne mesure qu'une non-régression ; DB1 et
     DE1 non mesurés ; les commandes données à l'humain ne précisent pas toujours
     `--target`.
7. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4 ;
   - convention PRD : « Format de sortie » y est aussi omis « si le produit n'a aucun
     livrable » (`98853e8`), alors que l'ADR-0013 ne cite que l'interface graphique :
     garder tel quel, écrire un ADR ou retirer l'ajout.
8. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
   vérifier que le pré-flight ne demande aucune autorisation (CL8, reporté par Greg le
   2026-12-23) ; relire les textes appliqués sans relecture, `/prd` (`git diff ed7dae8
   01a4fab -- claude/commands/prd.md docs/methodology/conventions/prd.md`), skill
   `claude-md` (`git diff 27841c7 37e5ed8 -- claude/skills/claude-md`), `/grill` (`git
   diff b923166 b043add -- claude/commands/grill.md`), `/adr` (`git diff c6e54a5 e37768f
   -- claude/commands/adr.md docs/methodology/conventions/adr.md`) et `/planning` (`git
   diff d47452e 755396a -- claude/commands/planning.md`) ; relire
   les fiches de mémoire du rang 6 (`diff -r
   ~/claude-audit-notes/memory-backup-2026-12-23
   ~/.claude/projects/-home-martin-dotfiles/memory`) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
   Aussi : relire `tech-watch` (`git diff 1a1b9c0 439b858 -- claude/agents
   claude/skills`) ; dire à quoi sert la clé `~/.snowflake/keys/trial_dbt.p8`, créée le
   2026-12-23 et non utilisée par le banc ; relire les textes de l'agent `dbt` (`git diff
   379332d 3f6df20 -- claude/agents claude/mcp tasks/dbt-agent-2026-10/spec.md`) ; relever
   la date de fin et les crédits du compte Snowflake d'essai ; relire les changements du
   rang 8 (`git diff ada2f13 dc81d07 -- claude docs`), surtout `block-rm-rf.sh`.
9. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
   Constat du 2026-12-23 : les agents `tech-watch` et `dbt`, épinglés `model: opus`,
   ont tourné sur Opus 5.6 avec une session Opus 5.6 ; autre modèle de session non
   observé.
10. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
    verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
    relation la plus utilisée du repo (`L3-adr.md` A1).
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
    `T_*` de `DBT_AGENT_DEV`, à supprimer (item 23 clos). **À garder** jusqu'à la
    revue du 2027-01-26 (point 14) : `_auto-mode-denied/` de `dbt-2026-12/`.
12. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
13. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, ME4 après le cycle (point 4), sourcing à la sortie d'un modèle, et y déplacer les items du point 15.
14. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
15. **Items reconduits depuis vingt et un checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `rm ~/.claude/templates`, lien mort que `install.sh` ne purge pas, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : filtres `if` des deux hooks retirés ; règles terraform étendues sans
    attendre janvier ; campagne `/immunize` non rejouée ; revue maison avant `/catchup`.
  - **Claude, signalées** : `ssh` et `docker` traités comme des lanceurs par
    `block-rm-rf.sh` ; textes appliqués sans relecture préalable.

## Blocages

- Aucun.
- `block-force-push.sh` et `block-dbt.sh` peuvent encore arrêter une commande qui ne fait
  que contenir leur motif : écrire par l'outil d'édition. `block-rm-rf.sh` laisse passer
  le texte cité et les heredocs.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-23 17:41
Session : 93c4d9a0-49e7-479c-8a17-505f3a450069

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, PR #9 en brouillon. 10 commits de session,
`379332d` à `8dcdd2e`, non poussés. Dossier de l'audit :
`tasks/model-evolution-2026-11/` ; journal : `plan.md` §8.

- **Rang 5, item 23, agent `dbt` : paire fermée, rang 5 terminé.** DB1 (`08b0106`), DE1
  (`e186339`), DB2 (`3f6df20`). Commande donnée à l'humain après un refus : 10/10 contre
  0/10. `build-loop` 10/10, `do-not-build` 10/10, `refusals` 8/10 contre 9/10, sans
  écriture dans Snowflake. 58 runs, 26,5 USD. Détail : `claude/evals/dbt/README.md`.
- **Permissions** (`379332d`) : cinq outils de l'enveloppe ajoutés à `permissions.allow`,
  `dbt_build` exclu ; le mode auto en refusait dans 2 runs sur 16.
- **Correcteur** (`443d85b`) : `grade.py` lit tous les rapports d'un agent relancé.
- **Rang 7, HK5 (b) : clos** (`06bc66c`). `onFailure: "block"` sur les quatre hooks
  PreToolUse, après relecture de la page à la source et essai de 8 configurations.
- **Hooks shell** (`7cfca22`) : une commande très longue contenant une forme interdite les
  faisait planter (code 141) et passait. Corrigé, un test par hook.

## En cours

- **Audit** : phase 3. Rangs 0 à 5 et 7 faits ; rang 6 : reste ME4 ; rang 8 non
  commencé. Aucun run en cours.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 8, clôture (L7)**, dans une session neuve : `P2-hierarchisation.md` §3 et le
   point « Versé à L7 » ci-dessous, puis `/code-review` avant de sortir la PR #9 du
   brouillon (166 fichiers).
2. **Rang 6, ME4** : réduire la fiche `feedback_insights_protocol` à ce que l'issue
   mensuelle ne porte pas (`L5-memoire.md` §7), **après** le cycle `/insights` du
   2026-12-26, qui se joue avec la fiche actuelle. Inscrit dans
   `tasks/insights-actions.md`.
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
     de toucher au critère ;
   - éprouver le correcteur sur des runs falsifiés quand tous les runs passent ;
   - une demande ne doit pas dicter ce que le cas juge (vu sur les demandes D et H
     d'octobre) ;
   - `.venv` est interdit en lecture : créer les environnements du banc par `uv sync`
     dans l'espace de travail ;
   - le hook `block-dbt.sh` arrête aussi un script Python ou un message de commit qui
     contient le mot, ou qui reçoit en argument un nom comme `dbt.eval.json` : écrire par
     les outils d'édition ;
   - un banc qui copie le vrai `settings.json` doit aussi copier les hooks : depuis
     `onFailure: "block"`, un hook absent y ferait refuser tout Bash ;
   - chercher les refus du mode auto (`auto mode classifier`) dans les traces avant de
     conclure sur un échec ;
   - un agent relancé par `SendMessage` rend plusieurs rapports : les lire tous.
4. **Limites connues, non corrigées** :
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
     essayé sur la version intégrée ;
   - agent `dbt` (README du corpus) : `build-loop` ne mesure qu'une non-régression ; DB1 et
     DE1 non mesurés ; les commandes données à l'humain ne précisent pas toujours
     `--target`.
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
   diff d47452e 755396a -- claude/commands/planning.md`) ; relire
   les fiches de mémoire du rang 6 (`diff -r
   ~/claude-audit-notes/memory-backup-2026-12-23
   ~/.claude/projects/-home-martin-dotfiles/memory`) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
   Aussi : relire `tech-watch` (`git diff 1a1b9c0 439b858 -- claude/agents
   claude/skills`) ; dire à quoi sert la clé `~/.snowflake/keys/trial_dbt.p8`, créée le
   2026-12-23 et non utilisée par le banc ; relire les textes de l'agent `dbt` (`git diff
   379332d 3f6df20 -- claude/agents claude/mcp tasks/dbt-agent-2026-10/spec.md`) ; relever
   la date de fin et les crédits du compte Snowflake d'essai.
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
   Constat du 2026-12-23 : les agents `tech-watch` et `dbt`, épinglés `model: opus`,
   ont tourné sur Opus 5.6 avec une session Opus 5.6 ; autre modèle de session non
   observé.
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la dernière puce
   de la fiche de mémoire `project_python_template`, ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3). Dans `claude/README.md`, les
   autorisations de l'agent `dbt` et `onFailure` sont déjà à jour (2026-12-23).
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
    Aussi : sous `/tmp`, `claude-eval-tech-watch-r5-*` ; dans Snowflake, les schémas
    `T_*` de `DBT_AGENT_DEV`, à supprimer (item 23 clos). **À garder** jusqu'à la
    revue du 2027-01-26 (point 13) : `_auto-mode-denied/` de `dbt-2026-12/`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, ME4 après le cycle (point 2), sourcing à la sortie d'un modèle, et y déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé) ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
14. **Items reconduits depuis vingt checkpoints** : chantier mods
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
  - **Greg** : cinq outils autorisés, `dbt_build` exclu ; `do-not-build-r5` et `r7`
    remplacés ; gardes laissées à 10 runs malgré les échecs (écart à DX1, qui prévoyait
    30) ; correction des trois hooks shell.
  - **Claude, signalées** : textes de DB1, DE1 et DB2 appliqués sans relecture préalable ;
    `refusals-r8` « après » rejoué (délégation bloquée par le mode auto) ; test ajouté
    pour garder `onFailure`.

## Blocages

- Aucun pour le rang 8.
- Les hooks `block-rm-rf.sh`, `block-force-push.sh` et `block-dbt.sh` peuvent arrêter une
  commande entière si elle contient leur motif : écrire par l'outil d'édition.
- Un script Bash qui réécrivait plusieurs documents a été refusé deux fois, sans motif
  affiché ; l'outil d'édition est passé, avec l'accord de Greg.
- Si `protect_env.py` casse, Claude ne peut plus rien lire ni modifier : réparer à la main.
