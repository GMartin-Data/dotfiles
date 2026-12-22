## Dernière mise à jour
Date : 2026-12-22 15:36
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

---

## Checkpoint précédent — 2026-12-22 10:49
Session : 5f7fe9ec-1d69-4287-b9fd-83d6693ca14b

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié
par l'audit.**

- **Lot L3, skill `claude-md` et `claude/templates/`** (`L3-claude-md.md`,
  `f280b98`) : 15 verdicts, bilan pour la phase 3 en §7.1. Les plus lourds :
  l'instance, c'est Cruft ou PRD (CL1) ; question du track léger posée avant
  la Phase 3, y compris hors Cruft (CL3) ; Phases 3, 5 et 6 par dérogation
  en track léger, entières sinon, et `.claude/rules/` à `paths:` à la place
  de `.claude/reference/` (CL5) ; gabarit de sortie allégé (CL6).
- **`claude/templates/` : retrait complet décidé, au lot L7** (dossier,
  l. 68 de `install.sh`, lien `~/.claude/templates`, mentions des deux
  README). La skill ne les consomme pas ; aucun usage ailleurs (Greg).
- **Lot L3, skill `code-review`** (`L3-code-review.md`, `85aaef6`) :
  12 verdicts, bilan en §7.1. Argument de niveau gardé et nommé juste
  (CR1) ; exécution du code revu encadrée, `Bash` entier (CR2) ;
  conventions lues dans `~/.claude/rules/` au lieu d'être recopiées (CR3) ;
  rappel « pas un quitus » en clôture de toute revue (CR5) ; bras « version
  intégrée » d'une vingtaine de runs, sans engagement sur l'ADR-0010 (CR6).
- **Question de `plan.md` §3.7 résolue** : c'est la skill `code-review`
  maison qui s'exécute (17 lancements réels sur 17, transcripts du
  2026-11-24 au 2026-12-21).
- **Clé d'effort sans effet tranchée dans ses quatre corpus** (XR1 pour
  `code-review`). **Renvoi C12 de L2 clos** : pas de déplacement de la
  ligne `.claudeignore`.
- **`plan.md` mis à jour** (`32bdaf5`, puis `6e53af0` pour D9) : statut
  d'en-tête, §0, §3.7, journal.
- **Item à déclencheur ajouté** à `tasks/insights-actions.md` (« Ordre du
  jour reconduit », point 9) : audit léger des six skills.

## En cours

- **Audit, phase 1** : L0 à L3 clos. L3 : les 7 commands, les skills
  `claude-md` et `code-review` et les templates sont audités ; les six
  skills d'apprentissage et de veille sont sorties de l'audit (D9). L4 à
  L6 non commencés.
- **Non commité** : `claude/settings.json` (`autoCompactWindow` ajouté pour
  dix modèles, origine inconnue, hors audit) ; `zsh/.zshrc` (ligne
  `LC_MESSAGES` de Greg, depuis le 09/11).
- **Non poussé** : rien. Les commits de cette session sont poussés le
  2026-12-22, checkpoint et amendement compris.

## Prochaines étapes

1. **L4** : sous-agents `dbt` et `tech-watch`, descriptions d'outils du
   MCP `dbt-enveloppe`. Un rapport par agent, lecture de fichiers seule,
   aucun appel `dbt`. Démarrer dans un contexte neuf.
2. **Ordre de la suite** (`plan.md` §0) : L4, L5 (mémoire,
   `tasks/lessons-inbox.md`), L6 (hooks), phase 2, phase 3, L7. Aucune
   réécriture ni aucun jeu d'evals modifié avant la phase 3 ; seuls les
   runs d'essai peuvent se faire plus tôt.
