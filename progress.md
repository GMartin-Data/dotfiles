## Dernière mise à jour
Date : 2026-12-22 00:41 (amendé à 00:54 : décision D8)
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

---

## Checkpoint précédent — 2026-12-21 22:57
Session : d8fa5664-abaa-432d-9beb-d25095ae1690

## Tâches complétées

Sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié
par l'audit.**

- **Lot L1 clos.** Verdicts M1 à M4 rendus (`L1-permissions.md` §4.6,
  commit `fa3d065`) : `defaultMode` passe à `"auto"` en phase 3 (M1) ; hooks
  et règles `deny` conservés (M2) ; pas de bloc `autoMode` au départ (M3) ;
  pas d'exception pour les evals, Greg nomme le lancement (M4).
- **Condition de M1 remplie** (`3bb988a`) : quatre branches poussées, trois
  dépôts sans distant créés en privé sur GitHub puis poussés. Détail
  nominatif hors repo : `~/claude-audit-notes/couche-3-releve-2026-12-06.md`
  §8.
- **Lot L2 clos pour la phase 1** (`L2-claude-md.md`, commits `b544726` et
  `52f1849`) : 48 règles classées, 21 verdicts rendus. Cinq changements
  retenus pour la phase 3 (§7.1) : parenthèse « enforced by pre-commit »
  (C4), consigne d'entretien déplacée vers `~/dotfiles/CLAUDE.md` (C8),
  phrase de diagnostic de DN2 retirée (C11), ligne `.claudeignore` corrigée
  (C12), portée de la règle `structlog` (R1). Le reste est laissé tel quel.
- **Rejeu des evals `claude-md`** (`L2-evals-resultats.md`, `10588de`) :
  280 runs sur Opus 5.5 et Fable 5.2, deux bras, 71,11 USD, correction à
  l'aveugle par deux correcteurs. K3 est utile (8 et 9 échecs sur 10 sans la
  règle, 0 avec) ; DN2 ne montre aucun effet (2 sur 30 dans chaque bras sur
  Opus 5.5) ; SV1 : vérifier d'abord est acquis sans la règle, citer la
  commande dépend d'elle (10 sur 40 sans, 0 sur 40 avec, porté par
  Fable 5.2) ; les retraits de DN1 et DN5 tiennent.
- **Outillage du rejeu**, dans le dossier de l'audit : `run-l2-replay.sh`,
  `grade-l2-extract.py`, `grade-l2-merge.py`.
- **Vérifications documentaires** (`L2-claude-md.md` §9) :
  `includeGitInstructions` commande aussi l'instantané git ; Grep respecte
  `.gitignore` ; les accolades sont admises dans `paths:`.

## En cours

- **Audit, phase 1** : L0, L1 et L2 clos. L3 à L6 non commencés.
- **Non commité** : `claude/settings.json` (`autoCompactWindow` ajouté pour
  dix modèles, origine inconnue, hors audit) ; `zsh/.zshrc` (ligne
  `LC_MESSAGES` de Greg, depuis le 09/11).
- **Non poussé** : `3bb988a`, `b544726`, `10588de`, `52f1849`, et le commit
  de ce checkpoint.
- **Non reporté** : le journal et le statut de `plan.md` s'arrêtent au
  2026-12-04.

## Prochaines étapes

1. **L3** : commands, skills, templates, au grain D6 (`plan.md` §0). Y
   entrent les constats C1, C2, C3, S1 et S2 de
   `essai-doctor-prompt-audit.md` ; la correction du réglage d'effort sans
   effet dans quatre corpus d'evals (`plan.md` §3.7), avant tout rejeu ;
   modèle et effort comme paramètres des commandes d'eval (E10) ;
   l'emplacement de la ligne `.claudeignore` (C12) ; le format
   `(learned YYYY-MM)` prescrit par `/immunize` (C1). Démarrer dans un
   contexte neuf.
2. **Mettre à jour `plan.md`** : statut d'en-tête et journal (L1 clos, L2
   clos, rejeu), verdict du modèle par défaut à reporter aussi dans
   `L1-evaluation.md`.
