## Dernière mise à jour
Date : 2026-12-22 18:37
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

---

## Checkpoint précédent — 2026-12-22 15:36
Session : 68211754-56bc-4dda-bc62-22c15227c848

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié
par l'audit.**

- **Lot L4, les deux agents** : `L4-dbt.md` (`2698e20`, 6 verdicts) et
  `L4-tech-watch.md` (`c926107`, 5 verdicts), bilan en §7.1 de chacun.
  Lecture de fichiers seule, aucun appel dbt, aucune veille lancée.
- **Lot L5, mémoire et inbox** : `L5-memoire.md` (`2f0fbb3`, 10 verdicts,
  bilan en §7.1). 16 fiches : 8 gardées, 7 réécrites, 1 retirée. Le
  triage de l'inbox est inscrit à l'ordre du jour du cycle du 2026-12-26
  (`tasks/insights-actions.md`, `db94af8`).
- **Lot L6, hooks** : `L6-hooks.md` (`900d4a7`, 11 verdicts, bilan en
  §8.1). Les cinq hooks rejoués par charges JSON ; comptage par script
  dans les 12 transcripts du projet. Aucune règle en prose ne devient un
  hook ; F4 de l'audit d'août est clos.
- **`plan.md`** : statut d'en-tête et journal à jour pour L4, L5 et L6
  (`f07f114`, `c942ed3`, `6b54a87`) ; question du bac à sable inscrite au
  journal.
- **Phase 1 close le 2026-12-22** : L0 à L6 audités et tranchés.

## En cours

- **Audit** : phase 1 close. Phase 2 non commencée.
- **Non commité** : `claude/settings.json` (`autoCompactWindow` ajouté pour
  dix modèles, origine inconnue, hors audit) ; `zsh/.zshrc` (ligne
  `LC_MESSAGES` de Greg, depuis le 09/11).
- **Non poussé** : rien. Les commits de cette session sont poussés le
  2026-12-22, checkpoint compris.

## Prochaines étapes

1. **Phase 2 (hiérarchisation)**, dans un contexte neuf : une seule liste
   de tous les verdicts, tous lots confondus (`plan.md` §5.1 et §6), puis
   les effectifs de rejeu définitifs après un run d'essai par type de cas.
   Matière : `L1-effort.md` §4.8, `L1-epinglages.md` §6,
   `L1-evaluation-resultats.md` §4.5, `L1-permissions.md` §4.6,
   `L2-claude-md.md` §7.1, le §7.1 des huit rapports L3, de `L4-dbt.md`,
   de `L4-tech-watch.md` et de `L5-memoire.md`, le §8.1 de `L6-hooks.md`.
2. **Effectifs, ordres de grandeur** : 2 400 runs pour les sept commands,
   720 pour `claude-md`, 360 pour `code-review` (environ 200 USD) ; une
   centaine pour l'agent `dbt` (15 à 25 USD hors crédits Snowflake) ;
   30 runs par bras pour le scénario « serveur absent » et 10 par sonde
   pour `tech-watch` (55 à 65 USD). Principe : 30 runs par cas, par bras
   et par modèle pour un cas qui juge une réécriture, 10 pour une garde,
   montée à 30 au premier échec. Y entrent aussi : l'A/B « avec et sans
   emphase » de `/planning` (`L3-planning.md` PN5) ; les cas à un tour
   portables au runner officiel et la règle « `runs: 3` minimum » de
   l'ADR-0016 (`L3-adr.md` T3) ; l'isolation des sessions d'eval de
   `/immunize` (`L3-immunize.md` XM3) ; les réductions de bras « avant »
   notées en `L3-claude-md.md` et `L3-code-review.md`.
3. **Ordre de la suite** (`plan.md` §0) : phase 2, phase 3, L7. Aucune
   réécriture ni aucun jeu d'evals modifié avant la phase 3 ; seuls les
   runs d'essai peuvent se faire plus tôt.
4. **Contraintes d'ordre pour la phase 3** : CR3 de `code-review` avant ou
   avec R1 de L2 ; CL7 de `claude-md` après CA1 de `/catchup` ; outillage
   des corpus (XL1, XR1) et bras « avant » avant tout changement de skill ;
   `effort: medium` de l'agent `tech-watch` avant le changement de modèle
   par défaut, ou avec lui (TW4) ; compte Snowflake d'essai neuf et bras
   « avant » de l'agent `dbt` avant tout changement de `dbt.md` (DX1) ;
   copie datée du dossier de mémoire avant sa première modification
   (`L5-memoire.md` T1) ; fiche `user_model_tier_strategy` réécrite dans
   le même pas que le changement de modèle par défaut (ME3) ; tests des
   hooks avant toute correction, une correction à la fois (HK5) ; règles
   `ask` terraform dans le même pas que le mode auto (PH2) ;
   `onFailure: "block"` en dernier, après relecture de la page des hooks
   à la source et essai (HK5).
5. **À soumettre à Greg avant inscription, en phase 3** : les six attentes
   du composite `triage-complet` (`L3-immunize.md` XM2) ; le texte des
   amorces des evals de `/adr` (`L3-adr.md` XA3).
6. **Hors `claude/`, décidé pour la phase 3** : un ADR qui raffine la
   décision D6 de l'ADR-0015 (`L3-immunize.md` M1) ; la convention ADR
   (`L3-adr.md` A1, A2) ; le README de `claude/evals/claude-md/` comme
   protocole permanent de la porte de promotion (`L3-immunize.md` M2).
7. **Versé à L7** : retrait de `claude/templates/` (`L3-claude-md.md`
   TP1), avec la phrase des fiches de mémoire qui en parle (ME1) ;
   `claude/README.md` l. 133, 136, 137 (L4) et l. 143-146 (L6) ; recette
   de purge de la fiche `project_converting_temperatures_keep` (HK3).
