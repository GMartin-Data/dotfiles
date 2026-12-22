## Dernière mise à jour
Date : 2026-12-22 19:27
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

---

## Checkpoint précédent — 2026-12-22 16:46
Session : fa420f18-a53d-49e6-97b1-cf87f8c0a0cd

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié
par l'audit.**

- **Phase 2 instruite** : `P2-hierarchisation.md` (`f522f0b`). 149 verdicts
  de 17 rapports rangés en 35 items d'application et 6 préalables (§3) ;
  ordre arrêté (T1 à T5, §5) ; effectifs arrêtés (§11).
- **Runs d'essai** : huit runs sur des cas existants, 6,45 USD en
  équivalent API (§6.3), par `run-trial.sh` (même commit). `/planning`
  tourne pour la première fois. Espace de travail :
  `~/.cache/dotfiles-evals/p2-trial-2026-12`.
- **Opus 5.6** (sorti le 2026-12-21) : relevé dans les transcripts que
  l'alias `opus` d'une command épinglée sert `claude-opus-5-6` ; lectures
  faites (`L0-lectures-opus-5-6.md`, `d8115c7` : vue d'ensemble, « What's
  new », « Prompting », guide de migration depuis 5.5).
- **Déclencheur des rejeux sur Fable 5.2** inscrit à
  `tasks/insights-actions.md`, point 10 (`ff12bf8`).
- **`plan.md`** : en-tête et journal à jour pour la phase 2 (`807cf25`).

## En cours

- **Audit** : phase 1 close, phase 2 instruite. Phase 3 non commencée.
- **Non commité** : `claude/settings.json` (`autoCompactWindow` ajouté pour
  dix modèles, origine inconnue, hors audit) ; `zsh/.zshrc` (ligne
  `LC_MESSAGES` de Greg, depuis le 09/11).
- **Non poussé** : rien. Les commits de cette session sont poussés le
  2026-12-22, checkpoint compris.

## Prochaines étapes

1. **Phase 3, rang 0, les préalables** (`P2-hierarchisation.md` §3) :
   trancher la question des liens `~/.claude/CLAUDE.md` et
   `~/.claude/settings.json` vers `~/dotfiles/claude/` (`plan.md` §0 bis) ;
   copie datée du dossier de mémoire (`L5-memoire.md` T1) ; soumettre à
   Greg les six attentes de `triage-complet` (`L3-immunize.md` XM2) et le
   texte des amorces de `/adr` (`L3-adr.md` XA3) ; ADR qui raffine la
   décision D6 de l'ADR-0015 (`L3-immunize.md` M1) ; compte Snowflake
   d'essai neuf (`L4-dbt.md` DX1) ; coup d'œil de Greg à
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` avant le
   retrait de la fiche `reference_tokens_vs_performance` (ME6).
2. **Ordre de la phase 3** (`P2-hierarchisation.md` §3) : hooks (rang 1) ;
   réglages, dont Opus 5.6 par défaut et le mode auto (rang 2) ;
   `claude/CLAUDE.md` global (rang 3) ; les huit surfaces une par une,
   `/catchup` et `/progress`, `/immunize`, `code-review`, `/planning`,
   `/adr`, `/grill`, skill `claude-md`, `/prd` (rang 4) ; agents
   `tech-watch` et `dbt` (rang 5) ; mémoire, intercalée (rang 6) ;
   `onFailure: "block"` (rang 7) ; L7 et `/code-review` de la PR (rang 8).
   Un changement à la fois ; chaque paire avant/après fermée avant
   d'ouvrir la suivante.
3. **Effectifs arrêtés** (`P2-hierarchisation.md` §8, V3 à V8, et §11) :
   Opus 5.6 seul, effort `high` ; 5 runs « avant » et 20 « après » pour
   un cas qui juge une réécriture, avec montées sur résultat ambigu ;
   gardes à 10 par bras. 1 230 runs, environ 500 USD en équivalent API.
   **Ces verdicts remplacent** les mentions « Opus 5.5 et Fable 5.2 » et
   « 30 runs par cas, par bras et par modèle » des rapports L3 et L4.
4. **À relever dès les deux premiers corpus** (`/catchup`, `/immunize`) :
   la part de fenêtre d'usage consommée (`/usage` avant et après) ; les
   coûts unitaires supposés.
5. **Points ouverts nés de la phase 2, sans verdict**
   (`P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : forme du
   réglage du modèle par défaut (alias `opus` ou identifiant
   `claude-opus-5-6`) ; effort par défaut d'Opus 5.6 dans Claude Code ;
   modèle qui sert un agent épinglé `model: opus` ; devenir de l'alias
   `sonnet` (juge des corpus) ; surfaces à relire pour le refus
   `reasoning_extraction` (O7) ; coût fixe de premier tour, environ
   0,22 USD ; modèle et effort appliqués par `claude plugin eval` ;
   accord de M1 et M2 de `L3-immunize.md`, qui nomment « Opus 5.5 ou
   Fable 5.2 » comme modèles de session, avec V3.
