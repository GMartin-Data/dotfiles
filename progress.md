## Dernière mise à jour
Date : 2026-12-30 23:14
Session : 43618040-e0e6-43dc-8773-6c5719d5ab70

## Tâches complétées

**Essai de Docker Sandboxes (`sbx` v0.57.0) : concluant sur Ubuntu 22.04**, sans `sudo`. Clés SSH et dossier
personnel illisibles, rien d'écrit hors du projet, sites non autorisés bloqués, `docker compose`, tests, commit
signé et push réussis. Risque trouvé : en partage direct, un hook git écrit dans le sandbox s'exécute sur le PC ;
toujours créer avec `--clone`. Dépôts, clés et sandboxes d'essai supprimés ; `sbx` reste installé
(`~/.docker/sbx`, dans le PATH), connecté à Docker et à Claude, transmission de l'agent SSH désactivée.

**Deux fiches dans `~/explain`**, poussées (`379959c`) : `procedures/prise-en-main-sbx.md` (avec exercice) et
`concepts/docker/docker-sandboxes-microvm-pour-agent.md` (récit de l'essai).

**`.zshrc`** : `sbx` dans le PATH (`3bc7bc9`), ligne `LC_MESSAGES` (`0e063a9`), un agent SSH lancé seulement s'il
n'y en a aucun et si la clé du Chromebook existe (`7fb004e` ; cas Chromebook simulé, à confirmer sur la machine).

**Migration vers Docker Engine : préparée, pas faite** (`ca08e79`). Plan : `tasks/docker-engine-2027-01.md` ;
rappel quotidien `remind-docker-engine.timer`, actif, qui lit l'état du PC.

Tout est poussé sur `main`, ce checkpoint compris.

## En cours

- **`nova_shop`** avance dans sa propre session, par mandat (`tasks/delegation-2027/nova-shop.md`) : phase 6 en
  cours le 2026-12-30 à 14 h, rendu le 2027-01-06. **D'ici là, ne rien changer à Docker** : Compose 5
  recréerait ses conteneurs.
- **Worktree `~/dotfiles-post-nova`** : `~/.claude` pointe vers `~/dotfiles/claude/`. Jusqu'à la fin des sessions
  `nova_shop`, aucune modification de `claude/` sur `main` : elle passe par ce worktree (branche
  `fix/post-nova-shop`, non poussée). Pas de campagne d'evals non plus (quota partagé).
- **`~/learning-network`** : reprise du réseau à zéro avec `/teach`, dans sa propre session. Limite conseillée avant
  la certification : les ports et les adresses d'écoute.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019) ; `tasks/insights-actions.md`, item 11,
  aucune PR notée à ce jour.

## Prochaines étapes

**Critère de tri (Greg, 2026-12-30)** : un chantier passe s'il sert `nova_shop` ou la certification (début le
2027-01-06, livraison vers avril ; référentiel et sujet déjà débroussaillés).

1. **Exercice `sbx`, par Greg** : section 8 de `procedures/prise-en-main-sbx.md`, 10 minutes.
2. **Charger la configuration personnelle dans un sandbox** (CLAUDE.md, hooks, skills, identité git), par les
   *kits* de `sbx`, non essayés. Sans elle, les commits sont signés « agent » et portent `Co-Authored-By`. À faire
   avant d'employer `sbx` sur un vrai projet.
3. **Fin de `nova_shop`, dans cet ordre** : fusionner `fix/post-nova-shop` ; `git worktree remove
   ~/dotfiles-post-nova`, ce qui active le rappel Docker ; dérouler `tasks/docker-engine-2027-01.md` ; faire le
   bilan de la délégation.
4. **Ubuntu 24.04, à trancher par Greg** : vers le 7-10 janvier, ou en mai 2027 (fin du support de la 22.04 :
   2027-06-01). Avis de Claude : mai, puisque `sbx` marche sur la 22.04. Réinstallation propre en gardant la
   partition `/home` ; avant, sauver les volumes Docker (`/var/lib/docker`, partition système) et le PostgreSQL
   local, hors sauvegarde. Les pop-up de plantage semblent venir du pilote NVIDIA 555.42.06, cause non prouvée.