8. **Avant la phase 3** : trancher la question des liens
   `~/.claude/CLAUDE.md` et `~/.claude/settings.json` vers
   `~/dotfiles/claude/` (`plan.md` §0 bis). Avant de sortir la PR du
   brouillon : `/code-review` sur le diff.
9. **Cycle `/insights` du 2026-12-26** : triage de l'inbox par `/immunize`
   (`L5-memoire.md` LI1, inscrit à l'ordre du jour) ; y déplacer aussi les
   items du point 18.
10. **À la main de Greg** : un coup d'œil à
    `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` avant le
    retrait de la fiche `reference_tokens_vs_performance` (ME6) ; la
    revisite du repo Pocock, à échéance sans date de fin ; la question
    restée sans réponse de `L4-dbt.md` T3 (l'agent `dbt` a-t-il servi sur
    un vrai projet depuis octobre ?).
11. **Revue du mode auto, cycle `/insights` du 2027-01-26** : M1, M3, C2 et
    C3. À relever : blocages récents, arrêts jugés inutiles, étapes
    enchaînées sans validation, questions de cadrage non posées. S'y
    tranchent aussi la question du bac à sable (journal de `plan.md`,
    `L1-permissions.md` §6 ; voie d'essai : `/sandbox` dans un seul dépôt
    pendant une semaine) et les quatre renforts de la couche 1 non retenus
    (`L1-permissions.md` §5.3, `L6-hooks.md` PH5).
12. **Couche 3, à décider par Greg**
    (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) : sauvegarde
    du dossier personnel (destination non choisie) ; `~/claude-audit-notes/`
    toujours hors git.
13. **Restes des evals** : vérifier l'isolation des runs du corpus
    `claude-md` (un dossier `skills/synced/` apparaît dans la config d'un
    run ; il contient une skill `conventions-interview`, ancêtre de
    `claude-md`, relevée dans `L3-claude-md.md` §8) ; effort réellement
    appliqué par `claude plugin eval`, non vérifié ;
    `candide-never-fills-gaps` à 0 run parfait sur 6, cause inconnue. À
    retirer à la main, le hook bloquant `rm -rf` : `_failed/` et
    `_install-check/` de `~/.cache/dotfiles-evals/model-default-2026-12/`,
    et `_rate-limited/` de `~/.cache/dotfiles-evals/l2-replay-2026-12/`.
14. **Petite correction à faire** : `L1-epinglages.md` écrit « 12 evals »
    pour `immunize` (E4) et « 8 evals » pour `grill` (E5) ; ce sont des
    nombres de fichiers, les corpus comptent 5 et 6 evals.
15. **Run de contrôle de l'agent `dbt`** (phase 3) : le compte Snowflake
    d'essai neuf se crée au début de la phase 3 ; aucun appel dbt d'ici là.
16. **Sur cette branche** : si Greg travaille sur autre chose, repasser sur
    `main` d'abord ; un `/progress` fait sur `main` entrerait en conflit.
17. **Hors audit** : la crontab lance toutes les heures un script de
    `~/Documents/de/valid_tva` ; à vérifier par Greg.
18. **Items reconduits sans changement depuis sept checkpoints**, à
    déplacer dans `tasks/insights-actions.md` (« Ordre du jour reconduit »)
    au cycle du 2026-12-26 : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull`
    dotfiles et explain, `install.sh`, `~/.zshrc.local` en mode 600 avec
    `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress` à y lancer, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de
    `datatalent` ; points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5
    Phase 4) ; purge des logs fuités (`YOUTUBE_API_KEY`, révisions ≤
    `00008`).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-12-22 (après-midi). Les verdicts
  vivent dans les rapports ; ce qui suit n'en est que l'index.
  - **Greg** : les 32 verdicts de L4, L5 et L6 (§7 de `L4-dbt.md`,
    `L4-tech-watch.md`, `L5-memoire.md` ; §8 de `L6-hooks.md`) ; exception
    à D9 pour une ligne de la skill `tech-watch` (TW2) ; règle par défaut
    de D3 levée pour les règles `ask` terraform (PH2) ; `-f` seul relâché
    dans `block-rm-rf.sh`, la contrainte visant le récursif (HK3) ;
    comptage par script dans les transcripts du projet autorisé, nombres
    seuls ; L5 et L6 menés dans la même session que L4.
  - **Greg, pistes non ouvertes** : question du bac à sable, à trancher au
    cycle du 2027-01-26 (journal de `plan.md`) ; hook à seuils de contexte
    (40 % et 60 %), dormante, sans date ni déclencheur (`L6-hooks.md` PH1).
  - **Claude, signalées** : « Poursuivons » puis « On reprend » lus comme
    des accords, dits comme tels ; premier commit en échec sur la
    signature GPG, repris sans la contourner ; F4 lu comme une « reprise
    des flags d'audit » pour le verser à L6.
  - **Claude, erreurs corrigées** : contexte neuf dit exigé par le plan
    pour L5, alors que la consigne de `progress.md` portait sur L4 ;
    verdict HK3 inscrit avant que Greg l'ait rendu (édition refusée par
    Greg, question reposée après explication) ; une ligne du journal de L4
    corrigée avant commit (limite attribuée aux deux rapports au lieu d'un).

## Blocages

- Aucun. À savoir : 160 runs d'eval ont saturé la fenêtre d'usage de
  5 heures en 35 minutes le 2026-12-21 ; les rejeux des phases 2 et 3
  devront s'étaler sur de nombreuses fenêtres. Jusqu'à la phase 3,
  `block-dbt.sh` bloque un script Python en heredoc dont le texte contient
  le mot : passer par l'outil d'édition ou un heredoc de `cat`.
