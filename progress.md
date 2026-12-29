## Dernière mise à jour
Date : 2026-12-29 14:38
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

## Checkpoint précédent — 2026-12-28 16:21
Session : 17a8b286-f23c-463e-9106-08ed80eafc8f

## Tâches complétées

**`/teach` : essai sur 3 leçons, seconde correction, campagne lancée**
(`tasks/teach-eval-2026-12/`), quatre commits locaux non poussés :
- Essai (`essai-3-lecons.md`) : 2 leçons sur 3 ont encore un G1, toujours dans les
  explications ; les commandes et leurs sorties sont réellement vérifiées.
- Skill corrigée (`3cfe469`) : contre-exemple cherché pour toute règle générale ; source
  lue par un sous-agent à relire soi-même. **Effet non mesuré.**
- Banc de campagne (`c3bcaf6`, `89923a1`, puis `run-half.sh`), critères figés dans
  `campaign/cadrage-etapes-3-4.md`.
- 4 leçons de contrôle (nouveau texte) : 1 sur 4 avec G1 (deux G1 confirmés).
- Étape 3, graine 1 (espace vide) : 30 sur 30 dans les deux bras.

## En cours

- **Première moitié de la campagne** : 100 leçons, 50 sujets, ancien et nouveau texte.
  Lancée à 16 h 20 en processus détaché (`campaign/run-half.sh`), qui enchaîne génération,
  relecture, vérification et calcul. Résultat visé mardi 29 au matin, heure non garantie.
  - Dossier : `~/.cache/dotfiles-evals/teach-campaign-2026-12/` ; suivi `campaign.log`,
    résultat `result-half-1.txt`.
  - Plus de lancement au-delà de 90 % de la fenêtre de 5 heures, reprise après sa remise
    à zéro. La machine doit rester allumée, branchée et connectée.
- **Audit** : phase 3, rangs 0 à 8 faits, ME4 compris. `plan.md` §8 et
  `P2-hierarchisation.md` ne mentionnent encore ni le triage et la fusion de la PR #9, ni
  les PR #10 et #11, ni ME4.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019), aucune PR notée
  à ce jour ; suivi dans `tasks/insights-actions.md`, item 11.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Lire `result-half-1.txt` et la ligne `DECISION` de `campaign.log`.** La règle d'arrêt du
   cadrage s'applique toute seule : `campaign/chain-halves.sh`, en attente depuis 16 h 25,
   lance la seconde moitié si elle dit `CONTINUE`, et s'arrête dans tous les autres cas.
   - chaîne interrompue (`STOPPED` dans le log, ou processus absent) : la relancer, elle
     saute ce qui est fait. Depuis `tasks/teach-eval-2026-12/campaign/` :
     `setsid nohup systemd-inhibit --what=sleep:idle ./run-half.sh
     ~/.cache/dotfiles-evals/teach-campaign-2026-12 1 > /dev/null 2>&1 < /dev/null &` ;
   - p < 0,005 : arrêt, effet établi ;
   - nouveau texte pas meilleur que l'ancien : arrêt, texte à revoir ;
   - sinon : seconde moitié, lancée automatiquement ; à la main seulement si
     `chain-halves.sh` ne tourne plus (même commande avec `2`). Si possible avant le mercredi
     30 à 14 h (fin de la semaine d'usage ; usage double jusqu'au 3 janvier inclus).
     Conclusion à p < 0,048 dans `result-half-2.txt`.

   Puis : contrôles des graines 2 à 6, dix G1 tirés au hasard soumis à Greg, bilan, item 9
   de `tasks/insights-actions.md`.
2. **Reporté par Greg, la skill d'abord** : corriger les erreurs recopiées dans les
   fiches, glossaires et cartes Anki de `~/learning-*` (`etape-2-relecture.md` §4 et §5) ;
   nouvelles leçons à la place des anciennes, idée de Greg non tranchée. Avis de Claude :
   archiver les leçons, garder `learning-records`, missions et notes, réécrire à la demande.