5. **Phrase secrète sur `~/.ssh/id_ed25519`, par Greg**, après `nova_shop` ou pendant une pause :
   `ssh-keygen -p -f ~/.ssh/id_ed25519`, puis rouvrir la session. Le disque n'est pas chiffré. Aucune tâche
   planifiée trouvée n'utilise cette clé ; déverrouillage automatique par Ubuntu non testé.
6. **Au lancement de la certification, à l'usage plutôt qu'à froid** : juger les textes jamais relus.
   - `/prd` : `git diff ed7dae8 01a4fab -- claude/commands/prd.md docs/methodology/conventions/prd.md` ;
   - skill `claude-md` : `git diff 27841c7 37e5ed8 -- claude/skills/claude-md` ;
   - `/grill` : `git diff b923166 b043add -- claude/commands/grill.md` ;
   - `/adr` : `git diff c6e54a5 e37768f -- claude/commands/adr.md docs/methodology/conventions/adr.md` ;
   - `/planning` : `git diff d47452e 755396a -- claude/commands/planning.md`.
7. **Au prochain usage réel** :
   - `tech-watch` : `git diff 1a1b9c0 439b858 -- claude/agents claude/skills` ;
   - agent `dbt` : `git diff 379332d 3f6df20 -- claude/agents claude/mcp tasks/dbt-agent-2026-10/spec.md` ;
   - rang 8 : `git diff ada2f13 dc81d07 -- claude docs` ;
   - mémoire : `diff -r ~/claude-audit-notes/memory-backup-2026-12-23
     ~/.claude/projects/-home-martin-dotfiles/memory`.
8. **Contrôles à la main de Greg** : synchronisation Chrome active (profil non sauvegardé) ; un `/claude-md` réel
   sur une instance Cruft (CL8) ; `/tasks` pendant la prochaine veille ; `/effort status` sous `fable`, `sonnet`,
   `haiku` ; date de fin et crédits du compte Snowflake d'essai ; usage de la clé
   `~/.snowflake/keys/trial_dbt.p8` ; l'agent `dbt` a-t-il servi depuis octobre (`L4-dbt.md` T3) ; couche 3, hors
   sauvegarde (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) ; versionner ou non
   `~/.claude/keybindings.json`.