6. **Contraintes d'ordre pour la phase 3** : CR3 de `code-review` avant ou
   avec R1 de L2 ; CL7 de `claude-md` après CA1 de `/catchup` ; outillage
   des corpus et bras « avant » avant tout changement de skill ;
   `effort: medium` de l'agent `tech-watch` avant le changement de modèle
   par défaut, ou avec lui (TW4) ; compte Snowflake et bras « avant » de
   l'agent `dbt` avant tout changement de `dbt.md` (DX1) ; fiche
   `user_model_tier_strategy` réécrite dans le même pas que le changement
   de modèle par défaut (ME3), sur Opus 5.6 ; tests des hooks avant toute
   correction, une correction à la fois (HK5) ; règles `ask` terraform
   dans le même pas que le mode auto (PH2) ; `onFailure: "block"` en
   dernier, après relecture de la page des hooks à la source et essai.
7. **Hors `claude/`, décidé pour la phase 3** : la convention ADR
   (`L3-adr.md` A1, A2) ; le README de `claude/evals/claude-md/` comme
   protocole permanent de la porte de promotion (`L3-immunize.md` M2).
8. **Versé à L7** : retrait de `claude/templates/` (`L3-claude-md.md`
   TP1), avec la phrase des fiches de mémoire qui en parle (ME1) ;
   `claude/README.md` l. 133, 136, 137 et 143-146 ; recette de purge de
   la fiche `project_converting_temperatures_keep` (HK3).