3. **Finir l'audit** : mettre à jour `plan.md` §8 et `P2-hierarchisation.md` ; déplacer
   les items du point 13 vers `tasks/insights-actions.md` (prévu pour ce cycle, non fait).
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
   - un agent relancé par `SendMessage` rend plusieurs rapports : les lire tous ;
   - skill en `context: fork` : `$ARGUMENTS` est remplacé dans le texte et le sous-agent
     ne voit pas la commande tapée ; le mettre sur sa propre ligne (vu sur `--fix`,
     4 échecs sur 10) ;
   - annoncer le coût d'une campagne avant de la lancer, rejeux compris ;
   - juges partagés : vérifier d'abord ce que le correcteur leur montre (sortie de tests
     coupée, vu sur `triage-r11`) ;
   - éprouver le correcteur sur un run cassé exprès, pas seulement sur des runs falsifiés.
   - une fixture ne doit pas laisser de code non commité quand la réponse testée dit
     « commite » : l'agent commite aussi ce code (vu sur `asks-push` de `/progress`).
   - relecture par agents : mêler des défauts déjà connus aux cas, sans prévenir les
     relecteurs, pour mesurer ce qu'ils ratent (8 retrouvés sur 13 pour `/teach`) ;
   - recontrôler les gravités : les relecteurs appliquent mal une définition pourtant
     écrite (6 reclassements sur 37 défauts graves) ;
   - copier un livrable tel qu'à son premier commit peut créer de faux liens morts, vers
     des fichiers ajoutés quelques heures plus tard.
   - un bac à sable qui cache le dossier personnel crée de faux défauts (« tu n'as pas de
     `~/.zshrc` ») : y copier la vraie configuration ;
   - les événements `rate_limit_event` des traces donnent le taux d'usage : une fenêtre de
     5 heures doublée vaut environ 130 USD ;
   - ne pas supposer l'ordre des champs JSON d'une trace (4 leçons réussies déclarées en
     échec) ;
   - `tee /dev/fd/2` peut vider le journal : `tee -a` sur le fichier.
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
   - `code-review` (README du corpus) : une seule fixture, en Python, avec un défaut
     critique évident, alors que CR3 fait lire en entier les règles SQL et Terraform,
     style SQL compris (lien avec F4) ; triage noté sur une seule fixture courte, en
     session neuve, avec des intentions écrites dans son `CLAUDE.md` (0 échec sur 20 :
     taux réel jusqu'à 14 %) ; triage en fin de longue session, découpage par zone et
     report du triage après `/clear` jamais éprouvés ;
     `fix`, `benign`, `ask`, `edit`, `main` et `explain` non rejoués sur le texte final
     (`66288ac`) ; `--include-nits` non essayé sur la version intégrée ;
   - agent `dbt` (README du corpus) : `build-loop` ne mesure qu'une non-régression ; DB1 et
     DE1 non mesurés ; les commandes données à l'humain ne précisent pas toujours
     `--target`.
   - `/progress` (README du corpus) : un seul projet, sur une branche de travail ;
     commit sur `main`, dépôt absent, `progress.md` ignoré par git et correction
     demandée avant le « oui » non éprouvés.
6. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4. Avis de Claude du 2026-12-24 : non, le cas est
     saturé (20 sur 20) ; pour juger `high` contre `medium`, il faudrait un second PLAN
     plus difficile (25 à 30 USD, estimation) ;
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
   diff d47452e 755396a -- claude/commands/planning.md`) ; relire
   les fiches de mémoire du rang 6 (`diff -r
   ~/claude-audit-notes/memory-backup-2026-12-23
   ~/.claude/projects/-home-martin-dotfiles/memory`) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ;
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
    revue du 2027-01-26 (point 12) : `_auto-mode-denied/` de `dbt-2026-12/`.
    Aussi : `trial/` et `sabotage/` de `progress-2026-12/`, dans
    `~/.cache/dotfiles-evals/`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
13. **Items reconduits depuis vingt-sept checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `rm ~/.claude/templates`, lien mort que `install.sh` ne purge pas, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
14. **Veille des modèles**, à reprendre en janvier 2027 : mise à jour du workflow à chaque
    modèle, détection des dégradations. Rien n'est décidé ; cinq questions ouvertes, dont
    les alias `opus` et `haiku` : `tasks/model-watch-2027/cadrage.md`.
15. **Suites du template Python** : dans chaque projet déjà généré, avant le prochain
    `cruft update`, suivre une fois la consigne du README du template (`skip` dans
    `.cruft.json`, puis `uv lock`) ; ajouter `default_install_hook_types` au
    `.pre-commit-config.yaml` généré (défaut (b), ouvert) ; mettre à jour les
    `progress.md` du template et de `~/explain` (ce dernier donne encore le défaut
    cruft (a) comme à faire) ; supprimer, si voulu, les branches
    `feat/dependency-cooldown` et `fix/cruft-skip-and-locked-ci`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : les deux règles ; étapes 3 et 4 menées ensemble ; Opus seul, pas de Fable ;
    pas de seuil hebdomadaire ; seuil de 5 heures relevé à 90 %.
  - **Claude, signalées** : 100 leçons par bras au lieu de 65 ; dbt, dlt et deux autres
    espaces exclus ; arrêt pour inutilité à mi-parcours.

## Blocages

- Aucun.
- `block-force-push.sh` et `block-rm-rf.sh` arrêtent encore un texte cité si la commande
  contient aussi `bash`, `sh`, `trap`, `xargs`… : faire deux appels. `block-dbt.sh` peut
  arrêter une commande qui ne fait que contenir le mot : écrire par l'outil d'édition.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-28 15:29
Session : c0bbccf9-9b0a-49b2-b194-6fd3163989df

## Tâches complétées

**Évaluation de `/teach`, étapes 1 et 2** (`tasks/teach-eval-2026-12/`), environ 22 USD sur
40, deux commits locaux non poussés :
- Cadrage, puis audit du texte et revisite Pocock (`etape-1-audit.md`).
- Relecture des 49 leçons (`etape-2-relecture.md`, `defauts.json`) : 22 ont au moins un
  défaut grave de contenu ; 28 de ces 36 défauts sont des explications fausses. Rappel de 8
  sur 13, donc un minimum. 2 des 3 leçons récentes sont touchées.
- Skill corrigée (`8e13b65`), sept constats validés par Greg : sorties exécutées, faits
  vérifiés, page ouverte, quiz mélangés par le widget, glossaire unique, raison de la
  lisibilité, historique retiré. **Effet non mesuré.**

## En cours

- **`/teach`** : étapes 3 et 4 non commencées, seuil du cadrage dépassé (22 pour 13).
- **Audit** : phase 3, rangs 0 à 8 faits, ME4 compris. `plan.md` §8 et
  `P2-hierarchisation.md` ne mentionnent encore ni le triage et la fusion de la PR #9, ni
  les PR #10 et #11, ni ME4.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019), 0 sur 3 ; suivi
  dans `tasks/insights-actions.md`, item 11.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Essai de la nouvelle `/teach` sur 3 leçons**, relues comme les 49 autres : coût d'une
   leçon, et faits réellement vérifiés (le modèle peut écrire `Checked: … 0 corrections`
   sans avoir ouvert de source). Annoncer un plafond avant de lancer. Ensuite, chiffrer
   l'étape 3 (six graines, `etape-1-audit.md` §5) et l'étape 4 (`etape-2-relecture.md` §7).
   Mettre à jour l'item 9 de `tasks/insights-actions.md`, qui décrit encore les étapes 1
   et 2 comme à faire.
2. **Reporté par Greg, la skill d'abord** : corriger les erreurs recopiées dans les
   fiches, glossaires et cartes Anki de `~/learning-*` (`etape-2-relecture.md` §4 et §5) ;
   nouvelles leçons à la place des anciennes, idée de Greg non tranchée. Avis de Claude :
   archiver les leçons, garder `learning-records`, missions et notes, réécrire à la demande.
3. **Finir l'audit** : mettre à jour `plan.md` §8 et `P2-hierarchisation.md` ; déplacer
   les items du point 13 vers `tasks/insights-actions.md` (prévu pour ce cycle, non fait).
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
   - un agent relancé par `SendMessage` rend plusieurs rapports : les lire tous ;
   - skill en `context: fork` : `$ARGUMENTS` est remplacé dans le texte et le sous-agent
     ne voit pas la commande tapée ; le mettre sur sa propre ligne (vu sur `--fix`,
     4 échecs sur 10) ;
   - annoncer le coût d'une campagne avant de la lancer, rejeux compris ;
   - juges partagés : vérifier d'abord ce que le correcteur leur montre (sortie de tests
     coupée, vu sur `triage-r11`) ;
   - éprouver le correcteur sur un run cassé exprès, pas seulement sur des runs falsifiés.
   - une fixture ne doit pas laisser de code non commité quand la réponse testée dit
     « commite » : l'agent commite aussi ce code (vu sur `asks-push` de `/progress`).
   - relecture par agents : mêler des défauts déjà connus aux cas, sans prévenir les
     relecteurs, pour mesurer ce qu'ils ratent (8 retrouvés sur 13 pour `/teach`) ;
   - recontrôler les gravités : les relecteurs appliquent mal une définition pourtant
     écrite (6 reclassements sur 37 défauts graves) ;
   - copier un livrable tel qu'à son premier commit peut créer de faux liens morts, vers
     des fichiers ajoutés quelques heures plus tard.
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
   - `code-review` (README du corpus) : une seule fixture, en Python, avec un défaut
     critique évident, alors que CR3 fait lire en entier les règles SQL et Terraform,
     style SQL compris (lien avec F4) ; triage noté sur une seule fixture courte, en
     session neuve, avec des intentions écrites dans son `CLAUDE.md` (0 échec sur 20 :
     taux réel jusqu'à 14 %) ; triage en fin de longue session, découpage par zone et
     report du triage après `/clear` jamais éprouvés ;
     `fix`, `benign`, `ask`, `edit`, `main` et `explain` non rejoués sur le texte final
     (`66288ac`) ; `--include-nits` non essayé sur la version intégrée ;
   - agent `dbt` (README du corpus) : `build-loop` ne mesure qu'une non-régression ; DB1 et
     DE1 non mesurés ; les commandes données à l'humain ne précisent pas toujours
     `--target`.
   - `/progress` (README du corpus) : un seul projet, sur une branche de travail ;
     commit sur `main`, dépôt absent, `progress.md` ignoré par git et correction
     demandée avant le « oui » non éprouvés.
6. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4. Avis de Claude du 2026-12-24 : non, le cas est
     saturé (20 sur 20) ; pour juger `high` contre `medium`, il faudrait un second PLAN
     plus difficile (25 à 30 USD, estimation) ;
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
   diff d47452e 755396a -- claude/commands/planning.md`) ; relire
   les fiches de mémoire du rang 6 (`diff -r
   ~/claude-audit-notes/memory-backup-2026-12-23
   ~/.claude/projects/-home-martin-dotfiles/memory`) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ;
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
    revue du 2027-01-26 (point 12) : `_auto-mode-denied/` de `dbt-2026-12/`.
    Aussi : `trial/` et `sabotage/` de `progress-2026-12/`, dans
    `~/.cache/dotfiles-evals/`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