9. **Cycle du 2027-01-26** : revue du mode auto (M1, M3, C2, C3, `L1-permissions.md` §5.3 et §6, O3, O4, blocages
   de l'agent `dbt` dans `claude/evals/dbt/README.md`) ; garder jusque-là `_auto-mode-denied/` de
   `~/.cache/dotfiles-evals/dbt-2026-12/` ; trier l'item 13 de `tasks/insights-actions.md` ; dater ou retirer la
   veille des modèles (`tasks/model-watch-2027/cadrage.md`).
10. **Leçons `~/learning-*`** : corrigées au fil de l'eau ; erreurs connues dans
    `tasks/teach-eval-2026-12/etape-2-relecture.md` §4 et §5.
11. **Points ouverts de l'audit, sans verdict** (`tasks/model-evolution-2026-11/` : `P2-hierarchisation.md` §7,
    `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` si la session n'est pas sur Opus ;
    refus `reasoning_extraction` (O7) ; coût fixe de premier tour (~0,22 USD) ; isolation du corpus `claude-md`
    (`L3-claude-md.md` §8) ; `candide-never-fills-gaps` à 0 sur 6, cause inconnue.
12. **Avant toute nouvelle eval** : lire `tasks/evals-notes.md` ; limites de chaque corpus dans son README.
13. **Template Python, seulement si la certification l'utilise** : essai de génération. Dans chaque projet déjà
    généré, avant `cruft update`, suivre la consigne du README du template (`skip` dans `.cruft.json`, puis
    `uv lock`) ; ajouter `default_install_hook_types` au `.pre-commit-config.yaml` généré ; mettre à jour les
    `progress.md` du template et de `~/explain` ; supprimer, si voulu, `feat/dependency-cooldown` et
    `fix/cruft-skip-and-locked-ci`.
14. **Ménage à la main** : liste dans `tasks/evals-notes.md`. À garder : `teach-campaign-2026-12/` et
    `dp-coach-2026-12/`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR (**Greg**) : `sbx` est une option, pas le mode par défaut ; garder Docker Engine seul,
  une fois `nova_shop` rendu ; `valid_tva` est achevé, ses verdicts VIES restés dans Docker Desktop sont
  abandonnés sans export.

## Blocages

- Aucun.
- `block-force-push.sh`, `block-rm-rf.sh` et `block-dbt.sh` peuvent arrêter un texte qui ne fait que citer la forme
  interdite, ou une commande voisine dans un long script (vu avec `sbx policy rm`) : écrire par l'outil d'édition,
  puis lancer le fichier.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est `protect_env.py`, la
  lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-30 14:24
Session : 660aa9bf-8584-4d27-9902-459fc89287a4

## Tâches complétées

**Garde-fous : `block-force-push.sh` et `block-rm-rf.sh` examinés avec Greg**, code gardé, limites écrites
en tête (`ac22714`, `4e8c46f`, branche `fix/post-nova-shop`, non poussée). 210 tests passent.

**Protection de `main` sur GitHub** : règle `protect-main` active sur `dotfiles`, sans contournement ;
commande `protect-main` pour les autres dépôts (`cf4a013`), création et réactivation testées avec un faux
`gh` seulement. Fiche : `~/explain/concepts/git/push-force-hook-local-et-regle-serveur.md`.

**Signature GPG** : clé déverrouillée 10 h par saisie, commande `gpg-unlock` (`728d484`).

**Sauvegarde du dossier personnel** (`backup/`, mode d'emploi dans `README.md`, « Sauvegardes ») :
`restic` et `rclone` vers Google Drive, chiffrée, tous les jours à 13 h. Première sauvegarde faite
(13,4 Go) ; 40 fichiers et la clé SSH restaurés à l'identique ; alerte d'échec vue
par Greg, mot de passe essayé par lui avec succès.

Tout est poussé sur `main`, `dotfiles` (ce checkpoint compris) et `explain`.

## En cours

- **`nova_shop`** avance dans sa propre session, par mandat (`tasks/delegation-2027/nova-shop.md`) :
  phase 6 en cours le 2026-12-30 à 14 h, rendu le 2027-01-06.
- **Worktree `~/dotfiles-post-nova`** : `~/.claude` pointe vers `~/dotfiles/claude/`. Jusqu'à la fin des
  sessions `nova_shop`, aucune modification de `claude/` sur `main` : elle passe par ce worktree.
  Pas de campagne d'evals non plus (quota partagé).
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019) ; `tasks/insights-actions.md`,
  item 11, aucune PR notée à ce jour.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

**Critère de tri (Greg, 2026-12-30)** : un chantier passe s'il sert `nova_shop` ou la certification
(début le 2027-01-06, livraison vers avril ; référentiel et sujet déjà débroussaillés).

1. **Essai de Docker Sandboxes (`sbx`) sur un dépôt jetable, en session neuve.** Une journée au plus.
   - Pourquoi lui : une microVM avec son propre Docker, dont la plupart des projets ont besoin. Le
     `/sandbox` intégré ne couvre que le shell ; un dev container exigerait le Docker du PC.
   - Obstacle : Ubuntu 24.04 minimum, le PC est en 22.04. L'archive
     `DockerSandboxes-linux-amd64.tar.gz` (v0.57.0, `docker/sbx-releases`) « peut fonctionner, sans
     garantie ». Lire son `install.sh` avant tout, prévenir Greg si `sudo` est demandé.
   - Réussi si : clés SSH et reste du dossier personnel illisibles ; rien d'écrit hors du projet ; site
     non autorisé bloqué ; `docker compose`, tests, commit et push fonctionnent.
   - À adapter : `~/.claude` n'y est pas chargé (CLAUDE.md, hooks, skills) ; GPG absent, signature par
     clé SSH ; l'agent SSH du PC est transmis par défaut.
   - À la main de Greg : connexion au compte Docker, puis `/login` dans le sandbox.
2. **Selon le résultat** : concluant → Ubuntu 24.04 vers le 7-10 janvier, avant le premier code ;
   sinon → en mai 2027 (fin du support de la 22.04 : 2027-06-01). Avis de Claude : réinstallation propre
   en gardant la partition `/home` ; avant, sauver les 8 volumes Docker et le PostgreSQL local, hors
   sauvegarde. Les pop-up de plantage semblent venir du pilote NVIDIA 555.42.06, cause non prouvée.
3. **Fin de `nova_shop`** : fusionner `fix/post-nova-shop`, puis `git worktree remove
   ~/dotfiles-post-nova` ; faire le bilan de la délégation.
4. **Au lancement de la certification, à l'usage plutôt qu'à froid** : juger les textes jamais relus.
   - `/prd` : `git diff ed7dae8 01a4fab -- claude/commands/prd.md docs/methodology/conventions/prd.md` ;
   - skill `claude-md` : `git diff 27841c7 37e5ed8 -- claude/skills/claude-md` ;
   - `/grill` : `git diff b923166 b043add -- claude/commands/grill.md` ;
   - `/adr` : `git diff c6e54a5 e37768f -- claude/commands/adr.md docs/methodology/conventions/adr.md` ;
   - `/planning` : `git diff d47452e 755396a -- claude/commands/planning.md`.
5. **Au prochain usage réel** :
   - `tech-watch` : `git diff 1a1b9c0 439b858 -- claude/agents claude/skills` ;
   - agent `dbt` : `git diff 379332d 3f6df20 -- claude/agents claude/mcp tasks/dbt-agent-2026-10/spec.md` ;
   - rang 8 : `git diff ada2f13 dc81d07 -- claude docs` ;
   - mémoire : `diff -r ~/claude-audit-notes/memory-backup-2026-12-23
     ~/.claude/projects/-home-martin-dotfiles/memory`.
6. **Contrôles à la main de Greg** : synchronisation Chrome active (profil non sauvegardé) ;
   un `/claude-md` réel sur une instance Cruft (CL8) ; `/tasks` pendant la prochaine veille ;
   `/effort status` sous `fable`, `sonnet`, `haiku` ; date de fin et crédits du compte Snowflake d'essai ;
   usage de la clé `~/.snowflake/keys/trial_dbt.p8` ; l'agent `dbt` a-t-il servi depuis octobre
   (`L4-dbt.md` T3) ; couche 3, hors sauvegarde
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) ; versionner ou non
   `~/.claude/keybindings.json`.