3. **Phase 2 (hiérarchisation)** : fixer les effectifs de rejeu après un
   run d'essai par type de cas. Ordres de grandeur : 2 400 runs pour les
   sept commands, 720 pour `claude-md`, 360 pour `code-review` (environ
   200 USD), soit de l'ordre de 3 500 runs. Principe : 30 runs par cas,
   par bras et par modèle pour un cas qui juge une réécriture, 10 pour une
   garde, montée à 30 au premier échec. Y entrent aussi : l'A/B « avec et
   sans emphase » de `/planning` (`L3-planning.md` PN5) ; les cas à un tour
   portables au runner officiel et la règle « `runs: 3` minimum » de
   l'ADR-0016 (`L3-adr.md` T3) ; l'isolation des sessions d'eval de
   `/immunize` (`L3-immunize.md` XM3) ; les réductions de bras « avant »
   notées en `L3-claude-md.md` et `L3-code-review.md` (verdicts
   d'effectifs).
4. **Contraintes d'ordre pour la phase 3** : CR3 de `code-review` avant ou
   avec R1 de L2 ; CL7 de `claude-md` après CA1 de `/catchup` ; outillage
   des corpus (XL1, XR1) et bras « avant » avant tout changement de skill.
5. **À soumettre à Greg avant inscription, en phase 3** : les six attentes
   du composite `triage-complet` (`L3-immunize.md` XM2) ; le texte des
   amorces des evals de `/adr` (`L3-adr.md` XA3).
6. **Hors `claude/`, décidé pour la phase 3** : un ADR qui raffine la
   décision D6 de l'ADR-0015 (`L3-immunize.md` M1) ; la convention ADR
   (`L3-adr.md` A1, A2) ; le README de `claude/evals/claude-md/` comme
   protocole permanent de la porte de promotion (`L3-immunize.md` M2).
7. **Candidates versées à L6** : hook pour `/progress` (C6 de L2) et
   rotation de sa fenêtre glissante par script (`L3-progress-catchup.md`
   PR2) ; `plan` avant `apply` (R8) ; contrôle du format des commits dans
   `dotfiles` (C4) ; deux renforts de la couche 1 (`L1-permissions.md`
   §5.3) ; faux positif de `block-dbt.sh` (revu le 2026-12-22 : un script
   Python contenant le mot est bloqué) ; `ruff-check.sh` qui renvoie une
   erreur bloquante sur « All checks passed! » (revu trois fois le
   2026-12-22) ; frontière avec les hooks de la skill `code-review`
   (`L3-code-review.md` CR7). **Versé à L7** : retrait de
   `claude/templates/` (`L3-claude-md.md` TP1).
8. **Déjà décidé pour la phase 3** : `L1-effort.md` §4.8,
   `L1-epinglages.md` §6, modèle par défaut Opus 5.5
   (`L1-evaluation-resultats.md` §4.5), `L1-permissions.md` §4.6,
   `L2-claude-md.md` §7.1, et le §7.1 des huit rapports L3.
9. **Avant la phase 3** : trancher la question des liens
   `~/.claude/CLAUDE.md` et `~/.claude/settings.json` vers
   `~/dotfiles/claude/` (`plan.md` §0 bis). Avant de sortir la PR du
   brouillon : `/code-review` sur le diff.
10. **Revue du mode auto, cycle `/insights` du 2027-01-26** : M1, M3, C2 et
    C3. À relever : blocages récents, arrêts jugés inutiles, étapes
    enchaînées sans validation, questions de cadrage non posées.
11. **Couche 3, à décider par Greg**
    (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) : sauvegarde
    du dossier personnel (destination non choisie) ; `~/claude-audit-notes/`
    toujours hors git.
12. **Bac à sable** : si Greg le retient, essai par `/sandbox` dans un seul
    dépôt pendant une semaine (`L1-permissions.md` §6.7).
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
15. **Run de contrôle de l'agent `dbt`** (L4, phase 3) : compte Snowflake
    d'essai neuf, le moment venu seulement ; aucun appel `dbt` d'ici là.
16. **Sur cette branche** : si Greg travaille sur autre chose, repasser sur
    `main` d'abord ; un `/progress` fait sur `main` entrerait en conflit.
17. **Hors audit** : la crontab lance toutes les heures un script de
    `~/Documents/de/valid_tva` ; à vérifier par Greg.
18. **Items reconduits sans changement depuis six checkpoints**, à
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

- Track léger, sans ADR — session du 2026-12-22. Les verdicts vivent dans
  les rapports ; ce qui suit n'en est que l'index.
  - **Greg** : les 27 verdicts des deux dossiers, en §7 de
    `L3-claude-md.md` et de `L3-code-review.md` ; retrait de
    `pro-banking.md`, sur le fait qu'il ne sert sur aucune autre machine ;
    lecture des commandes d'exécution de ses 17 revues autorisée ; effectifs
    de rejeu renvoyés à la phase 2 ; **D9** (`plan.md` §0) : les six skills
    d'apprentissage et de veille sortent de l'audit, chacune recevant son
    `/doctor prompt-audit` le jour où elle est modifiée ou se comporte mal
    (`tasks/insights-actions.md`, point 9).
  - **Greg, verdicts revus sur fait nouveau** : CR1 (son objection sur les
    revues `high` a conduit au relevé de l'effort et des tokens) ; CR2,
    exécution (interdiction d'abord retenue, remplacée par un encadrement
    après le relevé des exécutions).
  - **Claude, signalées** : question du track léger placée avant la
    Phase 3, sauf réponse déjà donnée à la gate ; copie de l'arbre de la
    Phase 11 remplacée par un renvoi ; mot « complet » retiré de la l. 11
    de la skill `claude-md` ; lignes de contrat `#### Test` ajoutées avec
    chaque changement, pas avant le bras « avant » ; relevé d'usage de
    `code-review` par comptage dans les transcripts de quatre dépôts.
  - **Claude, erreurs corrigées** : conseil de refaire `/progress` et
    `/clear` alors que le contexte était déjà neuf ; reste « PRD sans
    Cruft » non vu dans la recommandation de CL1, repris en CL2 ; corpus
    annoncé comme contrôle de la restriction de `Bash` (CL8), alors que
    ses cas accordent `Bash` entier ; première rédaction de CR1 (effet du
    niveau dit « non défini ») ; exposé de CR2 présentant l'exécution comme
    un épisode isolé, démenti par le relevé (13 revues sur 17).

## Blocages

- Aucun. À savoir : 160 runs d'eval ont saturé la fenêtre d'usage de
  5 heures en 35 minutes le 2026-12-21 ; les rejeux des phases 2 et 3, de
  l'ordre de 3 500 runs, devront s'étaler sur de nombreuses fenêtres.

---

## Checkpoint précédent — 2026-12-22 00:41 (amendé à 00:54 : décision D8)
Session : 401e4538-53c1-4d40-bc4e-7e1f47ba5e4e

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié
par l'audit.**

- **Lot L3, les sept commands auditées et tranchées**, un rapport par
  dossier, verdicts rendus un par un, bilan pour la phase 3 en §7.1 de
  chaque rapport : `L3-prd.md` (`a5914cd`), `L3-planning.md` (`787bcf1`),
  `L3-grill.md` (`b106297`), `L3-immunize.md` (`041b54b`), `L3-adr.md`
  (`0e3ac90`), `L3-progress-catchup.md` (`fdccaf6`).
- **Constats les plus lourds** : `/planning` lit encore le PRD d'avant
  l'ADR-0013 ; `/grill` cherche `prd.md` en minuscules alors que `/prd`
  écrit `PRD.md` ; le template de `/adr` ignore `Extends`, la relation la
  plus utilisée du repo ; les corpus de `/planning` et de `/adr` n'ont
  jamais été exécutés ; la porte de promotion de `/immunize` renvoie encore
  au protocole à 1 run par configuration.
- **Clé d'effort sans effet** (`plan.md` §3.7) tranchée dans trois des
  quatre corpus (`prd`, `grill`, `immunize`) : modèle et effort en
  paramètres, corpus sur Opus 5.5 et Fable 5.2. Reste `code-review`.
- **`plan.md` mis à jour** (`1735c9e`) : statut d'en-tête et journal du
  2026-12-04 au 2026-12-22 ; verdict du modèle par défaut reporté dans
  `L1-evaluation.md`.
- **Mémoire ajoutée** : `feedback_statistical_robustness` (effectifs larges
  et justifiés pour tout A/B ou rejeu).

## En cours

- **Audit, phase 1** : L0, L1 et L2 clos. L3 : les 7 commands closes ;
  restent les 8 skills et `claude/templates/`. L4 à L6 non commencés.
- **Cadrage de la suite, tranché par Greg le 2026-12-22** (`plan.md` §0,
  D8) : le plan reste en trois phases, sans découpage en tranches ; tous
  les lots sont audités avant la phase 2. Dans L3, `claude-md` et
  `code-review` sont audités comme les commands ; les six skills
  d'apprentissage et de veille le sont en version légère.
- **Non commité** : `claude/settings.json` (`autoCompactWindow` ajouté pour
  dix modèles, origine inconnue, hors audit) ; `zsh/.zshrc` (ligne
  `LC_MESSAGES` de Greg, depuis le 09/11).
- **Non poussé** : rien. Les commits de cette session sont poussés le
  2026-12-22, checkpoint et amendements compris.

## Prochaines étapes

1. **L3, skills du workflow, au grain des commands** (un dossier à la
   fois, verdicts un par un) : skill `claude-md` (avec `claude/templates/`
   et l'emplacement de la ligne `.claudeignore`, renvoi C12 de L2), puis
   skill `code-review` (clé d'effort sans effet dans son corpus ; savoir
   laquelle s'exécute, de la skill maison ou du `/code-review` intégré,
   `plan.md` §3.7). Démarrer dans un contexte neuf.
2. **L3, les six autres skills, en version légère (D8)** : `teach`,
   `feynman-mentor`, `dp-coach`, `code-mentor`, `tech-watch`,
   `coach-pedagogique`. Un `/doctor prompt-audit` par dossier, les deux
   cibles Fable 5.2 et Opus 5.5 nommées dans la demande, rapport contrôlé
   (citations aux lignes annoncées, datation, affirmations de fait),
   verdicts groupés. Pour `code-mentor`, le rapport existe déjà
   (`essai-doctor-prompt-audit.md`, cible Fable 5.2 seule).
3. **Ordre de la suite, confirmé le 2026-12-22** : L3 (points 1 et 2),
   puis L4 (sous-agents `dbt` et `tech-watch`, descriptions d'outils du
   MCP `dbt-enveloppe`), L5 (mémoire, `tasks/lessons-inbox.md`), L6
   (hooks), puis la phase 2. Aucune réécriture ni aucun jeu d'evals
   modifié avant la phase 3. Seuls les runs d'essai peuvent se faire plus
   tôt : ils ne modifient rien.
   **Phase 2 (hiérarchisation)** : fixer les effectifs de rejeu après un
   run d'essai par type de cas. Ordre de grandeur pour les sept commands :
   2 400 runs (principe : 30 runs par bras et par modèle pour un cas qui
   juge une réécriture, 10 pour une garde, montée à 30 au premier échec).
   Y entrent aussi : l'A/B « avec et sans emphase » de `/planning`
   (`L3-planning.md` PN5) ; les cas à un tour portables au runner officiel
   et la règle « `runs: 3` minimum » de l'ADR-0016 (`L3-adr.md` T3) ;
   l'isolation des sessions d'eval de `/immunize` (`L3-immunize.md` XM3).
4. **À soumettre à Greg avant inscription, en phase 3** : les six attentes
   du composite `triage-complet` (`L3-immunize.md` XM2) ; le texte des
   amorces des evals de `/adr` (`L3-adr.md` XA3).
5. **Hors `claude/`, décidé pour la phase 3** : un ADR qui raffine la
   décision D6 de l'ADR-0015, avant de toucher `/immunize` et la matrice
   (`L3-immunize.md` M1) ; la convention ADR (`L3-adr.md` A1, A2) ; le
   README de `claude/evals/claude-md/` comme protocole permanent de la
   porte de promotion (`L3-immunize.md` M2).
6. **L4 à L6**, puis l'application un changement à la fois (phase 3) et
   L7. Candidates déjà versées à L6 : hook pour `/progress` (C6 de L2) et
   rotation de sa fenêtre glissante par script (`L3-progress-catchup.md`
   PR2) ; `plan` avant `apply` (R8) ; contrôle du format des commits dans
   `dotfiles` (C4) ; deux renforts de la couche 1 (`L1-permissions.md`
   §5.3) ; faux positif de `block-dbt.sh` ; `ruff-check.sh` qui renvoie
   une erreur bloquante sur « All checks passed! ».
7. **Déjà décidé pour la phase 3** : `L1-effort.md` §4.8,
   `L1-epinglages.md` §6, modèle par défaut Opus 5.5
   (`L1-evaluation-resultats.md` §4.5), `L1-permissions.md` §4.6,
   `L2-claude-md.md` §7.1, et le §7.1 des six rapports L3.
8. **Avant la phase 3** : trancher la question des liens
   `~/.claude/CLAUDE.md` et `~/.claude/settings.json` vers
   `~/dotfiles/claude/` (`plan.md` §0 bis). Avant de sortir la PR du
   brouillon : `/code-review` sur le diff.
9. **Revue du mode auto, cycle `/insights` du 2027-01-26** : M1, M3, C2 et
   C3. À relever : blocages récents, arrêts jugés inutiles, étapes
   enchaînées sans validation, questions de cadrage non posées.
10. **Couche 3, à décider par Greg**
    (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) : sauvegarde
    du dossier personnel (destination non choisie) ; `~/claude-audit-notes/`
    toujours hors git.
11. **Bac à sable** : si Greg le retient, essai par `/sandbox` dans un seul
    dépôt pendant une semaine (`L1-permissions.md` §6.7).
12. **Restes des evals** : vérifier l'isolation des runs du corpus
    `claude-md` (un dossier `skills/synced/` apparaît dans la config d'un
    run, le README annonce « zéro skill ») ; effort réellement appliqué par
    `claude plugin eval`, non vérifié ; `candide-never-fills-gaps` à 0 run
    parfait sur 6, cause inconnue. À retirer à la main, le hook bloquant
    `rm -rf` : `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, et `_rate-limited/`
    de `~/.cache/dotfiles-evals/l2-replay-2026-12/`.
13. **Petite correction à faire** : `L1-epinglages.md` écrit « 12 evals »
    pour `immunize` (E4) et « 8 evals » pour `grill` (E5) ; ce sont des
    nombres de fichiers, les corpus comptent 5 et 6 evals.
14. **Run de contrôle de l'agent `dbt`** (L4, phase 3) : compte Snowflake
    d'essai neuf, le moment venu seulement ; aucun appel `dbt` d'ici là.
15. **Sur cette branche** : si Greg travaille sur autre chose, repasser sur
    `main` d'abord ; un `/progress` fait sur `main` entrerait en conflit.
16. **Hors audit** : la crontab lance toutes les heures un script de
    `~/Documents/de/valid_tva` ; à vérifier par Greg.
17. **Items reconduits sans changement depuis cinq checkpoints**, à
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

- Track léger, sans ADR — session du 2026-12-21 au 2026-12-22. Les verdicts
  vivent dans les rapports ; ce qui suit n'en est que l'index.
  - **Greg** : les 48 verdicts de L3, en §7 des six rapports ; effectifs de
    rejeu renvoyés à la phase 2, après runs d'essai ; protocole de L2
    repris comme protocole permanent de la porte de promotion ; clôture de
    session avant les skills ; **D8** (`plan.md` §0) : plan maintenu en
    trois phases, six skills en version légère.
  - **Claude, signalées** : « phase 3 » lu comme « lot L3 », confirmé par
    Greg ; verdicts d'effectif placés après les verdicts de fond dans
    chaque dossier ; `progress` et `catchup` rendus dans un seul rapport ;
    une candidate à l'entrée restée ambiguë après 30 runs n'entre pas
    (proposé, accepté) ; verdicts non rouverts après la lecture de
    l'ADR-0016, auxquels ils sont conformes ; découpage en tranches
    instruit à la demande de Greg (ordre recommandé par Claude, risque
    jugé faible), non retenu.
  - **Claude, erreurs corrigées** : l'ADR-0016 n'a été lu qu'au cinquième
    dossier, les quatre premiers rapports ne le citent pas ; décompte des
    pins (« 7 commands et skills ») rectifié avant commit ; formulation du
    journal de `plan.md` sur les quatre corpus rectifiée avant commit.

## Blocages

- Aucun. À savoir : 160 runs d'eval ont saturé la fenêtre d'usage de
  5 heures en 35 minutes le 2026-12-21 ; les rejeux de la phase 2 devront
  s'étaler sur plusieurs fenêtres.