13. **Items reconduits depuis vingt-six checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `rm ~/.claude/templates`, lien mort que `install.sh` ne purge pas, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
14. **Veille des modèles**, à reprendre en janvier 2027 : mise à jour du workflow à chaque
    modèle, détection des dégradations. Rien n'est décidé ; cinq questions ouvertes, dont
    les alias `opus` et `haiku` : `tasks/model-watch-2027/cadrage.md`.
15. **Suites du template Python** : dans chaque projet déjà généré, avant le prochain
    `cruft update`, suivre une fois la consigne du README du template (`skip` dans
    `.cruft.json`, puis `uv lock`) ; ajouter `default_install_hook_types` au
    `.pre-commit-config.yaml` généré (défaut (b), ouvert) ; mettre à jour les
    `progress.md` du template et de `~/explain` (ce dernier donne encore le défaut
    cruft (a) comme à faire) ; supprimer, si voulu, les branches
    `feat/dependency-cooldown` et `fix/cruft-skip-and-locked-ci`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : la relecture de `/teach` exécute ce qui peut l'être, ce qui annule
    « sans exécution des commandes » (/insights du 26/09) ; sept constats appliqués ; la
    skill avant les supports de révision.
  - **Claude, signalées** : seuils de décision (4, 12, 13 leçons) ; audit fait avec la
    grille de `/doctor prompt-audit`, sans lancer la commande ; gravités reclassées
    (4 abaissées, 2 relevées).

## Blocages

- Aucun.
- `block-force-push.sh` et `block-rm-rf.sh` arrêtent encore un texte cité si la commande
  contient aussi `bash`, `sh`, `trap`, `xargs`… : faire deux appels. `block-dbt.sh` peut
  arrêter une commande qui ne fait que contenir le mot : écrire par l'outil d'édition.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---