3. **L4 à L6**, puis la hiérarchisation (phase 2), l'application un
   changement à la fois (phase 3) et L7. Candidates déjà versées à L6 :
   hook pour `/progress` (C6), `plan` avant `apply` (R8), contrôle du
   format des commits dans `dotfiles` (C4), deux renforts de la couche 1
   (`L1-permissions.md` §5.3), faux positif de `block-dbt.sh`, et
   `ruff-check.sh` qui renvoie une erreur bloquante sur « All checks
   passed! » (revu trois fois le 2026-12-21).
4. **Déjà décidé pour la phase 3** : `L1-effort.md` §4.8,
   `L1-epinglages.md` §6, modèle par défaut Opus 5.5
   (`L1-evaluation-resultats.md` §4.5), `L1-permissions.md` §4.6,
   `L2-claude-md.md` §7.1.
5. **Avant la phase 3** : trancher la question des liens
   `~/.claude/CLAUDE.md` et `~/.claude/settings.json` vers
   `~/dotfiles/claude/` (`plan.md` §0 bis). Avant de sortir la PR du
   brouillon : `/code-review` sur le diff.
6. **Revue du mode auto, cycle `/insights` du 2027-01-26** : M1, M3, C2 et
   C3. À relever : blocages récents, arrêts jugés inutiles, étapes
   enchaînées sans validation, questions de cadrage non posées.
7. **Couche 3, à décider par Greg**
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) : sauvegarde
   du dossier personnel (destination non choisie) ; `~/claude-audit-notes/`
   toujours hors git.
8. **Bac à sable** : si Greg le retient, essai par `/sandbox` dans un seul
   dépôt pendant une semaine (`L1-permissions.md` §6.7).
9. **Restes des evals** : vérifier l'isolation des runs (un dossier
   `skills/synced/` apparaît dans la config d'un run, le README du corpus
   annonce « zéro skill ») ; `candide-never-fills-gaps` à 0 run parfait sur
   6, cause inconnue. À retirer à la main, le hook bloquant `rm -rf` :
   `_failed/` et `_install-check/` de
   `~/.cache/dotfiles-evals/model-default-2026-12/`, et `_rate-limited/` de
   `~/.cache/dotfiles-evals/l2-replay-2026-12/`.
10. **Run de contrôle de l'agent `dbt`** (L4, phase 3) : compte Snowflake
    d'essai neuf, le moment venu seulement ; aucun appel `dbt` d'ici là.
11. **Sur cette branche** : si Greg travaille sur autre chose, repasser sur
    `main` d'abord ; un `/progress` fait sur `main` entrerait en conflit.
12. **Hors audit** : la crontab lance toutes les heures un script de
    `~/Documents/de/valid_tva` ; à vérifier par Greg.
13. **Items reconduits sans changement depuis quatre checkpoints**, à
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

- Track léger, sans ADR — session du 2026-12-21. Les verdicts vivent dans
  le dossier de l'audit ; ce qui suit n'en est que l'index.
  - **Greg** : M1 à M4 (`L1-permissions.md` §4.6) ; tri des dépôts à
    pousser, blocs A à D ; rejeu complet des evals, puis plan étendu
    (10 runs par cas, deux bras, montée à 30) et les trois montées
    (`L2-claude-md.md`, T2 bis) ; les 21 verdicts de L2 (§7) ; portée
    « code applicatif » pour `structlog` ; finir L2 avant le checkpoint.
  - **Claude, signalées** : script enveloppe plutôt qu'une modification du
    corpus ; règle de décision comparative ; montée à 30 des candidates au
    retrait, en ajout au plan validé ; critère secondaire de SV1 jugé sur
    les seuls runs neufs ; second correcteur sur Opus et arbitrages à
    l'aveugle ; proposition de réécriture C1 retirée.
  - **Claude, erreurs corrigées** : effectif de 3 runs choisi sans base
    statistique, relevé par Greg ; hypothèse de retrait de SV1 démentie par
    le rejeu ; « aucun outillage » pour rejouer DN1 et DN5, faux ; revue
    datée 2026-01-26 au lieu de 2027-01-26 ; première création des dépôts
    GitHub sans effet (variable `path` de zsh) ; montants écrits avec un
    symbole lu comme du LaTeX.

## Blocages

- Aucun. À savoir : 160 runs d'eval ont saturé la fenêtre d'usage de
  5 heures en 35 minutes le 2026-12-21.

---

## Checkpoint précédent — 2026-12-06 18:07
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