9. **Cycle `/insights` du 2026-12-26** : triage de l'inbox par `/immunize`
   (`L5-memoire.md` LI1, inscrit à l'ordre du jour) ; y déplacer aussi
   les items du point 17.
10. **À la main de Greg** : la revisite du repo Pocock, à échéance sans
    date de fin ; la question restée sans réponse de `L4-dbt.md` T3
    (l'agent `dbt` a-t-il servi sur un vrai projet depuis octobre ?).
11. **Revue du mode auto, cycle `/insights` du 2027-01-26** : M1, M3, C2
    et C3 ; question du bac à sable (journal de `plan.md`,
    `L1-permissions.md` §6) ; quatre renforts de la couche 1 non retenus
    (`L1-permissions.md` §5.3). À relever : blocages récents, arrêts
    jugés inutiles, étapes enchaînées sans validation, questions de
    cadrage non posées ; s'y ajoutent deux comportements décrits pour
    Opus 5.6 (`L0-lectures-opus-5-6.md` O3 et O4).
12. **Couche 3, à décider par Greg**
    (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) :
    sauvegarde du dossier personnel ; `~/claude-audit-notes/` hors git.
13. **Restes des evals** : isolation des runs du corpus `claude-md`
    (dossier `skills/synced/`, `L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 run parfait sur 6, cause inconnue. À
    retirer à la main, le hook bloquant `rm -rf` : `_failed/` et
    `_install-check/` de `~/.cache/dotfiles-evals/model-default-2026-12/`,
    `_rate-limited/` de `~/.cache/dotfiles-evals/l2-replay-2026-12/` ;
    sous `/tmp`, les dossiers `prd-eval-*`, `grill-eval-*`,
    `planning-eval-*`, `claude-eval-tech-watch-p2-trial-absent` et
    `claude-eval-x0MWzK` laissés par les runs d'essai.
14. **Petites corrections du dossier d'audit** : `L1-epinglages.md` écrit
    « 12 evals » pour `immunize` et « 8 evals » pour `grill`, ce sont des
    nombres de fichiers (5 et 6 evals) ; mémo de `L1-effort.md` §5 à
    sortir vers `~/explain/concepts/`.
15. **Sur cette branche** : si Greg travaille sur autre chose, repasser
    sur `main` d'abord ; un `/progress` fait sur `main` entrerait en
    conflit.
16. **Hors audit** : la crontab lance toutes les heures un script de
    `~/Documents/de/valid_tva` ; à vérifier par Greg.
17. **Items reconduits sans changement depuis huit checkpoints**, à
    déplacer dans `tasks/insights-actions.md` (« Ordre du jour
    reconduit ») au cycle du 2026-12-26 : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull`
    dotfiles et explain, `install.sh`, `~/.zshrc.local` en mode 600 avec
    `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress` à y lancer, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de
    `datatalent` ; points tech-watch
    (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs
    fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-12-22 (fin d'après-midi). Les
  verdicts vivent dans `P2-hierarchisation.md` §5 et §8 ; ce qui suit
  n'en est que l'index.
  - **Greg** : ordre de la liste (T1 à T5) ; lancement des runs d'essai,
    7 puis un huitième sur Opus 5.6 ; **la dernière version d'Opus
    devient le modèle par défaut** ; rejeux sur Opus 5.6 seul, Fable 5.2
    sur déclencheur (V3, qui révise V1 rendu le même jour) ; effort
    `high` gardé à titre provisoire (V2) ; palier « milieu » des
    effectifs (V4) ; bras « sans emphase » conditionnel (V5) ; bras
    « version intégrée » à 20 runs avec garde-fou (V6) ; bras d'effort
    `medium` sur `/grill` et `/planning` (V7) ; interviews de `/prd`
    complètes (V8).
  - **Claude, signalées** : plan d'essai ramené de 9 à 7 runs utiles, les
    épinglages rendant deux runs sans objet ; extension de
    `block-force-push.sh` placée avant la correction de `block-rm-rf.sh`,
    par impact, en écart à l'ordre du rapport L6 ; point 10 ajouté à
    `tasks/insights-actions.md` dès le verdict V3 ; les §6.3 et §8 à §11
    de `P2-hierarchisation.md` ont été ajoutés en fin de fichier, les
    sections ne se suivent pas dans l'ordre des numéros, et les §6 et §9
    gardent des estimations d'avant les verdicts (le §11 fait foi).
  - **Claude, erreurs corrigées** : agents `dbt` et `tech-watch` dits
    servis par Opus 5.6 sans preuve (le run de `tech-watch` ne le montre
    pas) ; bras `medium` dit déjà présent dans `code-review`, alors que
    ce niveau y règle la profondeur de la revue, pas l'effort du modèle ;
    un renvoi interne faux dans la liste, corrigé avant présentation.

## Blocages

- Aucun. À savoir : la phase 3 représente environ 1 230 runs ; 160 runs
  courts avaient saturé la fenêtre d'usage de 5 heures en 35 minutes le
  2026-12-21, les rejeux s'étaleront sur de nombreuses fenêtres.
  `block-dbt.sh` bloque un script Python en heredoc dont le texte
  contient le mot : passer par l'outil d'édition ou un heredoc de `cat`.
