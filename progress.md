## Dernière mise à jour
Date : 2026-12-22 20:36
Session : 1b45d7d4-0fd5-400e-9329-a7810432bbd1

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit :
`tasks/model-evolution-2026-11/`. Détail : journal de `plan.md` (§8) et
`P2-hierarchisation.md` §3.

- **Rang 4 ouvert, item 14 clos. `/catchup` : paire fermée.** Cas PC1 écrit
  (`claude/evals/catchup/`), puis CA1, CA3, CA2 et E2 appliqués un à un.
  0 run réussi sur 10 avant (5 à `high`, 5 à `medium`), 20 sur 20 après.
  Seule la lecture de l'ADR pointé (CA1) montre un progrès net.
- **`/progress` : PR2, PR1 et E3 écrits** (`e4d31f4`, `6b5fcf8`, `97d00e4`) et
  contrôlés sur ce checkpoint ; réserves sur PR2 au journal de `plan.md`.
- **Effort passé à `xhigh` en cours de session** : cause probable, `Maj+↑`
  tapé par mégarde. `Maj+↑` et `Maj+↓` désactivés dans
  `~/.claude/keybindings.json`.
- **Sonde terraform du rang 2, close** : l'appel lancé en premier dans la
  session a affiché la demande d'autorisation, Greg l'a refusée, rien n'a été
  exécuté. L'essai passé sans demande lors de la session précédente reste
  isolé, cause inconnue.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 :
  item 14 clos, item 15 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 15, `/immunize`**, dans une session neuve
   (`L3-immunize.md`) : outillage et cas XM1 à XM4, bras « avant », puis
   changements un à un (M1 avec la matrice, M2, M3, M4, E4), bras « après ».
   125 runs, environ 38 USD. Relever `/usage` avant et après : la part
   hebdomadaire n'est pas établie.
2. **Suite du rang 4** (`P2-hierarchisation.md` §3) : `code-review`,
   `/planning`, `/adr`, `/grill`, skill `claude-md`, `/prd`. Une surface par
   session. CR3 avant ou avec L2:R1 ; CL7 débloqué, CA1 étant fait. Puis
   rang 5 (agents), rang 6 (mémoire, intercalable), rang 7 (`onFailure`),
   rang 8 (clôture, `/code-review` avant de sortir la PR du brouillon).
3. **Runner officiel, à savoir avant de s'en servir**
   (`claude/evals/catchup/README.md`) : il bloque les commands qui injectent
   du shell ; il refuse les liens physiques de `mcp/dbt-enveloppe/.venv`,
   donc lancer sur une copie sans `.venv` ; les trois cas de
   `claude-md-skill` appellent `/claude-md` sans le préfixe `dotfiles:`, à
   contrôler à l'item 20.
4. **ADR-0018** : `Accepted` à la fermeture de la paire de `/immunize` ;
   accorder alors l'attente 4 de `triage-complet` (`L3-immunize.md` §7.2).
5. **À la main de Greg** : compte Snowflake d'essai (0.5, bloque le rang 5,
   agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque
   ME6) ; `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ;
   `/effort status` sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock
   (échéance sans date) ; l'agent `dbt` a-t-il servi depuis octobre ?
   (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du
   dossier personnel, notes hors git) ; délégation de la signature GPG des
   commits, que Greg valide aujourd'hui à la main (évoquée, sans décision) ;
   versionner ou non `~/.claude/keybindings.json` (une ligne dans
   `install.sh`).
6. **Points ouverts de la phase 2, sans verdict**
   (`P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : modèle servant un
   agent épinglé `model: opus` ; alias `sonnet` (juge de PC1 :
   `claude-sonnet-5-6`, par identifiant ; les autres corpus restent à
   trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier tour
   (~0,22 USD) ; effort appliqué par `claude plugin eval`.
7. **Phase 3 hors `claude/`** : convention ADR (`L3-adr.md` A1, A2) ; README
   de `claude/evals/claude-md/` comme protocole de la porte de promotion
   (`L3-immunize.md` M2, ADR-0018).
8. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de
   mémoire ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de
   purge de `project_converting_temperatures_keep` (HK3).
9. **Restes des evals** : isolation du corpus `claude-md`
    (`L3-claude-md.md` §8) ; `candide-never-fills-gaps` à 0 sur 6, cause
    inconnue ; à retirer à la main `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
    `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/`
    et `source-*`, et sous `/tmp` `prd-eval-*`, `grill-eval-*`,
    `planning-eval-*` et `claude-eval-*`.
10. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8
    « evals » pour `immunize` et `grill` (ce sont des fichiers : 5 et 6
    evals) ; mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
11. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`,
    item 1) : triage de l'inbox, sourcing à la sortie d'un modèle, et y
    déplacer les items du point 13.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et
    `terraform -chdir=… apply` non couvert par la règle (déduit, non essayé).
