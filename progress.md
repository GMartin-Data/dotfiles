## Dernière mise à jour
Date : 2026-12-22 23:39
Session : e8bfd946-a9d5-44b6-87c7-f1dd505c9afd

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit :
`tasks/model-evolution-2026-11/`. Détail : journal de `plan.md` (§8) et
`claude/evals/code-review/README.md`.

- **Rang 4, item 16 clos. Skill `code-review` : paire fermée.** 30 runs sur 30
  sans échec avant, 30 sur 30 après : aucune régression visible, aucun gain
  mesurable (Opus 5.6 respectait déjà ce que les changements écrivent).
- **Outillage XR2 et CR6** (`1362f0a`, `f404933`) : cas `enriched`, `benign`,
  `fix`, `medium` ; `HOME` isolé par run ; `grade.py` (deux juges) ; variante
  `builtin`.
- **Changements** : CR2 (`e27efd7`), CR3 avec L2:R1 (`5124bfe`), CR1
  (`a64c14f`), CR5 (`b99cb5b`), CR4 (`1e4a299`), PH6 (`0d934cd`).
- **Mesures descriptives** : le niveau `medium` ne change presque rien sur ce
  diff ; la version intégrée n'affiche jamais D4 ni D5, mais trouve D4 20 fois
  sur 20 et le masque (`nit`).
- **Coût** : environ 42 USD, dont 10 de juges, contre 38 estimés sans les
  juges ; usage hebdomadaire de 16 % à 18 % (relevés de Greg).

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 :
  items 14, 15 et 16 clos, item 17 non ouvert. Aucune paire avant/après
  ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 17, `/planning`**, dans une session neuve
   (`L3-planning.md` ; ligne 17 de `P2-hierarchisation.md` §3 et §11) :
   outillage et cas (XN2 à XN5), bras « avant », puis changements un à un (PN1,
   PN2, PN4, PN3, PN6, E6), bras « après », bras effort `medium` (V7). 145 runs,
   38 USD estimés sans les juges ; compter 45 à 60 USD. A/B des emphases (PN5) :
   conditions en V5.
2. **Suite du rang 4** (`P2-hierarchisation.md` §3) : `/adr`, `/grill`, skill
   `claude-md`, `/prd`. Une surface par session. CL7 débloqué, CA1 étant fait.
   Puis rang 5 (agents), rang 6 (mémoire, intercalable), rang 7 (`onFailure`),
   rang 8 (clôture, `/code-review` avant de sortir la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run
     s'arrête quand la clé GPG est verrouillée ;
   - surface qui cite `~/.claude` ou `~/dotfiles` en toutes lettres : isoler
     `HOME`, pas seulement `CLAUDE_CONFIG_DIR` ;
   - donner aux juges le code ou les fichiers dont le critère dépend (faux
     positif de `fix-r5`) ; relire tout échec avant de monter un effectif ;
   - ne jamais modifier en place un script bash en cours d'exécution : écrire à
     côté, puis renommer ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les
     commands qui injectent du shell et refuse les liens physiques de
     `mcp/dbt-enveloppe/.venv`, donc lancer sur une copie sans `.venv` ; les
     trois cas de `claude-md-skill` appellent `/claude-md` sans le préfixe
     `dotfiles:`, à contrôler à l'item 20.
4. **Limites connues, non corrigées** :
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ;
     `--include-nits` non essayé sur la version intégrée ;
   - `/immunize` (README du corpus) : dans `triage-complet`, le verdict à trois
     issues n'est jugé clair par les deux juges que 7 fois sur 10 ; la
     formulation d'une candidate globale n'est pas toujours conservée après la
     séance. Les corriger demande de rejouer des runs.
5. **À la main de Greg** : compte Snowflake d'essai (0.5, bloque le rang 5,
   agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque
   ME6) ; `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ;
   `/effort status` sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock
   (échéance sans date) ; l'agent `dbt` a-t-il servi depuis octobre ?
   (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du
   dossier personnel, notes hors git) ; délégation de la signature GPG des
   commits (évoquée, sans décision) ; versionner ou non
   `~/.claude/keybindings.json` (une ligne dans `install.sh`).
6. **Points ouverts de la phase 2, sans verdict**
   (`P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : modèle servant un
   agent épinglé `model: opus` ; alias `sonnet` (juges désignés par
   identifiant pour `/catchup`, `/immunize` et `code-review`, les autres corpus
   restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de
   premier tour (~0,22 USD) ; effort appliqué par `claude plugin eval`.
7. **Phase 3 hors `claude/`** : convention ADR (`L3-adr.md` A1, A2).
8. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de
   mémoire ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de
   purge de `project_converting_temperatures_keep` (HK3).
9. **Restes des evals** : isolation du corpus `claude-md`
   (`L3-claude-md.md` §8) ; `candide-never-fills-gaps` à 0 sur 6, cause
   inconnue ; à retirer à la main `_failed/` et `_install-check/` de
   `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
   `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/`
   et `source-*`, dans `immunize-2026-12/` le dossier `check-m1/` (run raté),
   et sous `/tmp` `tmp.sj4gCQLVwp/` (test à blanc du bras `builtin`),
   `prd-eval-*`, `grill-eval-*`, `planning-eval-*` et `claude-eval-*`.
10. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8
    « evals » pour `immunize` et `grill` (ce sont des fichiers : 5 et 6
    evals) ; mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
11. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`,
    item 1) : triage de l'inbox, sourcing à la sortie d'un modèle, et y
    déplacer les items du point 13.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et
    `terraform -chdir=… apply` non couvert par la règle (déduit, non essayé).
