## Dernière mise à jour
Date : 2026-12-23 00:22
Session : 2cc07842-31ab-48eb-aea2-f6bf5188cc81

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/commands/adr/evals/README.md`.

- **Rang 4, item 18 clos. `/adr` : paire fermée.** `extends-existing-adr` 10/10
  avant, 20/20 après ; sept gardes à 10/10 des deux côtés. Aucun gain mesuré :
  les changements tiennent par leur motif.
- **Outillage XA2 à XA4** (`c6e54a5`, `7d10e72`, `bf49d2e`, `e230e31`) : scripts
  de tours, cas `Extends`, `run-campaign.sh`, `grade.py` (deux juges).
- **Changements**, convention ADR comprise : A1 (`f735281`), A2 (`1c2f544`), E6
  (`e37768f`). Clôture : `f3d1d17`.
- **Banc fautif, corrigé** : l'isolation bloquait la lecture de la convention et
  donnait un faux 6/10 « avant ». `HOME` isolé désormais monté par `bwrap`.
- **Coût** : environ 66,50 USD, dont 11 de juges, contre 50 estimés sans les
  juges ; usage hebdomadaire de 21 % à 24 % (relevés de Greg).

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 :
  items 14 à 18 clos, item 19 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 19, `/grill`**, dans une session neuve (`L3-grill.md` ; ligne
   19 de `P2-hierarchisation.md` §3 et §11) : outillage, bras « avant »,
   changements un à un, bras « après », bras `medium` (V7). 160 runs, 144 USD
   estimés sans les juges. G4 était suspendu à l'A/B des emphases (PN5), non
   déclenché : aucune différence mesurée sur laquelle s'appuyer. V7 : la moitié
   `/planning` est à 20/20 pour un coût en baisse de 10 % ; si `medium` fait
   aussi 20/20 ici, à coût nettement plus bas, R4 revient devant Greg.
2. **Suite du rang 4** (`P2-hierarchisation.md` §3) : skill `claude-md`, `/prd`.
   Une surface par session. CL7 débloqué, CA1 étant fait. Puis rang 5 (agents),
   rang 6 (mémoire, intercalable), rang 7 (`onFailure`), rang 8 (clôture,
   `/code-review` avant de sortir la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - surface qui lit `~/.claude` ou `~/dotfiles` : reprendre l'isolation de
     `claude/commands/adr/evals/run-campaign.sh` (`HOME` monté par `bwrap`,
     `--add-dir`, aucune règle d'interdiction) ;
   - avant de croire un écart, vérifier dans les traces que les lectures
     attendues ont abouti, dans les deux bras ;
   - une fixture ne doit pas contenir la réponse attendue, ni un script de tours
     donner un accord anticipé ;
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run
     s'arrête quand la clé GPG est verrouillée ;
   - bras « avant » lancé sur un export figé (`git archive`, `--source`) : les
     changements peuvent s'écrire pendant qu'il tourne ;
   - 20 à 25 sessions en parallèle passent sur cette machine ;
   - donner aux juges le code ou les fichiers dont le critère dépend ; relire
     tout échec avant de monter un effectif ;
   - ne jamais modifier en place un script bash en cours d'exécution : écrire à
     côté, puis renommer ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les commands
     qui injectent du shell et refuse les liens physiques de
     `mcp/dbt-enveloppe/.venv`, donc lancer sur une copie sans `.venv` ; les
     trois cas de `claude-md-skill` appellent `/claude-md` sans le préfixe
     `dotfiles:`, à contrôler à l'item 20.
4. **Limites connues, non corrigées** :
   - `/adr` (README du corpus) : procédure d'acceptation (A2) sans eval ; gardes
     jouées sur le premier banc, un seul run chacune sous `bwrap` ; choix de la
     relation par l'agent non éprouvé ;
   - `/immunize` : 24 runs « après » sur 70 n'ont pas pu lire la matrice qu'ils
     cherchaient, paire non rouverte ; dans `triage-complet`, le verdict à trois
     issues n'est jugé clair par les deux juges que 7 fois sur 10 ; la
     formulation d'une candidate globale n'est pas toujours conservée après la
     séance ;
   - `/planning` (README du corpus) : une seule fixture, utilisateur scripté qui
     valide tout ; `CLAUDE.md` absent, refus du découpage et `$ARGUMENTS` non
     éprouvés ; le contrôle « rôles sans technologie » ne cherche que la stack
     de la fixture ;
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier
     les règles SQL et Terraform, style SQL compris (lien avec F4) ;
     `--include-nits` non essayé sur la version intégrée.
5. **À la main de Greg** : relire les textes appliqués sans relecture, `/adr`
   (`git diff c6e54a5 e37768f -- claude/commands/adr.md
   docs/methodology/conventions/adr.md`) et `/planning` (`git diff d47452e
   755396a -- claude/commands/planning.md`) ; compte Snowflake d'essai (0.5,
   bloque le rang 5, agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque
   ME6) ; `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ;
   `/effort status` sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock
   (échéance sans date) ; l'agent `dbt` a-t-il servi depuis octobre ?
   (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du
   dossier personnel, notes hors git) ; délégation de la signature GPG des
   commits (évoquée, sans décision) ; versionner ou non
   `~/.claude/keybindings.json` (une ligne dans `install.sh`).
6. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ;
   alias `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning` et `/adr`, les autres corpus restent à trancher) ;
   refus `reasoning_extraction` (O7) ; coût fixe de premier tour (~0,22 USD) ;
   effort appliqué par `claude plugin eval`.
7. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
8. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de
   mémoire ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de
   purge de `project_converting_temperatures_keep` (HK3).
9. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md`
   §8) ; `candide-never-fills-gaps` à 0 sur 6, cause inconnue ; à retirer à la
   main `_failed/` et `_install-check/` de
   `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
   `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/` et
   `source-*`, dans `immunize-2026-12/` le dossier `check-m1/` (run raté), dans
   `adr-2026-12/` les dossiers `probe-default-mode/` et `sandbox-check/`, et sous
   `/tmp` `tmp.sj4gCQLVwp/` (test à blanc du bras `builtin`), `prd-eval-*`,
   `grill-eval-*`, `planning-eval-*` et `claude-eval-*`.
10. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8
    « evals » pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
11. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) :
    triage de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items
    du point 13.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
13. **Items reconduits depuis quinze checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles
    et explain, `install.sh`, `~/.zshrc.local` en 600 avec
    `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ;
    points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des
    logs fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire d'un
    script de `~/Documents/de/valid_tva`, à vérifier.
14. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ;
    un retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Claude, signalées** : `HOME` isolé, que XA2 écartait ; scripts de tours en
    JSON, lus par le champ `script` ; fixture `numbering-with-gap` réécrite, elle
    donnait la réponse ; gardes non rejouées en entier sous `bwrap` ; textes de
    A1 et A2 appliqués sans relecture préalable.

## Blocages

- Aucun pour l'item 19. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de la
  fiche par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une
  commande entière si elle contient leur motif, heredoc compris : écrire par
  l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 00:01
Session : 900fe8af-fd70-4890-9a7e-23ffd6171628

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/commands/planning/evals/README.md`.

- **Rang 4, item 17 clos. `/planning` : paire fermée.** Eval de sortie 0/5
  avant, 20/20 après ; cinq gardes à 10/10 des deux côtés. Tout l'écart vient
  de PN2 (`/grill` avant gel) ; PN1, PN3, PN4 et PN6 sans gain mesuré.
- **Outillage XN2 à XN5** (`8cb49db`, `d47452e`) : fixture `PRD.md` sur les 11
  sections, eval de sortie, `run-campaign.sh` (un `HOME` par run), `grade.py`
  (deux juges).