7. **Cycle du 2027-01-26** : revue du mode auto (M1, M3, C2, C3, `L1-permissions.md` §5.3 et §6, O3, O4,
   blocages de l'agent `dbt` dans `claude/evals/dbt/README.md`) ; garder jusque-là `_auto-mode-denied/` de
   `~/.cache/dotfiles-evals/dbt-2026-12/` ; trier l'item 13 de `tasks/insights-actions.md` ; dater ou
   retirer la veille des modèles (`tasks/model-watch-2027/cadrage.md`).
8. **Leçons `~/learning-*`** : corrigées au fil de l'eau ; erreurs connues dans
   `tasks/teach-eval-2026-12/etape-2-relecture.md` §4 et §5.
9. **Points ouverts de l'audit, sans verdict** (`tasks/model-evolution-2026-11/` :
   `P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus`
   si la session n'est pas sur Opus ; refus `reasoning_extraction` (O7) ; coût fixe de premier tour
   (~0,22 USD) ; isolation du corpus `claude-md` (`L3-claude-md.md` §8) ; `candide-never-fills-gaps` à 0
   sur 6, cause inconnue.
10. **Avant toute nouvelle eval** : lire `tasks/evals-notes.md` ; limites de chaque corpus dans son README.
11. **Template Python, seulement si la certification l'utilise** : essai de génération. Dans chaque projet
    déjà généré, avant `cruft update`, suivre la consigne du README du template (`skip` dans `.cruft.json`,
    puis `uv lock`) ; ajouter `default_install_hook_types` au `.pre-commit-config.yaml` généré ; mettre à
    jour les `progress.md` du template et de `~/explain` ; supprimer, si voulu, `feat/dependency-cooldown`
    et `fix/cruft-skip-and-locked-ci`.
12. **Ménage à la main** : liste dans `tasks/evals-notes.md`. À garder : `teach-campaign-2026-12/` et
    `dp-coach-2026-12/`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR (**Greg**) : code des deux hooks inchangé ; règle GitHub sans contournement ;
  clé GPG à 10 h, 24 h jugé trop permissif ; sauvegarde sur Google Drive.

## Blocages

- Aucun.
- `block-force-push.sh`, `block-rm-rf.sh` et `block-dbt.sh` peuvent arrêter un texte qui ne fait que
  citer la forme interdite : écrire par l'outil d'édition, puis lancer le fichier.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-29 14:38
Session : 983d831d-d7b5-408e-b230-02045a83cd11

## Tâches complétées

**`/teach` : évaluation close** (`tasks/teach-eval-2026-12/etapes-3-4-bilan.md`)
- Campagne : 100 leçons par bras, 15 avec un défaut grave avant, 11 après (p = 0,49). Effet non
  démontré, coût +23 %. Texte `3cfe469` gardé.
- Relecture par un sous-agent neuf : 28 défauts connus sur 30 corrigés, 3 introduits. Abandonnée
  (`fresh-reader/bilan.md`).
- Skill modifiée deux fois, **sans mesure d'effet** : section « Say Less » (`02c1e45`, choix de Greg,
  `lean/bilan.md`) ; blocs joués comme l'apprenant les colle (`081a5fd`).