13. **Items reconduits depuis onze checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull`
    dotfiles et explain, `install.sh`, `~/.zshrc.local` en 600 avec
    `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ;
    points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge
    des logs fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire
    d'un script de `~/Documents/de/valid_tva`, à vérifier.
14. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase
    3 ; un retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR.
  - **Greg** : PC1 joué par `claude -p`, exception temporaire à l'ADR-0016
    notée dans le README du cas ; juge `claude-sonnet-5-6` ; `grade.py`
    modifié en cours de paire (un fichier lu par `cat` compte comme lu), les
    8 runs existants renotés ; textes de CA1, CA3, CA2, PR2, PR1 et E3 ;
    raccourcis `Maj+↑` et `Maj+↓` désactivés.
  - **Claude, signalées** : `Grep` retiré du cas ; session d'eval sur
    Opus 5.6 pour prouver que la command épinglée sur Haiku a bien tourné ;
    un run de contrôle après chaque changement.
  - **Claude, erreurs signalées** : 6 lancements du runner au lieu du seul
    validé ; runs « avant » partis malgré l'échec du commit qui devait les
    précéder, sans effet sur les résultats ; bras « avant » joué d'abord à
    `high` alors que l'usage réel était à `medium`, rejoué depuis.

## Blocages

- Aucun pour l'item 15. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de
  la fiche par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent un
  script en heredoc qui contient leur motif : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-22 19:27
Session : 3127307d-cc4e-4825-873b-622704e9360b

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée jusqu'à `d5ab3b7`, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `P2-hierarchisation.md` §3.

- **Contrôles du rang 2 en session neuve : passés avec réserve.** Modèle,
  effort et mode conformes. Règles `ask` terraform : demande affichée à 3
  essais sur 4 ; le premier (`cd <dossier vide> && terraform apply`) est passé
  sans demande, cause inconnue.