13. **Items reconduits depuis treize checkpoints** : chantier mods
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

- Aucun ADR créé ni modifié. ADR-0010 non rouvert (CR6), mais sa prémisse
  « ignore mes conventions » n'est plus exacte telle quelle.
- Portée session, sans ADR :
  - **Greg** : bras « après » à 10 runs par cas au lieu de 20 (cas devenus des
    gardes) ; CR1, CR5, CR4 et PH6 rédigés à la suite, contrôlés par le seul
    bras « après » ; CR3 et R1 dans un même commit.
  - **Claude, signalées** : `HOME` isolé par run ; « jamais print() » retiré du
    `CLAUDE.md` de la fixture (il contredisait T9) ; dans la skill, « aucun
    fichier du dépôt », dossier temporaire à défaut de scratchpad, et fichier de
    règles absent à signaler ; seul `fix-r5` recorrigé après la correction de
    `grade.py`.

## Blocages

- Aucun pour l'item 17. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de
  la fiche par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une
  commande entière si elle contient leur motif, heredoc compris : écrire par
  l'outil d'édition.

---

## Checkpoint précédent — 2026-12-22 23:04
Session : dbfee517-ab6f-43bf-83fa-3e3090a40079

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit :
`tasks/model-evolution-2026-11/`. Détail : journal de `plan.md` (§8) et
`claude/evals/immunize/README.md`.

- **Rang 4, item 15 clos. `/immunize` : paire fermée.** Porte globale 0/5
  avant, 20/20 après ; cinq gardes à 10/10 des deux côtés.
- **Outillage XM1 à XM3** (`1f6c4ba`, `d6645bd`) : un `HOME` isolé par run,
  modèle et effort en paramètres, `run-campaign.sh`, `grade.py`, entrée
  `triage-complet`.
- **Changements** : M1 (`0806df1`), M2 (`61814b6`), M3 (`8d29355`),
  M4 (`2b19766`), E4 (`94bd76e`), un contrôle chacun.
- **Coût** : environ 61 USD contre 38 estimés ; usage hebdomadaire de 13 % à
  16 % (relevés de Greg).

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 :
  items 14 et 15 clos, item 16 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 16, skill `code-review`**, dans une session neuve
   (`L3-code-review.md` ; ligne 16 de `P2-hierarchisation.md` §3 et §11) :
   outillage et cas (XR1, XR2, CR6), bras « avant », puis changements un à un
   (CR2, CR3 avec L2:R1, CR1, CR5, CR4, PH6), bras « après ». 110 runs, 38 USD
   estimés, à recaler au bras « avant » : l'estimation ne compte pas les juges.
   Bras « version intégrée » : le premier run tourne seul, retour vers Greg
   s'il dépasse 1 USD (V6).