**`/dp-coach` : essai clos, skill inchangée** (`tasks/dp-coach-eval-2026-12/bilan.md`) : 20 séances
simulées sans échec sur quatre règles ; lit les fiches de progression 3 fois sur 3.

**Audit du workflow : liste épuisée, décisions tranchées** (`tasks/model-evolution-2026-11/plan.md` §8)
- Dossier mis au propre, mémo sur l'effort sorti vers `~/explain` (`8660d32`), items reconduits
  déplacés vers `tasks/insights-actions.md`, item 13.
- Tout est poussé, `~/dotfiles` (ce checkpoint compris) et `~/explain`.

## En cours

- Aucun run en cours.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019), aucune notée ;
  `tasks/insights-actions.md`, item 11.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

**Avant tout le reste : livrer `nova_shop` pour le mercredi 6 janvier 2027**, premier essai de délégation par
mandat. Finalité, points à régler et déroulé : `tasks/delegation-2027/nova-shop.md`. La prochaine session
s'ouvre dans `~/Documents/de/nova_shop`, pas ici ; retour dans `dotfiles` pour le bilan, après le 6 janvier.

1. **À trancher par Greg** : `block-force-push.sh` laisse passer un push forcé lancé à travers une
   fonction shell (`tasks/insights-actions.md`, item 5). Avis de Claude : l'écrire dans les limites en
   tête du hook, sans le corriger.