- **Outillage XR1 et XL1 écrit** (il sert le rang 4, et non le rang 3 comme
  l'indiquait le checkpoint précédent). Aucun run réel.
- **Rang 3 écrit en entier** : C11 (paire DN2 fermée, 0 échec sur 10 avant et
  sur 10 après, Opus 5.6 `high`), C12, C4, C8.
- **Premier relevé de fenêtre d'usage** pour 10 runs : 5 heures de 1 à 2 %,
  semaine de 12 à 13 %.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4
  non ouvert, aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Tout premier appel de la prochaine session**, avant `/catchup` :
   `cd /home/martin/.cache/dotfiles-evals/tf-probe && terraform apply`.
   Demande affichée : répondre « No », l'essai manqué reste isolé. Pas de
   demande : rouvrir le sujet avant le rang 4 (hook candidat).
2. **Rang 4, item 14** : écrire le cas d'eval PC1 de `/catchup`
   (`L3-progress-catchup.md`), sans toucher à `/catchup` ni `/progress` ;
   choisir l'identifiant du juge ; run d'essai pour voir l'effort appliqué par
   `claude plugin eval` ; 5 runs « avant », changements un à un, 20 « après ».
3. **Suite du rang 4** (`P2-hierarchisation.md` §3) : `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, skill `claude-md`, `/prd`.
   Une surface par session. CR3 avant ou avec L2:R1 ; CL7 après CA1.
   Puis rang 5 (agents), rang 6 (mémoire, intercalable), rang 7
   (`onFailure`), rang 8 (clôture, `/code-review` avant de sortir la PR du
   brouillon).
4. **Effectifs** : `P2-hierarchisation.md` §11. Relever `/usage` avant et
   après le premier corpus lourd (`/immunize`), la part hebdomadaire n'étant
   pas établie.
5. **ADR-0018** : `Accepted` à la fermeture de la paire de `/immunize` ;
   accorder alors l'attente 4 de `triage-complet` (`L3-immunize.md` §7.2).
6. **À la main de Greg** : compte Snowflake d'essai (0.5, bloque le rang 5,
   agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque
   ME6) ; `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ;
   `/effort status` sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock
   (échéance sans date) ; l'agent `dbt` a-t-il servi depuis octobre ?
   (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du
   dossier personnel, notes hors git).
7. **Points ouverts de la phase 2, sans verdict**
   (`P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : modèle servant un
   agent épinglé `model: opus` ; alias `sonnet` ; refus
   `reasoning_extraction` (O7) ; coût fixe de premier tour (~0,22 USD) ;
   modèle et effort de `claude plugin eval`.
8. **Phase 3 hors `claude/`** : convention ADR (`L3-adr.md` A1, A2) ; README
   de `claude/evals/claude-md/` comme protocole de la porte de promotion
   (`L3-immunize.md` M2, ADR-0018).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de
   mémoire ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de
   purge de `project_converting_temperatures_keep` (HK3).
10. **Restes des evals** : isolation du corpus `claude-md`
    (`L3-claude-md.md` §8) ; `candide-never-fills-gaps` à 0 sur 6, cause
    inconnue ; à retirer à la main `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
    `l2-replay-2026-12/`, et sous `/tmp` `prd-eval-*`, `grill-eval-*`,
    `planning-eval-*`, `claude-eval-tech-watch-p2-trial-absent`,
    `claude-eval-x0MWzK`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8
    « evals » pour `immunize` et `grill` (ce sont des fichiers : 5 et 6
    evals) ; mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`,
    item 1) : triage de l'inbox, sourcing à la sortie d'un modèle, et y
    déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et
    `terraform -chdir=… apply` non couvert par la règle (déduit, non essayé).
14. **Items reconduits depuis dix checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull`
    dotfiles et explain, `install.sh`, `~/.zshrc.local` en 600 avec
    `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ;
    points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge
    des logs fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire
    d'un script de `~/Documents/de/valid_tva`, à vérifier.
15. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase
    3 ; un retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR.
  - **Greg** : C11, puis la ligne C12, puis les textes de C4 et C8 ; commits
    et push des 9 commits.
  - **Claude, signalées** : C11 avant C12 pour isoler la paire ; correction de
    DN2 différée à la fin des deux bras, second correcteur Sonnet ; `--source`
    ajouté à XR1 ; arrêt sur dossier de run incomplet au lieu de le supprimer ;
    précision « modifier l'une impose de vérifier l'autre » dans C8.

## Blocages

- Aucun pour le rang 4. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de la
  fiche par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent un
  script en heredoc qui contient leur motif : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-22 18:37
Session : 42741f5c-3b0c-45f6-b423-392ee337d111

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **La phase 3 est ouverte : l'audit
modifie désormais `claude/`.** Détail de chaque pas : journal de `plan.md`
(§8, entrées du 2026-12-22 au soir) et `P2-hierarchisation.md` §3.

- **Rang 0, préalables 0.1 à 0.4** :
  - 0.1, liens de `~/.claude` : statu quo assumé (`plan.md` §0 bis). Toute
    la surface est liée ; un changement est actif dès l'édition.
  - 0.2 : dossier de mémoire copié vers
    `~/claude-audit-notes/memory-dotfiles-2026-12-22/`.
  - 0.3 : six attentes de `triage-complet` (`L3-immunize.md` §7.2) et
    trois amorces de `/adr` (`L3-adr.md` §7.2) validées et versionnées.
  - 0.4 : ADR-0018 écrit, `Proposed`, `Refines: ADR-0015`.
- **Rang 1, hooks, clos** : `claude/hooks/tests/test_hooks.py` (60 cas,
  `uvx pytest claude/hooks/tests`) ; `ruff-check.sh` décide sur le code de
  retour ; `block-force-push.sh` réécrit et étendu ; `block-rm-rf.sh`
  n'arrête plus que le récursif ; message de `block-dbt.sh` complété
  (79 cas, `uv run --frozen pytest` depuis `claude/mcp/dbt-enveloppe`).
- **Rang 2, réglages, écrit en entier** : `effort: medium` sur l'agent
  `tech-watch` ; deux clés sans effet retirées ; **Opus 5.6 modèle par
  défaut à `high`, désigné par `claude-opus-5-6`** ; **mode auto**, avec
  deux règles `ask` pour terraform. Fiche de mémoire
  `user_model_tier_strategy` et sa ligne d'index réécrites.
- **Hors liste de la phase 2** : `"autoCompactEnabled": false` ; les
  entrées `autoCompactWindow` de `modelSettings` sont retirées.
- **Question du sourcing à la sortie d'un modèle** inscrite au cycle du
  2026-12-26 (`tasks/insights-actions.md`, item 1).

## En cours

- **Audit** : phase 3 ouverte. Rangs 0 (hors 0.5 et 0.6), 1 et 2 faits.
  Rang 3 non commencé.
- **Rang 2 écrit, pas vérifié en session** : voir « Prochaines étapes »,
  point 1.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg, depuis le
  09/11). `claude/settings.json` est propre.
- **Non poussé** : rien, hors ce checkpoint.

## Prochaines étapes

1. **Contrôles du rang 2, à la main de Greg dans une session neuve** :
   au démarrage, modèle Opus 5.6, effort `high` (`/effort status`), mode
   `auto` ; sonde du mode auto (un `terraform apply` dans un dossier vide
   demande confirmation, sans rien appliquer) ; à la prochaine veille,
   `/tasks` montre l'agent `tech-watch` à l'effort `medium`. Relever
   aussi `/effort status` sous `fable`, `sonnet` et `haiku` (R1 de
   `L1-effort.md`).
2. **Rang 3, `claude/CLAUDE.md` global** (`P2-hierarchisation.md` §3 ;
   verdicts en `L2-claude-md.md` §7.1). Premier rang à rejeux. Avant tout
   changement : outillage des corpus (XL1, XR1) et bras « avant », joués
   depuis une copie de `claude/` au commit `67d50f6`, hors des liens ;
   `git branch --show-current` en tête de chaque série. CR3 de
   `code-review` avant ou avec R1 de L2.
3. **Suite de l'ordre** (`P2-hierarchisation.md` §3) : rang 4, les huit
   surfaces une par une (`/catchup` et `/progress`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, skill `claude-md`,
   `/prd`) ; rang 5, agents `tech-watch` et `dbt` ; rang 6, mémoire,
   intercalée ; rang 7, `onFailure: "block"`, après relecture de la page
   des hooks à la source et essai ; rang 8, L7 et `/code-review` de la
   PR. Un changement à la fois ; chaque paire avant/après fermée avant
   d'ouvrir la suivante. Contraintes d'ordre restantes : CL7 de
   `claude-md` après CA1 de `/catchup` ; pour `/immunize`, XM1, XM2 et
   XM3 puis le bras « avant », puis la command et la matrice.
4. **Préalables restants, à la main de Greg** : 0.5, compte Snowflake
   d'essai neuf (bloque le rang 5, agent `dbt`, DX1) ; 0.6, coup d'œil à
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` avant le
   retrait de la fiche `reference_tokens_vs_performance` (bloque ME6, au
   rang 6).
5. **Effectifs arrêtés** (`P2-hierarchisation.md` §8, V3 à V8, et §11) :
   Opus 5.6 seul, effort `high` ; 5 runs « avant » et 20 « après » pour
   un cas qui juge une réécriture, avec montées sur résultat ambigu ;
   gardes à 10 par bras. 1 230 runs, environ 500 USD en équivalent API.
   Ces verdicts remplacent les mentions « Opus 5.5 et Fable 5.2 » et
   « 30 runs par cas, par bras et par modèle » des rapports L3 et L4.
   À relever dès les deux premiers corpus : la part de fenêtre d'usage
   consommée (`/usage` avant et après) ; les coûts unitaires supposés.
6. **ADR-0018** : passage en `Accepted` à la fermeture de la paire
   avant/après de `/immunize` (rang 4). À l'inscription des attentes de
   `triage-complet` : accorder l'attente 4 au verdict réécrit et à la
   configuration isolée de XM3 (`L3-immunize.md` §7.2).
7. **Points ouverts de la phase 2, sans verdict**
   (`P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : modèle qui
   sert un agent épinglé `model: opus` ; devenir de l'alias `sonnet`
   (juge des corpus) ; surfaces à relire pour le refus
   `reasoning_extraction` (O7) ; coût fixe de premier tour, environ
   0,22 USD ; modèle et effort appliqués par `claude plugin eval`.
   **Levés le 2026-12-22** : forme du réglage (identifiant) ; effort par
   défaut d'Opus 5.6 dans Claude Code (`medium`, changelog 2.1.354) ;
   accord de M1 et M2 de `L3-immunize.md` avec V3 (ADR-0018).
8. **Hors `claude/`, décidé pour la phase 3** : la convention ADR
   (`L3-adr.md` A1, A2) ; le README de `claude/evals/claude-md/` comme
   protocole permanent de la porte de promotion, qui porte aussi la
   liste des modèles de session en usage (`L3-immunize.md` M2, ADR-0018).
9. **Versé à L7** : retrait de `claude/templates/` (`L3-claude-md.md`
   TP1), avec la phrase des fiches de mémoire qui en parle (ME1) ;
   `claude/README.md` l. 133, 136, 137 et 143-146, dont la description
   des hooks modifiés au rang 1 ; recette de purge de la fiche
   `project_converting_temperatures_keep` (HK3).
10. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`,
    item 1) : triage de l'inbox par `/immunize` ; question du sourcing à
    la sortie d'un modèle ; y déplacer les items du point 17.
11. **Revue du mode auto, cycle `/insights` du 2027-01-26** : M1, M3, C2
    et C3 ; question du bac à sable (journal de `plan.md`,
    `L1-permissions.md` §6) ; quatre renforts de la couche 1 non retenus
    (`L1-permissions.md` §5.3). À relever : blocages récents, arrêts
    jugés inutiles, étapes enchaînées sans validation, questions de
    cadrage non posées ; deux comportements décrits pour Opus 5.6
    (`L0-lectures-opus-5-6.md` O3 et O4).
12. **À la main de Greg** : la revisite du repo Pocock, à échéance sans
    date de fin ; la question restée sans réponse de `L4-dbt.md` T3
    (l'agent `dbt` a-t-il servi sur un vrai projet depuis octobre ?).
13. **Couche 3, à décider par Greg**
    (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) :
    sauvegarde du dossier personnel ; `~/claude-audit-notes/` hors git,
    qui porte maintenant la copie du dossier de mémoire.
14. **Restes des evals** : isolation des runs du corpus `claude-md`
    (dossier `skills/synced/`, `L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 run parfait sur 6, cause inconnue. À
    retirer à la main : `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/`
    de `~/.cache/dotfiles-evals/l2-replay-2026-12/` ; sous `/tmp`, les
    dossiers `prd-eval-*`, `grill-eval-*`, `planning-eval-*`,
    `claude-eval-tech-watch-p2-trial-absent` et `claude-eval-x0MWzK`.
    Depuis le rang 1, `rm -f` passe ; le récursif reste arrêté.
15. **Petites corrections du dossier d'audit** : `L1-epinglages.md` écrit
    « 12 evals » pour `immunize` et « 8 evals » pour `grill`, ce sont des
    nombres de fichiers (5 et 6 evals) ; mémo de `L1-effort.md` §5 à
    sortir vers `~/explain/concepts/`.
16. **Sur cette branche** : elle reste extraite dans `~/dotfiles`
    pendant toute la phase 3. Repasser sur `main` désactive tout ce que
    la phase 3 a changé (modèle par défaut, mode auto, hooks corrigés) ;
    ne pas le faire tant qu'une paire avant/après est ouverte. Un
    `/progress` fait sur `main` entrerait en conflit.
17. **Items reconduits sans changement depuis neuf checkpoints**, à
    déplacer dans `tasks/insights-actions.md` (« Ordre du jour
    reconduit ») au cycle du 2026-12-26 : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull`
    dotfiles et explain, `install.sh`, `~/.zshrc.local` en mode 600 avec
    `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress` à y lancer, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de
    `datatalent` ; points tech-watch
    (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs
    fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; hors audit, la
    crontab qui lance toutes les heures un script de
    `~/Documents/de/valid_tva`, à vérifier par Greg.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Verdict à 3 issues de la porte de promotion, énoncé sans nom de
  modèle → `adr/0018-verdict-porte-modeles-de-session-surfaces-epinglees.md`.
- Track léger, sans ADR — session du 2026-12-22 (soir). Le détail vit au
  journal de `plan.md` ; ce qui suit n'en est que l'index.
  - **Greg** : statu quo pour les liens de `~/.claude` (0.1) ; les six
    attentes et les trois amorces (0.3) ; rouge des tests de hooks
    validé ; mot `git` cherché à toute position dans
    `block-force-push.sh` ; modèle par défaut désigné par l'identifiant
    `claude-opus-5-6`, pas par l'alias ; pas d'auto-compaction
    (`autoCompactEnabled: false`, entrées `autoCompactWindow` retirées,
    ce qui révise son verdict du même jour sur le 1 000 000 d'Opus 5.6) ;
    condition « dépôts poussés » de M1 déclarée levée ; `/progress`
    reporté à la fin de session (à 20 % de contexte, il était prématuré).
  - **Claude, signalées** : destination de la copie de mémoire ;
    emplacement `claude/hooks/tests/` ; cas de test ajoutés au-delà des
    verdicts (`git push -d`, `--force-with-lease=`, message de commit
    citant `push --force`, `rm -fv`, lanceurs `timeout`, `sudo`,
    `sh -c`) ; trous connus de `block-rm-rf.sh` non testés ; cas de test
    de HK2 non soumis avant la correction ; paragraphe « À accorder à
    l'inscription » ajouté à `L3-immunize.md` §7.2 ; trois ajouts au
    corps de l'ADR-0018 par rapport au bloc validé ; refus de
    l'auto-compaction logé dans la fiche `user_model_tier_strategy` ;
    commits de l'item 8 et de l'item 9 faits sans demande explicite, sur
    la foi du plan annoncé.
  - **Claude, erreur corrigée** : phrase de l'ADR-0018 disant que le
    modèle par défaut avait « changé deux fois », non établie, réécrite
    avant commit.

## Blocages

- Aucun pour le rang 3. Le rang 5 (agent `dbt`) attend le compte
  Snowflake ; ME6 (rang 6) attend le coup d'œil de Greg. À savoir :
  environ 1 230 runs en phase 3, et 160 runs courts avaient saturé la
  fenêtre d'usage de 5 heures en 35 minutes le 2026-12-21. Le hook
  `block-force-push.sh` arrête une ligne qui cite en texte un `git push`
  forcé, et `block-dbt.sh` un script en heredoc qui contient le mot :
  écrire le fichier par l'outil d'édition ou un heredoc de `cat`.