2. **Suite du rang 4** (`P2-hierarchisation.md` §3) : `/planning`, `/adr`,
   `/grill`, skill `claude-md`, `/prd`. Une surface par session. CL7
   débloqué, CA1 étant fait. Puis rang 5 (agents), rang 6 (mémoire,
   intercalable), rang 7 (`onFailure`), rang 8 (clôture, `/code-review` avant
   de sortir la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run
     s'arrête quand la clé GPG est verrouillée ;
   - command qui cite `~/.claude` en toutes lettres : isoler `HOME`, pas
     seulement `CLAUDE_CONFIG_DIR` ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les
     commands qui injectent du shell et refuse les liens physiques de
     `mcp/dbt-enveloppe/.venv`, donc lancer sur une copie sans `.venv` ; les
     trois cas de `claude-md-skill` appellent `/claude-md` sans le préfixe
     `dotfiles:`, à contrôler à l'item 20.
4. **Deux faiblesses de `/immunize`, non corrigées** (README du corpus) : dans
   `triage-complet`, le verdict à trois issues n'est jugé clair par les deux
   juges que 7 fois sur 10, le gabarit du plan disant seulement « verdict 3
   issues » ; la formulation d'une candidate globale n'est pas toujours
   conservée après la séance. Les corriger demande de rejouer des runs.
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
   agent épinglé `model: opus` ; alias `sonnet` (juges désignés par
   identifiant pour `/catchup` et `/immunize`, les autres corpus restent à
   trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier tour
   (~0,22 USD) ; effort appliqué par `claude plugin eval`.
7. **Phase 3 hors `claude/`** : convention ADR (`L3-adr.md` A1, A2).
8. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de
   mémoire ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de
   purge de `project_converting_temperatures_keep` (HK3).
9. **Restes des evals** : isolation du corpus `claude-md`
   (`L3-claude-md.md` §8) ; `candide-never-fills-gaps` à 0 sur 6, cause
   inconnue ; à retirer à la main `_failed/` et `_install-check/` de
   `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
   `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/`
   et `source-*`, dans `immunize-2026-12/` le dossier `check-m1/` (run raté),
   et sous `/tmp` `prd-eval-*`, `grill-eval-*`, `planning-eval-*` et
   `claude-eval-*`.
10. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8
    « evals » pour `immunize` et `grill` (ce sont des fichiers : 5 et 6
    evals) ; mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
11. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`,
    item 1) : triage de l'inbox, sourcing à la sortie d'un modèle, et y
    déplacer les items du point 13.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et
    `terraform -chdir=… apply` non couvert par la règle (déduit, non essayé).
13. **Items reconduits depuis douze checkpoints** : chantier mods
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

- Verdict de la porte de promotion →
  `adr/0018-verdict-porte-modeles-de-session-surfaces-epinglees.md`, passé en
  `Accepted` à la fermeture de la paire.
- Portée session, sans ADR :
  - **Greg** : item 15 mené dans cette session ; textes de M1 et M2 ; Fable
    5.2 rejoué à la porte sur deux déclencheurs (leçon observée sur Fable,
    règle gardée pour un effet mesuré sur Fable) ; verdict à trois issues
    affiché sans compter dans `triage-complet`.
  - **Claude, signalées** : `HOME` isolé au lieu du seul `CLAUDE_CONFIG_DIR`
    de XM3 ; juges Sonnet 5.6 et Opus 5.6, un désaccord comptant comme un
    échec ; critères des juges ; skills épinglées ajoutées au protocole M2 ;
    chemins absolus aussi dans le gabarit et l'éviction (M3).

## Blocages

- Aucun pour l'item 16. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de
  la fiche par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent un
  script en heredoc qui contient leur motif : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-22 20:36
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