2. **Relectures de Greg**, garde-fous d'abord :
   - hooks et corrections du triage : `git diff 8e750b9 0536e7b`, surtout `block-rm-rf.sh` et
     `block-force-push.sh` ;
   - `/prd` : `git diff ed7dae8 01a4fab -- claude/commands/prd.md docs/methodology/conventions/prd.md` ;
   - skill `claude-md` : `git diff 27841c7 37e5ed8 -- claude/skills/claude-md` ;
   - `/grill` : `git diff b923166 b043add -- claude/commands/grill.md` ;
   - `/adr` : `git diff c6e54a5 e37768f -- claude/commands/adr.md docs/methodology/conventions/adr.md` ;
   - `/planning` : `git diff d47452e 755396a -- claude/commands/planning.md` ;
   - `tech-watch` : `git diff 1a1b9c0 439b858 -- claude/agents claude/skills` ;
   - agent `dbt` : `git diff 379332d 3f6df20 -- claude/agents claude/mcp tasks/dbt-agent-2026-10/spec.md` ;
   - rang 8 : `git diff ada2f13 dc81d07 -- claude docs` ;
   - mémoire : `diff -r ~/claude-audit-notes/memory-backup-2026-12-23
     ~/.claude/projects/-home-martin-dotfiles/memory`.
3. **Contrôles à la main de Greg** : un `/claude-md` réel sur une instance Cruft (CL8, aucune
   autorisation attendue au pré-flight) ; `/tasks` pendant la prochaine veille (`tech-watch` à
   `medium`) ; `/effort status` sous `fable`, `sonnet`, `haiku` ; date de fin et crédits du compte
   Snowflake d'essai ; usage de la clé `~/.snowflake/keys/trial_dbt.p8` ; l'agent `dbt` a-t-il servi
   depuis octobre (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6) ; versionner ou non
   `~/.claude/keybindings.json`.
4. **Leçons `~/learning-*`** : corrigées au fil de l'eau (Greg, 2026-12-29). Erreurs déjà connues :
   `tasks/teach-eval-2026-12/etape-2-relecture.md` §4 et §5.
5. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable (`L1-permissions.md` §5.3 et §6),
   O3 et O4 ; blocages de l'agent `dbt` (`claude/evals/dbt/README.md`). Garder jusque-là
   `_auto-mode-denied/` de `~/.cache/dotfiles-evals/dbt-2026-12/`. Au même cycle : trier l'item 13 de
   `tasks/insights-actions.md`.
6. **Veille des modèles, janvier 2027** : `tasks/model-watch-2027/cadrage.md`, alias `opus` et `haiku`
   compris.
7. **Points ouverts de l'audit, sans verdict** (dans `tasks/model-evolution-2026-11/` :
   `P2-hierarchisation.md` §7, `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé
   `model: opus` si la session n'est pas sur Opus ; refus `reasoning_extraction` (O7) ; coût fixe de
   premier tour (~0,22 USD) ; isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
   `candide-never-fills-gaps` à 0 sur 6, cause inconnue.
8. **Avant toute nouvelle eval** : lire `tasks/evals-notes.md` (pièges des bancs). Limites connues de
   chaque corpus : son README.
9. **Template Python** : dans chaque projet déjà généré, avant le prochain `cruft update`, suivre la
   consigne du README du template (`skip` dans `.cruft.json`, puis `uv lock`) ; ajouter
   `default_install_hook_types` au `.pre-commit-config.yaml` généré ; mettre à jour les `progress.md` du
   template et de `~/explain` ; supprimer, si voulu, `feat/dependency-cooldown` et
   `fix/cruft-skip-and-locked-ci`.
10. **Ménage à la main** : liste dans `tasks/evals-notes.md`. À garder : `teach-campaign-2026-12/` et
    `dp-coach-2026-12/`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- décision → `adr/0020-format-de-sortie-omis-sans-livrable.md`
- Portée session, sans ADR (**Greg**) : « Say Less » adoptée par préférence ; pas de campagne de
  300 leçons par bras (budget) ; `/grill` non rejoué en `medium` ; convention ADR sans pourcentage ;
  juges `sonnet` de `feynman-mentor` corrigés à son prochain rejeu.

## Blocages

- Aucun.
- `block-force-push.sh`, `block-rm-rf.sh` et `block-dbt.sh` peuvent arrêter un texte qui ne fait que
  citer la forme interdite : écrire par l'outil d'édition, puis lancer le fichier.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---