- **Changements** : PN1 (`2224089`), PN2 (`6160069`), PN4 (`c658bb2`), PN3
  (`d0f11ef`), PN6 (`00d9808`), E6 (`755396a`). Clôture : `557af57`.
- **Bras effort `medium` (V7)** : 20/20, 0,39 USD le run contre 0,43 à `high`.
- **Coût** : environ 62 USD, dont 12 de juges, contre 38 estimés sans les
  juges ; usage hebdomadaire de 18 % à 21 % (relevés de Greg).

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 :
  items 14 à 17 clos, item 18 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 18, `/adr`**, dans une session neuve (`L3-adr.md` ; ligne 18
   de `P2-hierarchisation.md` §3 et §11) : outillage, bras « avant »,
   changements un à un, bras « après ». 165 runs, 50 USD estimés sans les
   juges ; compter 65 à 80 USD. A3 était suspendu à l'A/B des emphases (PN5),
   non déclenché : aucune différence mesurée sur laquelle s'appuyer.
2. **Suite du rang 4** (`P2-hierarchisation.md` §3) : `/grill` (G4 suspendu au
   même A/B ; bras `medium` de V7), skill `claude-md`, `/prd`. Une surface par
   session. CL7 débloqué, CA1 étant fait. Puis rang 5 (agents), rang 6
   (mémoire, intercalable), rang 7 (`onFailure`), rang 8 (clôture,
   `/code-review` avant de sortir la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run
     s'arrête quand la clé GPG est verrouillée ;
   - surface qui cite `~/.claude` ou `~/dotfiles` en toutes lettres : isoler
     `HOME`, pas seulement `CLAUDE_CONFIG_DIR`, et exclure le vrai
     `~/.claude/CLAUDE.md` (`claudeMdExcludes`) ;
   - bras « avant » lancé sur un export figé (`git archive`, `--source`) : les
     changements peuvent s'écrire pendant qu'il tourne ;
   - 20 à 25 sessions en parallèle passent sur cette machine : 90 runs et leur
     correction en moins de 10 minutes ;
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
   - `/planning` (README du corpus) : une seule fixture, utilisateur scripté qui
     valide tout ; `CLAUDE.md` absent, refus du découpage et `$ARGUMENTS` non
     éprouvés ; le contrôle « rôles sans technologie » ne cherche que la stack
     de la fixture ;
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ;
     `--include-nits` non essayé sur la version intégrée ;
   - `/immunize` (README du corpus) : dans `triage-complet`, le verdict à trois
     issues n'est jugé clair par les deux juges que 7 fois sur 10 ; la
     formulation d'une candidate globale n'est pas toujours conservée après la
     séance. Les corriger demande de rejouer des runs.
5. **À la main de Greg** : relire les textes de `/planning`, appliqués sans
   relecture (`git diff d47452e 755396a -- claude/commands/planning.md`) ;
   compte Snowflake d'essai (0.5, bloque le rang 5, agent `dbt`) ; lire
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
   identifiant pour `/catchup`, `/immunize`, `code-review` et `/planning`, les
   autres corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût
   fixe de premier tour (~0,22 USD) ; effort appliqué par `claude plugin eval`.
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
13. **Items reconduits depuis quatorze checkpoints** : chantier mods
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

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Règles déjà fixées, appliquées** : A/B des emphases (PN5) non lancé, faute
    d'échec « après » (V5) ; lecture du bras `medium` en attente de celui de
    `/grill` (V7).
  - **Claude, signalées** : textes de `planning.md` appliqués sans relecture
    préalable ; un run de contrôle pour PN1 et PN2, les quatre autres contrôlés
    ensemble ; convention « intégration continue d'abord » ajoutée à la fixture
    `CLAUDE.md` pour juger son usage ; interviews menées jusqu'à l'écriture.

## Blocages

- Aucun pour l'item 18. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de
  la fiche par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une
  commande entière si elle contient leur motif, heredoc compris : écrire par
  l'outil d'édition.

---

## Checkpoint précédent — 2026-12-22 23:39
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
