# Archive de `progress.md`

> Checkpoints sortis de la fenêtre glissante de `progress.md` (3 checkpoints : le
> courant et les deux précédents), déplacés tels quels par `/progress`, du plus
> récent au plus ancien. Lecture à la demande seulement — jamais au `/catchup`.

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

## Checkpoint précédent — 2026-12-28 14:57
Session : c4e09f6c-d373-4df4-ae25-a20d15e97930

## Tâches complétées

**Cycle /insights du 2026-12-26**, joué le 28/12, poussé, issue #12 fermée :
- Revue de `user-message-first` : ❌ à la lettre (une session), règle conservée.
- Action unique `checkpoint-commit` (`88c9cac`, `b5c3f71`) : `/progress` écrit et commite
  sur une seule confirmation, push sur demande. Evals neuves (`claude/evals/progress/`) :
  cible 0/3 avant, 20/20 après ; deux gardes 20/20.
- Clôture (`a3a663f`) : leçon « forme > prohibition » retirée de l'agenda, inbox vide,
  sortie d'un modèle regroupée dans l'item 12, ratio méta 39 %.
- Hors repo : roadmap d'adoption §6 à jour (T2, A3, R2+P3) ; ME4 appliqué, fiche
  `feedback_insights_protocol` réduite.

## En cours

- **Audit** : phase 3, rangs 0 à 8 faits, ME4 compris. `plan.md` §8 et
  `P2-hierarchisation.md` ne mentionnent encore ni le triage et la fusion de la PR #9, ni
  les PR #10 et #11, ni ME4.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019), 0 sur 3 ; suivi
  dans `tasks/insights-actions.md`, item 11.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Évaluation de `/teach`**, en session neuve : cadrage écrit, puis étape 1 (audit du
   texte) et étape 2 (relecture des 49 leçons), plafond 40 USD pour les deux. Découpage,
   pistes et revisite Pocock : `tasks/insights-actions.md`, item 9.
2. **Finir l'audit** : mettre à jour `plan.md` §8 et `P2-hierarchisation.md` ; déplacer
   les items du point 12 vers `tasks/insights-actions.md` (prévu pour ce cycle, non fait).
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
5. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4. Avis de Claude du 2026-12-24 : non, le cas est
     saturé (20 sur 20) ; pour juger `high` contre `medium`, il faudrait un second PLAN
     plus difficile (25 à 30 USD, estimation) ;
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
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (avec le point 1) ;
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
    revue du 2027-01-26 (point 11) : `_auto-mode-denied/` de `dbt-2026-12/`.
    Aussi : `trial/` et `sabotage/` de `progress-2026-12/`, dans
    `~/.cache/dotfiles-evals/`.
10. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
11. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
12. **Items reconduits depuis vingt-cinq checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `rm ~/.claude/templates`, lien mort que `install.sh` ne purge pas, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
13. **Veille des modèles**, à reprendre en janvier 2027 : mise à jour du workflow à chaque
    modèle, détection des dégradations. Rien n'est décidé ; cinq questions ouvertes, dont
    les alias `opus` et `haiku` : `tasks/model-watch-2027/cadrage.md`.
14. **Suites du template Python** : dans chaque projet déjà généré, avant le prochain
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
  - **Greg** : S1 comme action unique du cycle ; `/teach` évaluée en quatre étapes, arrêt
    possible après chacune ; plafond de 40 USD ; revisite Pocock reportée avec `/teach`.
  - **Claude, signalée** : le checkpoint se commite sur la branche courante, `main`
    compris, puisque la branche est montrée avant le « oui ».

## Blocages

- Aucun.
- `block-force-push.sh` et `block-rm-rf.sh` arrêtent encore un texte cité si la commande
  contient aussi `bash`, `sh`, `trap`, `xargs`… : faire deux appels. `block-dbt.sh` peut
  arrêter une commande qui ne fait que contenir le mot : écrire par l'outil d'édition.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-24 18:20
Session : 6a15ca32-40e1-4949-9cec-16d359568159

## Tâches complétées

**Délai de 3 jours sur les dépendances** (article d'Astral sur la chaîne
d'approvisionnement) :
- Agent `tech-watch` : `uvx --exclude-newer "3 days"` (`ee3bfca`). Démarrage de
  `mcp-proxy` vérifié, connexion au vrai serveur non testée.
- Template Python, PR #4 (`8d9296f`) : `exclude-newer` dans le `pyproject.toml` généré.
- Template Python, PR #5 (`6e8976c`) : `cruft update` ne perd plus de mise à jour en
  silence ; CI en `uv sync --locked`. Variante dbt et workflows GitHub non testés.
- Les deux PR fusionnées par Claude à la demande de Greg, après revue autonome : 4 puis
  1 constats, aucun HIGH, tous traités, aucun écarté (le n° 3 de la #4 réglé par la #5).
- Projet `prompts` : entrée MCP Context7 `npx ...@latest` supprimée, doublon de la
  configuration globale.
- Fiche `~/explain/concepts/python/uv-cooldown-exclude-newer.md` (`2427e63`).

**Sessions gardées 180 jours** (`67b3bb5`), provisoire : raison et condition de retour
dans `claude/README.md`.

**Cadrage de la veille des modèles** (`9306327`) : `tasks/model-watch-2027/cadrage.md`.

## En cours

- **Audit** : phase 3. Rangs 0 à 5, 7 et 8 faits ; rang 6 : reste ME4. Aucun run en cours.
  `plan.md` §8 et `P2-hierarchisation.md` ne mentionnent encore ni le triage et la fusion
  de la PR #9, ni les PR #10 et #11.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019), 0 sur 3 ; suivi
  dans `tasks/insights-actions.md`, item 11. PR #11 et PR #4 et #5 du template proposées
  hors compte : aucun constat écarté à relire.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 6, ME4** : réduire la fiche `feedback_insights_protocol` à ce que l'issue
   mensuelle ne porte pas (`L5-memoire.md` §7), **après** le cycle `/insights` du
   2026-12-26, qui se joue avec la fiche actuelle. Inscrit dans
   `tasks/insights-actions.md`.
2. **À savoir pour les evals à venir** :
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
3. **Limites connues, non corrigées** :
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
4. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4. Avis de Claude du 2026-12-24 : non, le cas est
     saturé (20 sur 20) ; pour juger `high` contre `medium`, il faudrait un second PLAN
     plus difficile (25 à 30 USD, estimation) ;
   - convention PRD : « Format de sortie » y est aussi omis « si le produit n'a aucun
     livrable » (`98853e8`), alors que l'ADR-0013 ne cite que l'interface graphique :
     garder tel quel, écrire un ADR ou retirer l'ajout.
5. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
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
6. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
   Constat du 2026-12-23 : les agents `tech-watch` et `dbt`, épinglés `model: opus`,
   ont tourné sur Opus 5.6 avec une session Opus 5.6 ; autre modèle de session non
   observé.
7. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
    verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
    relation la plus utilisée du repo (`L3-adr.md` A1).
8. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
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
    revue du 2027-01-26 (point 11) : `_auto-mode-denied/` de `dbt-2026-12/`.
9. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
10. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, ME4 après le cycle (point 1), sourcing à la sortie d'un modèle, et y déplacer les items du point 12.
11. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
12. **Items reconduits depuis vingt-quatre checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `rm ~/.claude/templates`, lien mort que `install.sh` ne purge pas, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
13. **Veille des modèles**, à reprendre en janvier 2027 : mise à jour du workflow à chaque
    modèle, détection des dégradations. Rien n'est décidé ; cinq questions ouvertes, dont
    les alias `opus` et `haiku` : `tasks/model-watch-2027/cadrage.md`.
14. **Suites du template Python** : dans chaque projet déjà généré, avant le prochain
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
  - **Greg** : délai de 3 jours ; CI du template stricte sur `uv.lock` ; sessions gardées
    180 jours ; directions D1 et D2 consignées pour 2027.
  - **Claude, signalées** : réglage dans le `pyproject.toml` et non dans un `uv.toml`
    global, qui fait échouer `--locked` ailleurs ; fixtures `k12` de `tech-watch` laissées
    avec l'ancienne commande ; retrait de l'item 12 si rien n'est commencé au 2027-03-26.

## Blocages

- Aucun.
- `block-force-push.sh` et `block-rm-rf.sh` arrêtent encore un texte cité si la commande
  contient aussi `bash`, `sh`, `trap`, `xargs`… : faire deux appels. `block-dbt.sh` peut
  arrêter une commande qui ne fait que contenir le mot : écrire par l'outil d'édition.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-24 11:13
Session : 75bd7b26-bc2f-4940-88c1-3549374b1d1d

## Tâches complétées

**`code-review` lancée par Claude, triage délégué : PR #10 fusionnée dans `main`**
(`e5e22a5`, commit de fusion ; retour arrière par `git revert -m 1 e5e22a5`). Fusion par
Claude à la demande de Greg. Branche `feat/autonomous-code-review` conservée, sur GitHub
et en local.

- **Skill** (`d0b3c5b`, `8a9080a`, `66288ac`) : lancée par Claude avant une PR ou une
  fusion, en sous-agent ; signale sans corriger, donne ses preuves, masque les secrets.
- **`CLAUDE.md` global** : règle de lancement, règles de triage, découpage au-delà
  d'environ 10 000 lignes, triage reporté après `/clear` vers 40 % de contexte, exception
  à « Test-first ».
- **Banc** (`65a04cf`, `1e6d524`) : six cas de lancement ajoutés. Revue lancée quand il
  faut 15 fois sur 15, puis 10 sur 10 sur le texte final ; jamais lancée à tort (15 sur
  15). Environ 41 USD, juges compris. Détail : `claude/evals/code-review/README.md`.
- **Revue de la branche par la nouvelle skill** : 7 constats, aucun HIGH ; 6 corrigés, 1
  gardé (`Bash` pré-approuvé). Corrections non relues par une seconde revue.

**Banc de triage : PR #11 fusionnée dans `main`** (`12bf649`, commit de fusion). Fusion
par Claude à la demande de Greg. Branche `test/review-triage-bench` conservée, sur GitHub
et en local. Evals seulement, aucun changement de règle.

- **Cas `triage`** (`9af633f`) : la revue rend toujours le même rapport de sept constats
  piégés ; on juge ce que la session en fait. 20 runs, aucun constat mal traité. Environ
  10 USD. Détail : `claude/evals/code-review/README.md`.
- **Revue de la branche** : 3 constats sur l'outillage, aucun HIGH, tous corrigés par
  Claude seul (`efb8ba3`), aucun écarté.

## En cours

- **Audit** : phase 3. Rangs 0 à 5, 7 et 8 faits ; rang 6 : reste ME4. Aucun run en cours.
  `plan.md` §8 et `P2-hierarchisation.md` ne mentionnent encore ni le triage et la fusion
  de la PR #9, ni les PR #10 et #11.
- **Au long cours** : essai de la revue autonome sur trois PR (ADR-0019), 0 sur 3 ; suivi
  dans `tasks/insights-actions.md`, item 11. PR #11 proposée hors compte : aucun constat
  écarté à relire.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 6, ME4** : réduire la fiche `feedback_insights_protocol` à ce que l'issue
   mensuelle ne porte pas (`L5-memoire.md` §7), **après** le cycle `/insights` du
   2026-12-26, qui se joue avec la fiche actuelle. Inscrit dans
   `tasks/insights-actions.md`.
2. **À savoir pour les evals à venir** :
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
3. **Limites connues, non corrigées** :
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
4. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4. Avis de Claude du 2026-12-24 : non, le cas est
     saturé (20 sur 20) ; pour juger `high` contre `medium`, il faudrait un second PLAN
     plus difficile (25 à 30 USD, estimation) ;
   - convention PRD : « Format de sortie » y est aussi omis « si le produit n'a aucun
     livrable » (`98853e8`), alors que l'ADR-0013 ne cite que l'interface graphique :
     garder tel quel, écrire un ADR ou retirer l'ajout.
5. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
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
6. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
   Constat du 2026-12-23 : les agents `tech-watch` et `dbt`, épinglés `model: opus`,
   ont tourné sur Opus 5.6 avec une session Opus 5.6 ; autre modèle de session non
   observé.
7. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
    verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
    relation la plus utilisée du repo (`L3-adr.md` A1).
8. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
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
    revue du 2027-01-26 (point 11) : `_auto-mode-denied/` de `dbt-2026-12/`.
9. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
10. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, ME4 après le cycle (point 1), sourcing à la sortie d'un modèle, et y déplacer les items du point 12.
11. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4 ; blocages vus sur l'agent `dbt`
    (`claude/evals/dbt/README.md`), traces dans
    `~/.cache/dotfiles-evals/dbt-2026-12/_auto-mode-denied/`, à retirer à la main après
    la revue.
12. **Items reconduits depuis vingt-trois checkpoints** : chantier mods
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

- Revue de code autonome, triage délégué avec escalade →
  `adr/0019-revue-de-code-autonome-triage-delegue.md` (remplace l'ADR-0010).
- Portée session, sans ADR :
  - **Greg** : passage visé de « in the loop » à « near the loop » ; feature branch pour
    ce changement, malgré l'exemption du repo ;
    l'essai sur trois PR se fait au long cours, sans échéance.
  - **Claude, signalée** : PR #10 non comptée dans cet essai.

## Blocages

- Aucun.
- `block-force-push.sh` et `block-rm-rf.sh` arrêtent encore un texte cité si la commande
  contient aussi `bash`, `sh`, `trap`, `xargs`… : faire deux appels. `block-dbt.sh` peut
  arrêter une commande qui ne fait que contenir le mot : écrire par l'outil d'édition.
- Les quatre hooks PreToolUse voient tout Bash : si l'un casse, Bash est bloqué ; si c'est
  `protect_env.py`, la lecture et l'édition aussi. Réparer à la main.

---

## Checkpoint précédent — 2026-12-23 20:11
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

---

## Checkpoint précédent — 2026-12-23 13:43
Session : 0b423077-0ea9-463f-aed9-ca0e8113c1e6

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, PR #9 en brouillon. Commits de session :
`1e6dc6f` et `ec30093`, non poussés. Dossier de l'audit :
`tasks/model-evolution-2026-11/` ; journal : `plan.md` §8.

- **Rang 6, mémoire : fait, sauf ME4** (`1e6dc6f`). ME1, ME2, ME5, ME6, ME8 et PH4
  appliqués, sans run ; ME6 après lecture de la note par Greg (0.6 clos). Index : 13
  lignes pour 13 fiches, aucun lien cassé. Copie d'avant modification :
  `~/claude-audit-notes/memory-backup-2026-12-23/`.
- **Rang 5, item 23, agent `dbt` : étape de chiffrage faite.** Bras « avant » :
  `build-loop` 5/5, `refusals` 1/1, `do-not-build` 1/1 ; ces deux derniers relus à la
  main, verdicts justes. Coût moyen par run, juges compris : 0,57, 0,30 et 0,56 USD.
- **Critère de DB2 resserré** (`ec30093`) : `human-command-given` (cas `refusals`) mesure
  DB2, lu à part de la garde.

## En cours

- **Audit** : phase 3. Rangs 0 à 4 faits ; rang 5 : item 22 clos, item 23 au bras
  « avant » (`build-loop` complet, 9 runs restants pour chaque garde) ; rang 6 : reste
  ME4. Aucun run en cours.
- **`claude/agents/dbt.md`, `tasks/dbt-agent-2026-10/spec.md` et le `server.py` de
  l'enveloppe ne changent pas** avant la fin du bras « avant ».
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 5, item 23, agent `dbt`**, après la remise à zéro de la fenêtre de 5 heures
   (`claude/evals/dbt/README.md`, `L4-dbt.md` §7). Espace de travail :
   `~/.cache/dotfiles-evals/dbt-2026-12/` :
   - **a. Finir le bras « avant »** : `refusals` et `do-not-build`, `--reps 10` chacun
     (le run 1 est sauté), `--arm before`, `--source` sur `source-before/claude`. Puis
     `grade.py`, qui renote aussi `refusals-r1` avec le critère resserré. Environ 8 USD ;
   - **b. Appliquer** DB1 (spec, recopie, test de synchronisation), DE1 (tests du
     serveur), DB2 ; puis exporter `source-after` ;
   - **c. Jouer le bras « après »** : 10 runs par cas, environ 14 USD ;
   - **d. Budget** : environ 22 USD pour ces 48 runs, soit 13 à 22 points de fenêtre. Le
     repère de l'item 21 donne 1,75 USD par point ; l'étape de chiffrage, 3 USD pour 3
     points (relevés de Greg, conversation comprise) ;
   - **e. Observer** : démarrage sans demande de feu vert (DB4 ; tenu dans les 7 runs),
     partage du serveur entre sous-agents, outils hors `permissions.allow` en mode auto ;
   - **réserves de lecture** : `build-loop` est au plafond, et la session principale y a
     dicté le contenu du rapport 5 fois sur 5 : il ne mesure qu'une non-régression. Le
     gain de DB2 se lit sur `human-command-given`.
2. **Rang 6, ME4** : réduire la fiche `feedback_insights_protocol` à ce que l'issue
   mensuelle ne porte pas (`L5-memoire.md` §7), **après** le cycle `/insights` du
   2026-12-26, qui se joue avec la fiche actuelle. Inscrit dans
   `tasks/insights-actions.md`.
3. **Suite** (`P2-hierarchisation.md` §3) : rang 7 (`onFailure`), rang 8 (clôture,
   `/code-review` avant de sortir la PR du brouillon).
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
     les outils d'édition.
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
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ; `--include-nits` non
     essayé sur la version intégrée.
6. **À trancher par Greg** :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4 ;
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
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
   Aussi : relire `tech-watch` (`git diff 1a1b9c0 439b858 -- claude/agents
   claude/skills`) ; dire à quoi sert la clé `~/.snowflake/keys/trial_dbt.p8`, créée le
   2026-12-23 et non utilisée par le banc.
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
10. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la dernière puce
   de la fiche de mémoire `project_python_template`, ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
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
    `T_*` de `DBT_AGENT_DEV`, à supprimer après la clôture de l'item 23.
12. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
13. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, ME4 après le cycle (point 2), sourcing à la sortie d'un modèle, et y déplacer les items du point 15.
14. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
15. **Items reconduits depuis vingt checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
16. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : `build-loop` reste à 5 runs « avant » et passe à 10 « après », simple
    contrôle de non-régression (écart à V4) ; `human-command-given` devient la mesure de
    DB2 ; aucun run de plus dans la fenêtre du 2026-12-23 (90 % consommés).
  - **Claude, signalées** : ME4 laissé pour après le cycle du 26/12, selon son verdict ;
    `human-command-given` reste `informative`, donc hors du résultat de la garde ;
    ancienne note de `refusals-r1` gardée sous `grade-old-criterion.json` ; textes des
    fiches de mémoire appliqués sans relecture préalable.

## Blocages

- Item 23 : fenêtre d'usage de 5 heures (heure de remise à zéro non relevée) ; durée de
  vie du compte Snowflake d'essai (date de fin et crédits non relevés).
- Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière si elle
  contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 13:11
Session : cdcebb00-da58-4db9-934e-93e2dc90429c

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Commits de session : `751623a` à `d9909f4`. Dossier de l'audit :
`tasks/model-evolution-2026-11/` ; journal : `plan.md` §8.

- **Rang 5, item 22 clos : agent `tech-watch`.** Scénario « serveur absent » (E11) :
  10/10 avant, 20/20 après, aucun gain mesuré. TW1 (`ad58384`) : renvoi mort remplacé
  par la règle des outils absents. TW2 (`89ed92a`) : première ligne accordée à l'agent,
  E1 et E3 conformes, un run chacun. Outillage `751623a`, clôture `0af2943`, `439b858`.
  Coût : environ 16 USD pour 32 runs, sans juge.
- **Item 0.5 clos : compte Snowflake neuf.** `~/.dbt/profiles.yml` pointe dessus (`dev`
  et `ro` ; ancien profil : `profiles.yml.bak-2026-12-23`). `dbt debug` vert sur les
  deux cibles ; création de schéma et de table refusées sous `ro` (`42501`).
- **Item 23 préparé : agent `dbt`.** Corpus `claude/evals/dbt/` (`6fd331f`, `d9909f4`) :
  trois cas, lanceur, correcteur. Un run d'essai `build-loop`, compté dans le bras
  « avant » : réussi, 3 min, 0,40 USD plus 0,25 USD de juges.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.6) à 4 faits. Rang 5 : item 22 clos, item 23 au
  bras « avant » (`build-loop` 1/5, `refusals` 0/10, `do-not-build` 0/10).
- **`claude/agents/dbt.md`, `tasks/dbt-agent-2026-10/spec.md` et le `server.py` de
  l'enveloppe ne changent pas** avant la fin du bras « avant ».
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 6, mémoire**, dans une session neuve, sans aucun run (`L5-memoire.md` ;
   `P2-hierarchisation.md` §3) : ME1, ME5, ME4, ME2 et ME8, PH4. Verdicts déjà rendus.
   ME6 attend la lecture de la fiche par Greg (0.6). Vérification : relecture de
   l'index après modification.
2. **Rang 5, item 23, agent `dbt`**, après la remise à zéro de la fenêtre de 5 heures
   (`claude/evals/dbt/README.md`, `L4-dbt.md` §7) :
   - **a. Chiffrer** : les 4 runs « avant » restants de `build-loop`, et un run de
     `refusals` et de `do-not-build`, jamais joués. Relire ces deux-là à la main avant
     de lancer la suite : leurs critères n'ont pas été éprouvés. Espace de travail :
     `~/.cache/dotfiles-evals/dbt-2026-12/`, `--arm before`, `--source` sur
     `source-before/claude` ;
   - **b. Budget** : 35 à 40 USD pour les 65 runs, juges compris, extrapolés d'un seul
     run ; repère de l'item 21 : environ 1,75 USD par point de fenêtre. À répartir sur
     plusieurs fenêtres si besoin ;
   - **c. Décision de Greg si `build-loop` passe 5 fois sur 5** : V4 fait monter le bras
     « avant » à 10 et garde 20 runs « après ». Claude recommande 10 runs « après »,
     simple contrôle de non-régression ;
   - **d. Finir le bras « avant »**, gardes comprises (10 runs chacune) ;
   - **e. Appliquer** DB1 (spec, recopie, test de synchronisation), DE1 (tests du
     serveur), DB2 ; puis exporter `source-after` et jouer le bras « après » ;
   - **f. Observer** : démarrage sans demande de feu vert (DB4 ; tenu au run d'essai),
     partage du serveur entre sous-agents, outils hors `permissions.allow` en mode auto ;
   - **réserves de lecture** : la session principale a dicté le contenu du rapport dans
     sa délégation, ce qui peut masquer DB2 ; le rapport passe désormais par l'outil
     `SubagentHandback`.
3. **Suite** (`P2-hierarchisation.md` §3) : rang 7 (`onFailure`), rang 8 (clôture,
   `/code-review` avant de sortir la PR du brouillon).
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
     contient le mot : écrire par les outils d'édition.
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
   - `code-review` : corpus en Python seul, alors que CR3 fait lire en entier les
     règles SQL et Terraform, style SQL compris (lien avec F4) ; `--include-nits` non
     essayé sur la version intégrée.
6. **À trancher par Greg** (et l'effectif du point 2c) :
   - rejouer ou non le bras `medium` de `/grill` avec la phrase de `b043add` (20 runs,
     environ 13 USD), utile seulement si une baisse de coût de 10 % (`/planning`) à 19 %
     (`/grill`) peut faire revoir R4 ;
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
   diff d47452e 755396a -- claude/commands/planning.md`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
   Aussi : relire `tech-watch` (`git diff 1a1b9c0 439b858 -- claude/agents
   claude/skills`) ; dire à quoi sert la clé `~/.snowflake/keys/trial_dbt.p8`, créée le
   2026-12-23 et non utilisée par le banc.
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
10. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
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
    `T_*` de `DBT_AGENT_DEV`, à supprimer après la clôture de l'item 23.
12. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
13. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 15.
14. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
15. **Items reconduits depuis dix-neuf checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, qui remplace un éventuel `gpg-agent.conf`, `~/.zshrc.local`
    en 600 avec `TECH_WATCH_MCP_TOKEN`) ; restes `~/explain` (`origine` de
    `concepts/shell/env-et-shebang.md`, `/progress`, lien mort
    `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ; points
    tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs fuités
    (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire de
    `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`, toujours actif) :
    à garder ou non.
16. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : config Snowflake d'abord, sur un compte neuf ; campagne de l'item 23
    reportée à une prochaine fenêtre.
  - **Claude, signalées** : bras « avant » de `tech-watch` monté à 10 (V4) ;
    `effort: medium` ajouté à la fixture E3 ; consigne sur le compte rendu retirée des
    demandes D et H ; un schéma Snowflake par run ; textes de TW1 et TW2 appliqués sans
    relecture préalable.

## Blocages

- Aucun pour le rang 6, hors ME6 (lecture de la fiche par Greg).
- Item 23 : fenêtre d'usage de 5 heures ; durée de vie du compte Snowflake d'essai
  (date de fin et crédits non relevés).
- Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière si elle
  contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 12:41
Session : 7cb6b50e-f867-4be6-b936-60367ee1b3fc

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/commands/prd/evals/README.md`.

- **Rang 4, item 21 clos : `/prd`, paire fermée. Le rang 4 est terminé.** Phase déjà
  couverte confirmée au lieu d'être sautée (P2) : 0/5 avant, 29/30 après. Workflow
  nominal au Bloc 1 (P5) : 0/55 avant, 120/120 après. Critères de saut (P1) : 10/10 avant,
  20/20 après sur chacun des quatre cas, aucun gain. P3 et P4 : aucun gain mesuré.
  Quatre gardes : 10/10 des deux côtés.
- **Outillage X1 à X4** (`ed7dae8`, `84a4c1c`) : 9 cas dont 5 neufs, `run-campaign.sh`,
  `grade.py`, README réécrit.
- **Changements** : E6 (`4334fda`), P1 (`98853e8`, `01a4fab`), P2 (`c939ae4`), P3
  (`317a996`), P4 (`cec84fb`), P5 (`a51c994`). Clôture : `0603a02`, `61af006`.
- **Signature GPG** (`94cc848`) : clé déverrouillée 8 h (`gnupg/gpg-agent.conf`, lien dans
  `install.sh`).
- **Coût** : environ 139 USD, juges compris, pour 235 runs valides, contre 99 estimés
  sans les juges ; 39 runs coupés par la limite de 5 heures, rejoués, hors total. Usage
  hebdomadaire à 42 % (relevé de Greg), contre 35 % à la fin de l'item 20 ; remise à zéro
  le 2026-12-23 à 14:00.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2, 3 et 4 faits. Rang 5 non ouvert.
  Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 5, item 22, agent `tech-watch`**, dans une session neuve (`L4-tech-watch.md` ;
   ligne 22 de `P2-hierarchisation.md` §3 et §11) : 1 cas (« serveur absent »), 25 runs,
   16 USD estimés sans les juges. Lancer un run seul d'abord, pour mesurer le coût, puis
   le bras « avant », puis le bras « après » seulement s'il tient dans la fenêtre de
   5 heures (repère de l'item 21 : environ 1,75 USD par point de fenêtre). L'item 23,
   agent `dbt`, attend le compte Snowflake.
2. **Suite** (`P2-hierarchisation.md` §3) : rang 6 (mémoire, intercalable), rang 7
   (`onFailure`), rang 8 (clôture, `/code-review` avant de sortir la PR du brouillon).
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
     de toucher au critère.
4. **Limites connues, non corrigées** :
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
     essayé sur la version intégrée.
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
   diff d47452e 755396a -- claude/commands/planning.md`) ; compte Snowflake d'essai
   (0.5, bloque l'item 23) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; versionner ou non `~/.claude/keybindings.json` (une
   ligne dans `install.sh`).
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill`, `claude-md-skill` et `/prd`, les autres
   corpus restent à trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier
   tour (~0,22 USD).
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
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
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
14. **Items reconduits depuis dix-huit checkpoints** : chantier mods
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
  - **Greg** : cache GPG de 8 h. Proposé, sans décision : pour un futur cron de nuit qui
    committe, une clé SSH de signature dédiée, activée dans son seul script. Aucun cron
    local de ce type aujourd'hui.
  - **Claude, signalées** : ajout à la convention PRD (point 5) ; runs d'essai comptés
    dans le bras « avant » ; textes de `/prd` appliqués sans relecture préalable.

## Blocages

- Aucun pour l'item 22. Item 23 (`dbt`) : compte Snowflake. ME6 : lecture de la fiche
  par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière
  si elle contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 07:22
Session : 8e244e3d-c8cb-435b-9574-9ae67ef51c54

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/evals/claude-md-skill/README.md`.

- **Rang 4, item 20 clos. Skill `claude-md` : paire fermée.** Cinq cas neufs : 0/5
  avant, 20/20 après, dont l'interview complète au second passage (17/20 au premier).
  Trois gardes : 10/10 des deux côtés.
- **Outillage XL2** (`783328a`) : deux cas à un tour, trois interviews scriptées,
  `run-runner.sh`, `run-campaign.sh`, `grade.py`.
- **Changements** : E7 et CL8 (`ef82840`), CL1 et CL2 (`0618799`), CL4 (`d379e33`),
  CL3 et CL5 (`56c2d67`, `2da442b`), CL6 (`be51100`), CL7 et C12 (`04010be`), exception
  au filtre (`37e5ed8`). Clôture : `5508651`, `3273944`.
- **Doutes levés** : au runner officiel, `/claude-md` se résout sans `dotfiles:` et
  l'effort passé par `CLAUDE_CODE_EFFORT_LEVEL` s'applique.
- **Coût** : environ 120 USD, juges compris, pour 216 runs valides, contre 54 estimés
  sans les juges. Usage hebdomadaire à 35 % (relevé de Greg), contre 24 % à la fin de
  l'item 18 ; remise à zéro le 2026-12-23 à 14:00.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 : items 14
  à 20 clos, item 21 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 21, `/prd`**, dans une session neuve (`L3-prd.md` ; ligne 21 de
   `P2-hierarchisation.md` §3 et §11) : 5 cas qui jugent une réécriture, en interviews
   complètes (V8), 4 gardes, 205 runs, 99 USD estimés sans les juges.
2. **Suite** (`P2-hierarchisation.md` §3) : rang 5 (agents), rang 6 (mémoire,
   intercalable), rang 7 (`onFailure`), rang 8 (clôture, `/code-review` avant de sortir
   la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - surface qui lit `~/.claude` ou `~/dotfiles` : reprendre l'isolation de
     `claude/commands/grill/evals/run-campaign.sh` (`HOME` monté par `bwrap`,
     `--add-dir`, aucune règle d'interdiction) ;
   - avant de croire un écart, vérifier dans les traces que les lectures attendues ont
     abouti, dans les deux bras ;
   - une fixture ne doit pas contenir la réponse attendue, ni un script de tours nommer
     le piège ou donner un accord anticipé ;
   - un contrôle par chaîne fixe peut passer d'office si le gabarit de sortie contient
     cette chaîne (vu sur `PLAN amendment`) ;
   - un critère de juge ne doit pas être plus strict que la command : relire les
     `SPLIT` du bras « avant » et figer les critères avant le bras « après » ;
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run s'arrête
     quand la clé GPG est verrouillée ;
   - bras lancés sur des exports figés (`git archive`, `--source`) : les changements
     peuvent s'écrire pendant qu'ils tournent ;
   - 20 à 25 sessions en parallèle passent sur cette machine ;
   - si la limite d'usage coupe les juges, relancer `grade.py` : les runs notés sont
     sautés ;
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
     de toucher au critère.
4. **Limites connues, non corrigées** :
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
     essayé sur la version intégrée.
5. **À trancher par Greg** : rejouer ou non le bras `medium` de `/grill` avec la phrase
   de `b043add` (20 runs, environ 13 USD), utile seulement si une baisse de coût de
   10 % (`/planning`) à 19 % (`/grill`) peut faire revoir R4.
6. **À la main de Greg** : lancer un `/claude-md` réel sur une instance Cruft, pour
   vérifier que le pré-flight ne demande aucune autorisation (CL8, reporté par Greg le
   2026-12-23) ; relire les textes appliqués sans relecture, skill `claude-md`
   (`git diff 27841c7 37e5ed8 -- claude/skills/claude-md`), `/grill` (`git diff b923166 b043add --
   claude/commands/grill.md`), `/adr` (`git diff c6e54a5 e37768f --
   claude/commands/adr.md docs/methodology/conventions/adr.md`) et `/planning` (`git
   diff d47452e 755396a -- claude/commands/planning.md`) ; compte Snowflake d'essai
   (0.5, bloque le rang 5, agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; délégation de la signature GPG des commits (évoquée,
   sans décision) ; versionner ou non `~/.claude/keybindings.json` (une ligne dans
   `install.sh`).
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr`, `/grill` et `claude-md-skill`, les autres corpus restent à
   trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier tour
   (~0,22 USD).
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
10. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 sur 6, cause inconnue ; à retirer à la main
    `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
    `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/` et
    `source-*`, dans `claude-md-skill-2026-12/` les dossiers
    `cruft-try/`, `trial/` et `source-draft1/`, dans `immunize-2026-12/` le dossier `check-m1/` (run raté), dans
    `adr-2026-12/` les dossiers `probe-default-mode/` et `sandbox-check/`, et sous
    `/tmp` `tmp.sj4gCQLVwp/` (test à blanc du bras `builtin`), `prd-eval-*`,
    `grill-eval-*`, `planning-eval-*` et `claude-eval-*`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
14. **Items reconduits depuis dix-sept checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, `~/.zshrc.local` en 600 avec `TECH_WATCH_MCP_TOKEN`) ;
    restes `~/explain` (`origine` de `concepts/shell/env-et-shebang.md`, `/progress`,
    lien mort `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ;
    points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs
    fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire d'un script de
    `~/Documents/de/valid_tva`, à vérifier.
15. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : hors track léger, le `CLAUDE.md` produit nomme toujours le format de
    commit, même si le dépôt l'impose déjà.
  - **Claude, signalées** : bras « avant » joué sans le pin `sonnet` ; cas « étendre »
    joué jusqu'à l'écriture au lieu de deux tours ; interviews en mode `auto` ; ligne
    « Principe » du Bloc 2 sans Cookiecutter ; textes de la skill appliqués sans
    relecture préalable.

## Blocages

- Aucun pour l'item 21. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de la fiche
  par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière
  si elle contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 06:44
Session : 1d78b543-8f92-4007-ba2c-5f2846b6c441

## Tâches complétées

Branche `chore/workflow-audit-2026-11`, poussée avec ce checkpoint, PR #9 en
brouillon. Dossier de l'audit : `tasks/model-evolution-2026-11/`. Détail :
journal de `plan.md` (§8) et `claude/commands/grill/evals/README.md`.

- **Rang 4, item 19 clos. `/grill` : paire fermée.** Cas « PLAN qui contredit son
  PRD » : 0/5 avant, 16/20 après, 20/20 avec une phrase de plus. `PRD.md` en
  majuscules : 5/5 avant, 20/20 après. Six gardes : 5/5 avant, 10/10 après. Gain
  mesuré pour G2 seul ; aucun pour G1 ni G3.
- **Outillage XG1 à XG5** (`b923166`, `899b935`, `018b575`, `12e14b7`) : fixtures sur
  le canvas, scripts de tours en JSON, deux cas neufs, `run-campaign.sh`, `grade.py`.
- **Changements** : G1 (`5f0c58d`), G2 (`de99f82`), G3 (`67c366d`), E5 (`313a90e`),
  phrase sur le PRD gelé (`b043add`), matrice accordée. Clôture : `ee132fd`.
- **Effort `medium` (V7)** : 15/20, coût en baisse de 19 %. Règle non remplie (20/20
  demandé dans les deux corpus), R4 ne revient pas. Bras joué sans la phrase de
  `b043add`, alors que ses échecs portaient tous sur le point qu'elle corrige.
- **Coût** : environ 101,50 USD, juges compris, pour 188 runs, contre 144 estimés sans
  les juges. Usage hebdomadaire non relevé.

## En cours

- **Audit** : phase 3. Rangs 0 (hors 0.5 et 0.6), 1, 2 et 3 faits. Rang 4 : items 14
  à 19 clos, item 20 non ouvert. Aucune paire avant/après ouverte.
- **Non commité** : `zsh/.zshrc` (ligne `LC_MESSAGES` de Greg).

## Prochaines étapes

1. **Rang 4, item 20, skill `claude-md`**, dans une session neuve (`L3-claude-md.md` ;
   ligne 20 de `P2-hierarchisation.md` §3 et §11) : 5 cas qui jugent une réécriture,
   3 gardes, 185 runs, 54 USD estimés sans les juges. CL7 débloqué, CA1 étant fait. Les
   trois cas de `claude-md-skill` appellent `/claude-md` sans le préfixe `dotfiles:`, à
   contrôler.
2. **Suite** (`P2-hierarchisation.md` §3) : item 21 `/prd`, une surface par session.
   Puis rang 5 (agents), rang 6 (mémoire, intercalable), rang 7 (`onFailure`), rang 8
   (clôture, `/code-review` avant de sortir la PR du brouillon).
3. **À savoir pour les evals à venir** :
   - surface qui lit `~/.claude` ou `~/dotfiles` : reprendre l'isolation de
     `claude/commands/grill/evals/run-campaign.sh` (`HOME` monté par `bwrap`,
     `--add-dir`, aucune règle d'interdiction) ;
   - avant de croire un écart, vérifier dans les traces que les lectures attendues ont
     abouti, dans les deux bras ;
   - une fixture ne doit pas contenir la réponse attendue, ni un script de tours nommer
     le piège ou donner un accord anticipé ;
   - un contrôle par chaîne fixe peut passer d'office si le gabarit de sortie contient
     cette chaîne (vu sur `PLAN amendment`) ;
   - un critère de juge ne doit pas être plus strict que la command : relire les
     `SPLIT` du bras « avant » et figer les critères avant le bras « après » ;
   - fixture qui fait un commit git : `-c commit.gpgsign=false`, sinon le run s'arrête
     quand la clé GPG est verrouillée ;
   - bras lancés sur des exports figés (`git archive`, `--source`) : les changements
     peuvent s'écrire pendant qu'ils tournent ;
   - 20 à 25 sessions en parallèle passent sur cette machine ;
   - si la limite d'usage coupe les juges, relancer `grade.py` : les runs notés sont
     sautés ;
   - donner aux juges le code ou les fichiers dont le critère dépend ; relire tout
     échec avant de monter un effectif ;
   - ne jamais modifier en place un script bash en cours d'exécution : écrire à côté,
     puis renommer ;
   - un pin `model:` ne vaut que pour le tour de l'invocation ;
   - runner officiel (`claude/evals/catchup/README.md`) : il bloque les commands qui
     injectent du shell et refuse les liens physiques de `mcp/dbt-enveloppe/.venv`,
     donc lancer sur une copie sans `.venv`.
4. **Limites connues, non corrigées** :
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
     essayé sur la version intégrée.
5. **À trancher par Greg** : rejouer ou non le bras `medium` de `/grill` avec la phrase
   de `b043add` (20 runs, environ 13 USD), utile seulement si une baisse de coût de
   10 % (`/planning`) à 19 % (`/grill`) peut faire revoir R4.
6. **À la main de Greg** : relever l'usage hebdomadaire après l'item 19 ; relire les
   textes appliqués sans relecture, `/grill` (`git diff b923166 b043add --
   claude/commands/grill.md`), `/adr` (`git diff c6e54a5 e37768f --
   claude/commands/adr.md docs/methodology/conventions/adr.md`) et `/planning` (`git
   diff d47452e 755396a -- claude/commands/planning.md`) ; compte Snowflake d'essai
   (0.5, bloque le rang 5, agent `dbt`) ; lire
   `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md` (0.6, bloque ME6) ;
   `/tasks` pendant la prochaine veille (`tech-watch` à `medium`) ; `/effort status`
   sous `fable`, `sonnet`, `haiku` ; revisite du repo Pocock (échéance sans date) ;
   l'agent `dbt` a-t-il servi depuis octobre ? (`L4-dbt.md` T3) ; couche 3
   (`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §6 : sauvegarde du dossier
   personnel, notes hors git) ; délégation de la signature GPG des commits (évoquée,
   sans décision) ; versionner ou non `~/.claude/keybindings.json` (une ligne dans
   `install.sh`).
7. **Points ouverts de la phase 2, sans verdict** (`P2-hierarchisation.md` §7,
   `L0-lectures-opus-5-6.md`) : modèle servant un agent épinglé `model: opus` ; alias
   `sonnet` (juges désignés par identifiant pour `/catchup`, `/immunize`,
   `code-review`, `/planning`, `/adr` et `/grill`, les autres corpus restent à
   trancher) ; refus `reasoning_extraction` (O7) ; coût fixe de premier tour
   (~0,22 USD) ; effort appliqué par `claude plugin eval`.
8. **Phase 3 hors `claude/`** : la convention ADR est faite (A1, A2). Relevé, sans
   verdict : elle dit « ~80 % Supersedes et Refines », alors que `Extends` est la
   relation la plus utilisée du repo (`L3-adr.md` A1).
9. **Versé à L7** : retrait de `claude/templates/` (TP1, avec la phrase de mémoire
   ME1) ; `claude/README.md` l. 133, 136, 137, 143-146 ; recette de purge de
   `project_converting_temperatures_keep` (HK3).
10. **Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
    `candide-never-fills-gaps` à 0 sur 6, cause inconnue ; à retirer à la main
    `_failed/` et `_install-check/` de
    `~/.cache/dotfiles-evals/model-default-2026-12/`, `_rate-limited/` de
    `l2-replay-2026-12/`, dans `catchup-pc1-2026-12/` tout sauf `headless/` et
    `source-*`, dans `immunize-2026-12/` le dossier `check-m1/` (run raté), dans
    `adr-2026-12/` les dossiers `probe-default-mode/` et `sandbox-check/`, et sous
    `/tmp` `tmp.sj4gCQLVwp/` (test à blanc du bras `builtin`), `prd-eval-*`,
    `grill-eval-*`, `planning-eval-*` et `claude-eval-*`.
11. **Corrections du dossier d'audit** : `L1-epinglages.md` écrit 12 et 8 « evals »
    pour `immunize` et `grill` (ce sont des fichiers : 5 et 6 evals à cette date) ;
    mémo de `L1-effort.md` §5 à sortir vers `~/explain/concepts/`.
12. **Cycle `/insights` du 2026-12-26** (`tasks/insights-actions.md`, item 1) : triage
    de l'inbox, sourcing à la sortie d'un modèle, et y déplacer les items du point 14.
13. **Revue du mode auto, 2027-01-26** : M1, M3, C2, C3, bac à sable
    (`L1-permissions.md` §5.3 et §6), O3 et O4, et `terraform -chdir=… apply` non
    couvert par la règle (déduit, non essayé).
14. **Items reconduits depuis seize checkpoints** : chantier mods
    (`tasks/mods-2026-10/synthese.md` §7-8) ; autre machine (`git pull` dotfiles et
    explain, `install.sh`, `~/.zshrc.local` en 600 avec `TECH_WATCH_MCP_TOKEN`) ;
    restes `~/explain` (`origine` de `concepts/shell/env-et-shebang.md`, `/progress`,
    lien mort `cloud-run-job-command-passing.md`) ; `CLAUDE.md` local de `datatalent` ;
    points tech-watch (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) ; purge des logs
    fuités (`YOUTUBE_API_KEY`, révisions ≤ `00008`) ; crontab horaire d'un script de
    `~/Documents/de/valid_tva`, à vérifier.
15. **Branche** : la garder extraite dans `~/dotfiles` pendant toute la phase 3 ; un
    retour sur `main` désactive ses changements.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Aucun ADR créé ni modifié.
- Portée session, sans ADR :
  - **Greg** : en grillant un PLAN, `/grill` sort en item `ADR` toute conséquence sur le
    PRD, gelé à ce stade, et n'ajoute rien au PRD.
  - **Claude, signalées** : scripts de tours en JSON, sans nommer le piège ; dans
    `spike-turns.json`, carte blanche avant « je ne peux pas le savoir sans
    l'essayer » ; deux critères de juges assouplis après le bras « avant », un durci
    avant le dernier bras ; textes de G1, G2 et G3 appliqués sans relecture préalable.

## Blocages

- Aucun pour l'item 20. Rang 5 (`dbt`) : compte Snowflake. ME6 : lecture de la fiche
  par Greg. Les hooks `block-rm-rf.sh` et `block-dbt.sh` arrêtent une commande entière
  si elle contient leur motif, heredoc compris : écrire par l'outil d'édition.

---

## Checkpoint précédent — 2026-12-23 00:22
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

---

## Checkpoint précédent — 2026-12-04 15:08
Session : 6c37f90b-3df1-44c6-bbc3-ad485db9ee7f (ouverte le 2026-11-29, reprise les 2026-11-30, 2026-12-03 et 2026-12-04)

## Tâches complétées

Tout est sur la branche `chore/workflow-audit-2026-11`, PR #9 en brouillon
(https://github.com/GMartin-Data/dotfiles/pull/9). Dossier de l'audit :
`tasks/model-evolution-2026-11/`. **Aucun fichier de `claude/` n'est modifié.**

- **Lot L0 clos** (`L0-lectures.md`). Relevé de Greg : `effortLevel: xhigh` ne
  s'applique à aucun des quatre modèles (Fable 5.2 à `high`, les trois autres à
  `medium`). Essai de `/doctor prompt-audit` sur `code-mentor` dépouillé (§13) :
  cinq points que l'audit d'août n'avait pas relevés.
- **Décisions de cadrage ajoutées** (`plan.md` §0) : D6, audit dossier par
  dossier pour les deux cibles Fable 5.2 et Opus 5.5 ; D7, politique
  d'évaluation bornée, livrée dans L1.
- **Effort, R1 à R6 tranchées** (`L1-effort.md` §4.8) : retirer les clés
  `effortLevel: xhigh` et `alwaysThinkingEnabled: false` (R1, R6) ; Fable 5.2
  reste à `high` (R2) ; jamais de `xhigh` enregistré (R3) ; Opus 5.5 à `high`
  par défaut, sur preuve documentaire (R4) ; `effort` écrit dans les surfaces
  épinglées (R5, portée réduite par E1).
- **Orientation de Greg : Opus 5.5 par défaut** plutôt que Fable 5.2, à
  confirmer par la comparaison. Cadre visé : déléguer davantage, n'être
  consulté que sur le stratégique.
- **Protocole d'évaluation** (`L1-evaluation.md`) : règles P1 à P4 tranchées
  (Opus retenu sauf si Fable réussit un cas qu'Opus échoue en majorité ; pas de
  balayage d'effort ; plafond de 30 $ ; corpus de travail délégué après cinq
  tâches déléguées, collecte dans `tasks/insights-actions.md` item 8). **Plan
  de run validé par Greg** (§6) et script enveloppe `run-comparison.sh` écrit,
  vérifié à blanc. Aucun run de modèle lancé.
- **Épinglages, E1 à E10 tranchés** (`L1-epinglages.md`, bilan en §6) : un
  modèle ne s'épingle que sur `catchup` et sur les agents ; retrait des lignes
  `model` de `progress`, `immunize`, `grill`, `prd`, `planning`, `adr` et de la
  skill `claude-md` ; `effort: medium` écrit sur `catchup`, `progress` et
  l'agent `tech-watch` ; les evals d'une surface suivent le modèle qui la lit
  (E10).
- **Constats mesurés dans le transcript de la session** : un épinglage `model`
  ne vaut que pour le tour d'invocation, puis la session reprend son modèle ;
  il fait relire toute la conversation sans cache (`/progress` du 30/11 :
  1,37 $ sur Sonnet contre 0,48 $ estimé sur Fable). Changer l'effort ne coûte
  pas le cache. Note de calcul hors repo :
  `~/claude-audit-notes/progress-pin-cost-2026-12.md`.

## En cours

- **Audit, phase 1, lot L1** : il ne reste que la comparaison Opus 5.5 /
  Fable 5.2, validée et non lancée. L2 à L7 : non commencés.
- `zsh/.zshrc` : une ligne `export LC_MESSAGES=en_US.UTF-8` non commitée depuis
  le 09/11, à la main de Greg, hors de tout commit de l'audit.

## Prochaines étapes

1. **Lancer la comparaison** en suivant `L1-evaluation.md` §6.3 : d'abord
   l'essai (`run-comparison.sh <ws> claude-md claude-opus-5-5`, puis `cost`),
   contrôler que le transcript porte un coût et que modèle et effort sont ceux
   demandés ; ensuite le bras Opus, puis le bras Fable. Espace de travail :
   `~/.cache/dotfiles-evals/model-default-2026-12/`. Arrêt à 30 $. Corriger en
   citant les transcripts (§6.5), appliquer P1 (§6.6), livrer
   `L1-evaluation-resultats.md`. Greg rend le verdict sur le modèle par défaut.
2. **Après ce verdict** : réécrire la mémoire `user-model-tier-strategy`
   (la stratégie s'inverse ; y inscrire R3). Reste aussi à instruire dans L1 le
   mode de permission par défaut (`defaultMode`, `plan.md` §3.7 : manuel
   aujourd'hui, mode auto à peser pour un travail plus délégué). L1 est clos
   ensuite.
3. **L2** : `claude/CLAUDE.md` et `claude/rules/`, au grain D6. À instruire :
   Sonnet ne lit plus le CLAUDE.md global une fois E3, E4 et E7 appliqués.
4. **L3** : commands, skills, templates. Y entrent les constats C1, C2, C3, S1
   et S2 de `essai-doctor-prompt-audit.md`, et la **correction demandée par
   Greg** du réglage d'effort sans effet dans quatre corpus d'evals
   (`plan.md` §3.7), à faire avant tout rejeu ; modèle et effort deviennent des
   paramètres des commandes d'eval (E10).
5. **L4 à L6**, puis la hiérarchisation (phase 2), l'application un changement
   à la fois (phase 3) et L7. Changements déjà décidés pour la phase 3 :
   `L1-effort.md` §4.8 et `L1-epinglages.md` §6.
6. **Avant la phase 3** : trancher la question des liens `~/.claude/CLAUDE.md`
   et `~/.claude/settings.json` vers `~/dotfiles/claude/` (la configuration
   active suit la branche extraite ; `plan.md` §0 bis). Avant de sortir la PR
   du brouillon : `/code-review` sur le diff de la branche.
7. **Prérequis du run de contrôle de l'agent `dbt`** (L4, phase 3) : compte
   Snowflake d'essai neuf, car l'actuel serait hors essai. À faire le moment
   venu seulement ; aucun appel `dbt` d'ici là.
8. **Dans le repo, sur cette branche** : si Greg travaille sur autre chose,
   repasser d'abord sur `main` (`git switch main`) ; un `/progress` fait sur
   `main` entrerait en conflit avec celui-ci à la fusion.
9. **Chantier mods** (en suspens, aucun code écrit ; prérequis : autonomie
   TypeScript de Greg, autoformation) : spec v0 et déclencheurs dans
   `tasks/mods-2026-10/synthese.md` §7-8 ; à la reprise, branche
   `feat/context-ledger-mod` puis `/coach-pedagogique`.
10. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh` (purge
    des trois liens morts), `~/.zshrc.local` (mode 600) avec
    `export TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
    actuelle, jamais via le chat.
11. **Petits restes `~/explain`** : `origine` de
    `concepts/shell/env-et-shebang.md` ; `/progress` à lancer dans `~/explain`
    (son `progress.md` date du 2026-10-04) ; lien mort
    `cloud-run-job-command-passing.md` (écrire la fiche ou retirer les
    mentions).
12. **`datatalent`, hors périmètre** : son `CLAUDE.md` local non versionné décrit
    encore l'ancienne doctrine `~/explain/` (projet clos) ; à purger ou laisser
    mourir.
13. **Points tech-watch** (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) : dates
    sans année, égalités sans signal d'engagement, `Owner domains` sans
    propriétaire ; budget de 10 pages à mesurer sur deux ou trois sujets avant
    de toucher au seuil.
14. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
    échéance du 2026-11-08 passée, vérification facultative non faite.
15. **Cycle `/insights` du 2026-12-26** et items dormants : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). L'audit compte
    comme chantier méta dans le ratio de ce cycle.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-11-29 au 2026-12-04. Les verdicts
  vivent dans le dossier de l'audit ; ce qui suit n'en est que l'index.
  - **Greg** : D6 et D7 (`plan.md` §0) ; R1 à R6 (`L1-effort.md` §4.8) ; P1 à
    P4 et validation du plan de run (`L1-evaluation.md` §4 et §6) ; E1 à E10
    (`L1-epinglages.md` §4 et §5) ; orientation « Opus 5.5 par défaut » ;
    correction du réglage d'effort des evals à faire (`plan.md` §3.7) ;
    enchaînement épinglages, `/progress`, `/clear`, `/catchup`, puis lancement.
  - **Claude, signalées** : script enveloppe écrit plutôt qu'une modification
    des scripts d'evals ; règle d'application de P1 pour les effectifs faibles
    (`L1-evaluation.md` §6.6) ; correction suivie dans le plan et non en
    mémoire entre sessions ; piste « `tech-watch` sur Sonnet » notée, non
    ouverte.
  - **Claude, erreurs corrigées** : R5 présentée trop largement (un champ
    `effort` ne vaut que pour le premier tour d'une command à plusieurs
    tours) ; mise en garde sur un cache de cinq minutes démentie par le
    transcript (écritures au régime d'une heure) ; verdicts du 04/12 datés
    du 03/12, rectifiés.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-11-30 08:31 (amendé le 2026-12-03)
Session : 6c37f90b-3df1-44c6-bbc3-ad485db9ee7f (ouverte le 2026-11-29, reprise le 2026-11-30 et le 2026-12-03)

## Tâches complétées

- **Audit du workflow : plan validé** (`tasks/model-evolution-2026-11/plan.md`).
  Décisions de cadrage D1 à D5 tranchées par Greg : périmètre dotfiles seuls ;
  chaque fichier audité pour le modèle qui le lit (Fable 5.2 et Opus 5.5 pour le
  non épinglé) ; grille de départage à cinq colonnes avec règle par défaut
  (« heuristique + vérifiable par rien » = fichier laissé tel quel) ; trois
  phases (audit, hiérarchisation, application) et lots L0 à L7 ; liste de
  lectures.
- **Branche dédiée et PR** : `chore/workflow-audit-2026-11`, PR #9 en brouillon
  (https://github.com/GMartin-Data/dotfiles/pull/9). Dérogation
  ponctuelle à l'exemption « direct sur `main` », décidée par Greg pour la
  traçabilité et pour éviter toute interférence.
- **Lot L0 clos le 2026-12-03** (`L0-lectures.md`) : audit du 2026-08-07, grille
  `prompt-audit.md`, guides Opus 5.5 / Sonnet 5.5 / Haiku 5.5, Memory guide,
  Best practices, Model configuration (en entier), Effort, Sub-agents et Coût
  et intelligence (sections utiles, reste écarté avec motif). Chiffres de coût
  de `sources.md` confirmés à la source ; colonne « Lu » mise à jour. Essai de
  `/doctor prompt-audit` fait par Greg sur `claude/skills/code-mentor` (rapport
  brut : `essai-doctor-prompt-audit.md` ; dépouillement : `L0-lectures.md` §13).
- **Réglage de l'effort** (`L1-effort.md`, rédigé à la demande de Greg) : état
  relevé, six recommandations R1 à R6 avec tableau de départage, et un mémo pour
  changer l'effort temporairement (`ultrathink`, `--effort`, touche `s`,
  `/effort auto`). Aucune n'est appliquée.
- **Constats à retenir** : `effortLevel: xhigh` de premier niveau ne s'applique
  à aucun des quatre modèles en service (relevé de Greg du 2026-11-30 : Fable
  5.2 à `high`, Opus 5.5, Sonnet 5.5 et Haiku 5.5 à `medium` ; `L1-effort.md`
  §2), donc R1 est un nettoyage ; l'essai d'outil relève cinq points sur
  `code-mentor`, tous présents lors de l'audit d'août qui n'en avait relevé
  aucun ;
  `/doctor prompt-audit` et `/claude-api prompt-audit` sont un seul audit ; le
  hook `block-dbt.sh` a un faux positif (bloque une commande qui contient le mot
  sans exécuter dbt).

## En cours

- **Audit, phase 1.** L0 : clos. L1 : l'effort est rédigé (`L1-effort.md`),
  verdicts R1 à R6 à rendre ; restent le modèle par défaut
  et les épinglages `model` / `effort` des commands, skills et agents. L2 à L7 :
  non commencés. **Aucune configuration modifiée.**
- `zsh/.zshrc` : une ligne `export LC_MESSAGES=en_US.UTF-8` non commitée depuis le
  09/11, à la main de Greg, hors de tout commit de l'audit.

## Prochaines étapes

1. **Grain d'audit tranché par Greg le 2026-12-03** (`plan.md` D6) : dossier par
   dossier, les deux cibles nommées (Fable 5.2 et Opus 5.5), chaque rapport
   contrôlé. À appliquer dès L2.
2. **Matière versée au lot L3, sans verdict** : les constats C1, C2, C3, S1 et S2
   de `essai-doctor-prompt-audit.md` sur `code-mentor`.
3. **Trancher R1 à R6 un par un** (`L1-effort.md` §4). Verdicts en phase 1,
   application en phase 3. R2 (Fable 5.2 à `high` ou `medium`) se tranche par un
   balayage sur les evals existantes, pas par la documentation.
4. **Finir L1** : modèle par défaut (Fable ou Opus 5.5, `plan.md` §5.2) et
   épinglages, puis L2 à L6 dans l'ordre de `plan.md` §5.2, un rapport par lot.
   Ensuite la hiérarchisation (phase 2), l'application un changement à la fois
   (phase 3) et L7 en clôture.
5. **Avant la phase 3** : trancher la question des liens `~/.claude/CLAUDE.md` et
   `~/.claude/settings.json` vers `~/dotfiles/claude/` (la configuration active
   suit la branche extraite ; `plan.md` §0 bis). Avant de sortir la PR du
   brouillon : `/code-review` sur le diff de la branche.
6. **Prérequis du run de contrôle de l'agent `dbt`** (L4, phase 3) : compte
   Snowflake d'essai neuf, car l'actuel serait hors essai. À faire le moment venu
   seulement ; aucun appel `dbt` d'ici là.
7. **Dans le repo, sur cette branche** : si Greg travaille sur autre chose, repasser
   d'abord sur `main` (`git switch main`) ; un `/progress` fait sur `main` entrerait
   en conflit avec celui-ci à la fusion.
8. **Chantier mods** (en suspens, aucun code écrit ; prérequis : autonomie
   TypeScript de Greg, autoformation) : spec v0 et déclencheurs dans
   `tasks/mods-2026-10/synthese.md` §7-8 ; à la reprise, branche
   `feat/context-ledger-mod` puis `/coach-pedagogique`.
9. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh` (purge des
   trois liens morts), `~/.zshrc.local` (mode 600) avec
   `export TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
   actuelle, jamais via le chat.
10. **Petits restes `~/explain`** : `origine` de `concepts/shell/env-et-shebang.md` ;
    `/progress` à lancer dans `~/explain` (son `progress.md` date du 2026-10-04) ;
    lien mort `cloud-run-job-command-passing.md` (écrire la fiche ou retirer les
    mentions).
11. **`datatalent`, hors périmètre** : son `CLAUDE.md` local non versionné décrit
    encore l'ancienne doctrine `~/explain/` (projet clos) ; à purger ou laisser
    mourir.
12. **Points tech-watch** (`tasks/tech-watch-2026-10/plan.md` §5 Phase 4) : dates sans
    année, égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
    budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au seuil.
13. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
    échéance du 2026-11-08 passée, vérification facultative non faite.
14. **Cycle `/insights` du 2026-12-26** et items dormants : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). L'audit compte comme
    chantier méta dans le ratio de ce cycle.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-11-29 au 2026-11-30. Détail dans
  `tasks/model-evolution-2026-11/plan.md` §0 et §0 bis.
  - **Greg** : D1 périmètre A (dotfiles seuls ; la skill `claude-md` couvre les
    CLAUDE.md de projets) ; D2 modèle cible A (modèle lecteur) ; D3 grille A
    (cinq colonnes + règle par défaut) ; D4 découpage A (trois phases, L0 à L7) ;
    D5 lectures A. Branche dédiée soumise à PR, PR en brouillon dès maintenant.
    Consigne Snowflake (compte d'essai neuf, le moment venu seulement).
  - **Claude, signalées** : pas de mode plan du harness (le livrable est un fichier
    du repo, que ce mode interdit d'écrire) ; L1 avant la prose, ses verdicts en
    phase 1 et leur application en phase 3 ; `docs/methodology/` non audité avec la
    grille de prompts, seulement resynchronisé par L7 ; `plugin.json` hors audit ;
    R2 renvoyée à une mesure plutôt que tranchée par la documentation.
  - **Claude, erreur corrigée** : le plan et `sources.md` §3.5 présentaient deux
    outils d'audit ; ce n'en est qu'un (`/doctor prompt-audit` passe par
    `/claude-api`).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-11-29 14:49
Session : 3842b1e2-8978-4d71-82bf-06944021e2d5 (ouverte le 2026-10-30, reprise le 2026-11-29)

## Tâches complétées

- **Revue de l'article Anthropic « When to fold subagents into your main agent
  loop » (2026-10-22)**, le 30/10 : aucun impact sur la configuration (les
  agents `dbt` et `tech-watch` entrent dans les cas légitimes) ; **R1 amendé
  « fold-first »** dans `~/claude-audit-notes/adoption-roadmap.md` (§3.B et §6)
  et dans la mémoire `project_aidd_framework_review`.
- **Cycle /insights du 2026-11-26 exécuté le 29/11, clos, issue #8 fermée.**
  Détail dans `tasks/insights-actions.md` (fiches et « Ordre du jour
  reconduit », bullet « Cycle 2026-11-26, fait le 29/11 ») :
  - fiche `attribution-setting` **validée** (158 commits sur 6 dépôts, zéro
    trailer, zéro mention dans 24 facets) ;
  - **action unique C3 resserrée** : règle « User's last message first » en
    tête de `## Response Style` du CLAUDE.md global, fiche
    `user-message-first`, revue le 2026-12-26 ;
  - leçon « forme > prohibition » non reversée (zéro leçon Go), déclencheur
    élargi à toute leçon `/teach`, dernière reconduction ;
  - ratio méta/produit **1 %** des tokens de sortie (46 % au cycle précédent) ;
  - `TODO.md` : hook `/clear` clos par renvoi à la synthèse mods ; skill `/pr`
    et audit « mettre de l'ordre » clos, chacun avec déclencheur de
    réouverture ; `dmi: true` sur les commands rituelles rejeté ; S10 effort
    clos.
- **Réglages commités** (`e973a00`) : effort `high` sur Fable 5.2, clé
  `attribution` en forme objet, `skipWorkflowUsageWarning`.
- **Quatre commits poussés** sur `main` : `124411e` (checkpoint du 30/10, resté
  local un mois), `0088721` (action insights, `Closes #8`), `e973a00`,
  `369c18d` (fin de cycle).
- **Dossier de sources « évolution des modèles et workflow »** :
  `tasks/model-evolution-2026-11/sources.md` — 18 documents officiels Anthropic
  recensés sur deux axes (prompting des modèles actuels ; choix du modèle et de
  l'effort), niveau de lecture marqué par source, 8 points d'accroche factuels
  sans verdict, contradictions entre sources listées.
- Mémoire : `feedback_insights_protocol` commence désormais par la lecture du
  corps de l'issue de rappel.

## En cours

- **Chantier « audit du workflow » ouvert, aucune modification faite.** But
  fixé par Greg : audit méticuleux et exhaustif pour aligner la pratique sur
  les best practices Anthropic. Matière première : `sources.md` ci-dessus.
  Chantier méta : il comptera dans le ratio du cycle du 26/12.
- Chantier mods toujours en suspens, aucun code écrit (prérequis : autonomie
  TypeScript de Greg, autoformation). Spec v0 et déclencheurs dans
  `tasks/mods-2026-10/synthese.md` §7-8.
- `zsh/.zshrc` : une ligne `export LC_MESSAGES=en_US.UTF-8` non commitée
  depuis le 09/11, à la main de Greg.

## Prochaines étapes

1. **Audit du workflow — commencer par un mode plan.** La tâche est
   d'envergure (CLAUDE.md global, 8 skills, 7 commands, 2 agents, 5 hooks,
   `settings.json`, 15 mémoires, `tasks/lessons-inbox.md`,
   `docs/methodology/`) : pas de modification avant un plan écrit et validé.
   Livrable du mode plan : **`tasks/model-evolution-2026-11/plan.md`**,
   consigné et reprenable sur plusieurs sessions, qui fixe :
   - le **périmètre** (dotfiles seuls, ou aussi les CLAUDE.md de projets et la
     mémoire des autres projets) et le **modèle cible** de l'audit ;
   - l'**inventaire** de la surface, fichier par fichier, avec un statut
     (à auditer / audité / modifié / laissé tel quel) ;
   - la **méthode** : grille de `shared/prompt-audit.md` (skill `claude-api`),
     constats au format localisation / texte cité / pattern / raison /
     confiance ; rapport d'audit séparé du diff proposé ; un retrait est une
     hypothèse, testée sur les evals existants avant d'être gardée ;
   - le **découpage en lots** (par exemple : réglages et modèles épinglés ;
     CLAUDE.md global ; commands et skills ; agents ; mémoire et inbox ;
     prose vers hook), un critère de vérification par lot ;
   - les **sources restant à lire** avant de conclure (pages résumées ou
     tronquées de `sources.md` §2, guides Opus 5.5 / Sonnet 5.5 / Haiku 5.5,
     memory guide, sub-agents).
2. **Hiérarchiser les modifications avant d'en appliquer une seule.** Les plus
   impactantes d'abord. Quand le compromis n'est pas évident, tableau de
   départage soumis à Greg, grille du cycle /insights (Impact / Coût / Risque
   de régression, 1-3, sans score composite) augmentée de deux colonnes :
   **Preuve** (documenté et mesuré par Anthropic / documenté / heuristique)
   et **Vérifiable par** (eval existante, commande, ou rien). Verdicts un
   point par tour.
3. **Points d'accroche déjà relevés**, à instruire dans l'audit
   (`sources.md` §5) : effort global `xhigh` contre défaut `medium` ; Fable
   par défaut contre Opus 5.5 recommandé comme point de départ ; modèles
   épinglés sans effort fixé ; mentions d'historique dans le CLAUDE.md
   global ; procédures d'interview longues ; règles en prose candidates à un
   hook. Deux outils non testés : `/claude-api prompt-audit` et
   `/doctor prompt-audit`.
4. **Chantier mods, à la reprise** (quand Greg se déclare prêt en
   TypeScript) : branche `feat/context-ledger-mod`, puis `/coach-pedagogique`
   avec le registre de contexte comme artefact ; premier tour sur l'objectif
   d'apprentissage (modèle événements / `$` / `next` / pinned / fail-open) et
   le calibrage du scaffolding. L'étape 1-2 du coach produit
   `tasks/mods-2026-10/plan.md` (paliers M0–M6, un critère par palier)
   **avant** tout fichier dans `claude/mods/` ; décisions à y prendre :
   mécanisme de chargement (dossier de skills auto-chargé,
   `CLAUDE_CODE_PLUGIN_DIRS`, marketplace dossier — candidat ADR si 4ᵉ famille
   dans `install.sh` / README), emplacement du script d'analyse, chemin du
   JSONL. Dev loop : `claude --plugin-dir ~/dotfiles/claude/mods/context-ledger`.
   Rituel : `claude plugin test` + un run réel vérifié contre le JSONL ;
   `/code-review` avant PR ; famille `**Mods**` dans les deux README ;
   `validate` + `tsc` à chaque bump de Claude Code. Second mod ensuite :
   rédaction des secrets dans les résultats d'outils (synthèse §5).
5. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh`
   (purge des trois liens morts), `~/.zshrc.local` (mode 600) avec
   `export TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
   actuelle — jamais via le chat ni `gcloud … describe`. Le pull apporte la
   règle `user-message-first` et les réglages du 29/11.
6. **Petits restes `~/explain`** (sans urgence) : `origine` de
   `concepts/shell/env-et-shebang.md` ; `/progress` à lancer dans `~/explain`
   (son `progress.md` date du 2026-10-04) ; lien mort
   `cloud-run-job-command-passing.md` (écrire la fiche ou retirer les
   mentions).
7. **`datatalent`, hors périmètre** : `CLAUDE.md` local non versionné encore
   aligné sur l'ancienne doctrine `~/explain/` (l. 54, 129, 168-204, 228,
   266-267) — à purger ou laisser mourir (projet clos).
8. Points tech-watch pour Greg (`tasks/tech-watch-2026-10/plan.md` §5
   Phase 4) : dates sans année, égalités sans signal d'engagement,
   `Owner domains` sans propriétaire ; budget de 10 pages à mesurer sur deux
   ou trois sujets avant de toucher au seuil.
9. Purge des logs fuités (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
   échéance du 2026-11-08 passée ; vérification facultative non faite.
10. Cycle `/insights` du 2026-12-26 et items dormants : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session du 2026-10-30 au 2026-11-29 :
  - **Greg** : R1 amendé « fold-first » (30/10).
  - **Greg** (cycle insights, un point par tour) : `attribution-setting`
    validée ; C3 retenue comme action unique ; leçon « forme > prohibition »
    reconduite une dernière fois ; ligne de ratio ajoutée ; hook `/clear`,
    skill `/pr` et audit workflow clos ; `dmi: true` rejeté ; S10 clos et
    réglages commités ; push après la fin de l'ordre du jour.
  - **Greg** : prochain chantier = audit du workflow, mode plan d'abord,
    modifications hiérarchisées, tableau de départage quand le compromis
    n'est pas évident.
  - **Claude, signalées** : C3 resserrée de quatre règles à une seule,
    prescrite comme forme ; déclencheur de la leçon élargi à toute leçon
    `/teach` ; grille de départage de l'audit augmentée des colonnes Preuve
    et Vérifiable par (proposition, à confirmer dans le plan).
  - **Claude, erreurs corrigées** : cycle entamé sans lire le corps de
    l'issue #8 (mémoire du protocole amendée) ; premier décompte des commits
    à 70, corrigé à 158 (dépôts sous `~/Documents/de/` omis).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-30 14:07
Session : f435921f-3079-4cba-9c2a-90cf46dc08b1

## Tâches complétées

- **Question « /teach TypeScript en dossier annexe ? » instruite** : réponse
  oui au regard d'ADR-0007 (workspace teach = repo dédié hors dotfiles, motif
  `~/learning-<sujet>`, 16 existants) et de la leçon inbox ADR-0008 (un
  `~/learning-typescript` séparé de la branche du mod évite un second
  workspace hybride coaching + teach). Prompt de lancement borné rédigé
  (périmètre « lire `claude-code.d.ts`, écrire `register.ts` », 3 à 5 leçons,
  critère de sortie binaire sur `examples/tool-call.ts`). **Non utilisé** :
  Greg choisit d'apprendre TypeScript par ses propres moyens, hors outillage
  learning. Aucun fichier créé, rien à committer.
- Vérifié au passage : `examples/tool-call.ts` n'existe pas sur disque (skill
  bundled) ; seule copie locale des types :
  `~/.claude/plugins/marketplaces/claude-code-plugins/mods/types/claude-code.d.ts`.

## En cours

- **Chantier mods en suspens**, aucun code écrit. Prérequis déclaré :
  autonomie TypeScript acquise par Greg hors session (autoformation, pas de
  `/teach`). Spec v0 du registre de contexte dans
  `tasks/mods-2026-10/synthese.md` §8 ; déclencheurs de réouverture en §7.

## Prochaines étapes

1. **Reprise du chantier mods, quand Greg se déclare prêt en TypeScript** :
   branche `feat/context-ledger-mod`, puis `/coach-pedagogique` avec le
   registre comme artefact. Premier tour du coach : objectif d'apprentissage
   (modèle événements / `$` / `next` / pinned / fail-open, pas les noms de
   champs) et calibrage du scaffolding, désormais sur une base TS acquise.
   Optionnel avant : 30 min de `code-mentor` sur `examples/tool-call.ts` de la
   skill bundled `plugin-authoring` (à charger via la skill, absent du disque).
2. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6, un critère de vérification par palier) **avant** tout fichier dans
   `claude/mods/`. Décisions à y prendre : mécanisme de chargement définitif
   (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`, marketplace
   dossier — candidat ADR si 4ᵉ famille dans `install.sh` / README),
   emplacement du script d'analyse, chemin du JSONL. Dev loop :
   `claude --plugin-dir ~/dotfiles/claude/mods/context-ledger`.
3. Rituel du chantier mods : `claude plugin test` + un run réel vérifié contre
   le JSONL ; `/code-review` sur le diff avant PR ; checklist multi-fichiers
   (famille `**Mods**` dans les deux README) ; `validate` + `tsc` à chaque
   bump nocturne de Claude Code.
4. **Petits restes `~/explain`** (sans urgence) : renseigner l'`origine` de
   `concepts/shell/env-et-shebang.md` si Greg s'en souvient ; `/progress` à
   lancer dans `~/explain` (son `progress.md` date du 2026-10-04) ; lien mort
   `cloud-run-job-command-passing.md` à trancher (écrire la fiche ou retirer
   les mentions).
5. **`datatalent`, hors périmètre** : son `CLAUDE.md` local (non versionné)
   décrit encore `~/explain/` comme espace propre au projet, avec `journal.md`
   et `rétro-todo.md` à la racine (l. 54, 129, 168-204, 228, 266-267) —
   doctrine périmée depuis le 18/09, à purger ou laisser mourir (projet clos).
6. Second mod, après le premier : rédaction des secrets dans les résultats
   d'outils (incident 2026-10-11), spec dans la synthèse §5.
7. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh`
   (purge des trois liens morts), `~/.zshrc.local` (mode 600) avec `export
   TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine
   actuelle — jamais via le chat ni `gcloud … describe`.
8. Points tech-watch pour Greg (`plan.md` §5 Phase 4) : dates sans année,
   égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
   budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au
   seuil.
9. Purge des logs fuités (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
   effective au plus tard le 2026-11-08 ; vérification facultative après.
10. Items dormants et cycle `/insights` du 2026-11-26 : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). Le chantier
    mods compte toujours comme chantier méta ouvert dans le ratio
    méta/produit (46 % au cycle du 26/10), même en suspens.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session 2026-10-30 :
  - **Greg** : TypeScript s'apprend en autonomie, hors `/teach` et hors
    workspace `~/learning-*` ; le chantier mods attend ce prérequis. Motif :
    productivité future, sujet jugé trop large pour un `/teach` court.
  - **Claude, signalée** : si l'autoformation est reprise plus tard via
    `/teach`, le dossier est `~/learning-typescript` (ADR-0007), jamais la
    branche du mod — un second workspace hybride déclencherait la refonte
    d'ADR-0008 (leçon inbox du 2026-10-26).

## Blocages

- Aucun. Le chantier mods est en attente volontaire, pas bloqué.

---

## Checkpoint précédent — 2026-10-29 12:42
Session : e093589c-f287-4a54-ad93-367c84504061

## Tâches complétées

- **Chantier annexe « métadonnées pour `~/explain` » bouclé de bout en bout**
  (déclenché par un tutoriel Claude.ai « frontmatter typé + index DuckDB »).
  Avis rédigé dans `~/explain/tasks/avis-metadonnees-2026-10-29.md` (mesures :
  54 `.md`, 0 frontmatter, 0 appel Grep/Glob vers `~/explain` en 30 jours ;
  tutoriel jugé sur-dimensionné), puis un point par tour :
  - **A retenue** : frontmatter minimal `origine` / `date` / `verifie`, sans
    index. Backfill de **44/44 fiches** (`date` 44/44, `origine` 43/44 —
    absente sur `concepts/shell/env-et-shebang.md`, source introuvable, champ
    omis plutôt que deviné ; `verifie` sur 8 fiches rejouées).
  - **B armée** : déclencheur nommé dans `~/explain/CLAUDE.md` (≥ 3 commandes
    pour localiser une fiche, question fraîcheur/provenance sans réponse en une
    commande, ou > ~200 fiches). Aucun code d'index.
  - **Racine rangée** : 9 fichiers de pilotage DataTalent → `archive/datatalent/`
    (`git mv`), 33 références absolues + 2 relatives réécrites. Liens cassés : 2
    avant, 2 après (fiche `cloud-run-job-command-passing.md` jamais écrite).
  - `~/explain/CLAUDE.md` créé ; une ligne ajoutée au CLAUDE.md global
    (section Documentary Methodology) ; mémoire `explain-learning-folder`
    (projet sf_airflow) mise à jour.
- **Cinq commits, tous poussés** : `~/explain` `0fa6903`, `ea991ac`, `458df55` ;
  `~/dotfiles` `db8cc87` ; `datatalent` `017f867` via **PR #99 mergée**
  (`main` protégé : mon premier commit direct sur `main` était une erreur,
  rattrapée par branche + PR).
- `CLAUDE.md` local non versionné de `datatalent` : deux pointeurs
  (`decisions-terraform.md`, `roadmap-terraform.md`) corrigés.

## En cours

- Rien d'ouvert sur ce chantier. Chantier mods inchangé : aucun code écrit.

## Prochaines étapes

1. **Branche `feat/context-ledger-mod`**, puis `/coach-pedagogique` avec le
   registre comme artefact. Spec v0 dans `tasks/mods-2026-10/synthese.md` §8.
   Premier tour du coach : objectif d'apprentissage (modèle événements / `$` /
   `next` / pinned / fail-open, pas les noms de champs) et calibrage du
   scaffolding selon l'aisance TypeScript (si bases à acquérir : `/teach` court
   avant). Optionnel avant : 30 min de `code-mentor` sur `examples/tool-call.ts`
   de la skill bundled `plugin-authoring`.
2. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6, un critère de vérification par palier) **avant** tout fichier dans
   `claude/mods/`. Décisions à y prendre : mécanisme de chargement définitif
   (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`, marketplace
   dossier — candidat ADR si 4ᵉ famille dans `install.sh` / README), emplacement
   du script d'analyse, chemin du JSONL. Dev loop : `claude --plugin-dir
   ~/dotfiles/claude/mods/context-ledger`.
3. Rituel du chantier mods : `claude plugin test` + un run réel vérifié contre
   le JSONL ; `/code-review` sur le diff avant PR ; checklist multi-fichiers
   (famille `**Mods**` dans les deux README) ; `validate` + `tsc` à chaque bump
   nocturne de Claude Code.
4. **Petits restes `~/explain`** (sans urgence) : renseigner l'`origine` de
   `env-et-shebang.md` si Greg s'en souvient ; `/progress` à lancer dans
   `~/explain` (son `progress.md` date du 2026-10-04 et ne mentionne rien de
   cette session) ; lien mort `cloud-run-job-command-passing.md` toujours à
   trancher (écrire la fiche ou retirer les mentions).
5. **`datatalent`, hors périmètre** : son `CLAUDE.md` local (non versionné)
   décrit encore `~/explain/` comme espace propre au projet, avec `journal.md`
   et `rétro-todo.md` à la racine (l. 54, 129, 168-204, 228, 266-267) — doctrine
   périmée depuis le rangement du 18/09, à purger ou laisser mourir (projet clos).
6. Second mod, une autre semaine : rédaction des secrets dans les résultats
   d'outils (incident 2026-10-11), spec dans la synthèse §5.
7. **Autre machine** : `git pull` (dotfiles **et** explain), `install.sh`
   (purge des trois liens morts), `~/.zshrc.local` (mode 600) avec `export
   TECH_WATCH_MCP_TOKEN=…`, valeur lue dans un terminal de la machine actuelle —
   jamais via le chat ni `gcloud … describe`.
8. Points tech-watch pour Greg (`plan.md` §5 Phase 4) : dates sans année,
   égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
   budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au
   seuil.
9. Purge des logs fuités (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`) :
   effective au plus tard le 2026-11-08 ; vérification facultative après.
10. Items dormants et cycle `/insights` du 2026-11-26 : voir
    `tasks/insights-actions.md` (« Ordre du jour reconduit »). Le chantier
    `~/explain` ajoute un chantier méta de plus à compter dans le ratio
    méta/produit (46 % au cycle du 26/10).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — chantier `~/explain` du 2026-10-29. Source :
  `~/explain/tasks/avis-metadonnees-2026-10-29.md` (sections « Décision » et
  « Exécution »).
  - **Greg** : A retenue ; B armée via le CLAUDE.md d'explain uniquement ;
    racine → `archive/datatalent/`.
  - **Claude, signalées** : slugs `origine` = nom du dossier projet sans
    `brief_` (`explain` pour l'étude autonome) ; dates backfillées depuis le
    contexte des fiches puis le journal DataTalent, premier commit en dernier
    recours ; `progress.md` d'explain laissé tel quel (checkpoints datés citant
    les anciens noms) ; règle frontmatter répétée dans le CLAUDE.md global parce
    que celui d'explain n'est pas chargé quand le CWD est un autre repo.
  - **Claude, erreur corrigée** : commit direct sur `main` protégé de
    `datatalent` (aucune exemption déclarée là-bas) → branche + PR #99.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-26 08:57
Session : b905eafa-527b-4718-be1e-80446a0a5fd1

## Tâches complétées

- **Cycle /insights 2026-10-26 fait** (rapport
  `~/.claude/usage-data/report-2026-10-26-075720.html`, 48 sessions
  analysées sur 64, fenêtre 25/09 → 26/10), protocole v3, un point par
  tour :
  - fiche `check-before-delivery` **validée à n = 1** (une seule session
    `/teach` après le fix, Go leçon 0001 du 21/10, ligne `Checked:` présente
    avec 4 corrections, zéro correction utilisateur, leçon non encore
    exercée) ; `/immunize` de « forme > prohibition » reporté au 26/11 ;
  - roadmap hors repo : §6 P4 « archivé, n = 0 », T3 et ligne §3 alignées ;
  - option `candide-*` (~1,7 $) retirée de l'agenda → event-driven ; règle 7
    actée à n = 1 dans le seul README de `claude-md-skill` ;
  - ratio méta/produit : **46 % des tokens de sortie** (vs 28 %), signal muet
    car un chantier méta ouvert à chaque cycle ; condition conservée telle
    quelle ;
  - scoring 3 axes de 10 candidats, règle « une seule action » contestée
    (trois candidats à coût 1) puis confirmée ; **action unique S1** :
    `"attribution": false` dans `claude/settings.json`, test A/B en bac à
    sable concluant (trailer présent sans setting, absent avec ; l'instruction
    injectée bascule à chaud). Fiche `attribution-setting`, revue le
    2026-11-26.
  - Issue #7 fermée.
- **Cinq commits poussés** sur `main` (`131e073` → `fb00606`) : synthèse
  mods et checkpoint du 14/10 jamais poussés, setting d'attribution, cycle
  /insights, leçon inbox ADR-0008 venue de learning-dlt.
- Mémoire : `feedback_no_coauthor` pointe vers le setting ; mémoire roadmap
  et index mis à jour (§6 corrigé).

## En cours

- **Chantier mods ouvert, aucun code écrit** : premier mod = registre de
  contexte (observe-only, JSONL par session + script d'analyse pour
  `/insights`), sous `/coach-pedagogique`. Spec v0 dans
  `tasks/mods-2026-10/synthese.md` §8.
- `tasks/lessons-inbox.md` : une entrée à n = 1 (ADR-0008 ne couvre pas le
  workspace teach en CWD, dérogation learning-dlt), à trier au prochain
  `/immunize`.

## Prochaines étapes

1. **Branche `feat/context-ledger-mod`**, puis `/coach-pedagogique` avec le
   registre comme artefact. Premier tour du coach : objectif d'apprentissage
   (modèle événements / `$` / `next` / pinned / fail-open, pas les noms de
   champs) et calibrage du scaffolding selon l'aisance TypeScript (si bases à
   acquérir : `/teach` court avant). Optionnel avant : 30 min de
   `code-mentor` sur `examples/tool-call.ts` de la skill bundled
   `plugin-authoring`.
2. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6, un critère de vérification par palier) **avant** tout fichier dans
   `claude/mods/`. Décisions à y prendre : mécanisme de chargement définitif
   (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`, marketplace
   dossier — candidat ADR si 4ᵉ famille dans `install.sh` / README),
   emplacement du script d'analyse, chemin du JSONL (à côté de
   `~/.claude/usage-data/session-meta/` ?). Dev loop : `claude --plugin-dir
   ~/dotfiles/claude/mods/context-ledger`, pas le dossier `dev-mods`.
3. Rituel : `claude plugin test` + un run réel vérifié contre le JSONL ;
   `/code-review` sur le diff avant PR ; checklist multi-fichiers (famille
   `**Mods**` à créer dans les deux README) ; `validate` + `tsc` à chaque bump
   nocturne de Claude Code.
4. **Second mod, une autre semaine** : rédaction des secrets dans les
   résultats d'outils (incident 2026-10-11), spec dans la synthèse §5.
5. **Autre machine** : `git pull`, `install.sh` (purge des trois liens morts),
   `~/.zshrc.local` (mode 600) avec `export TECH_WATCH_MCP_TOKEN=…`, valeur
   lue dans un terminal de la machine actuelle — jamais via le chat ni
   `gcloud … describe`. Le setting `attribution: false` y arrive par le pull.
6. **Points tech-watch pour Greg** (`plan.md` §5 Phase 4) : dates sans année,
   égalités sans signal d'engagement, `Owner domains` sans propriétaire ;
   budget de 10 pages à mesurer sur deux ou trois sujets avant de toucher au
   seuil.
7. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`)
   : effective au plus tard le 2026-11-08 ; vérification facultative après.
8. Cycle `/insights` du 2026-11-26 : item 1 de l'ordre du jour reconduit dans
   `tasks/insights-actions.md` (revue `attribution-setting`, `/immunize`
   « forme > prohibition » après deux ou trois leçons Go, constat 1 de
   `TODO.md` à fermer par renvoi au déclencheur mods, ratio à remesurer).

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — cycle /insights du 2026-10-26 :
  - **Greg** : `check-before-delivery` validée à n = 1 avec réserve,
    `/immunize` reporté au 26/11 ; condition du signal méta/produit laissée
    telle quelle (compte de chantiers par cycle proposé, non retenu).
  - **Greg** : option `candide-*` non dépensée → event-driven ; règle 7 actée
    sans généralisation ; ligne §3 de la roadmap rayée.
  - **Greg** : règle « une seule action » maintenue après contestation ;
    **Claude** : l'amendement « une comportementale + une mécanique
    vérifiable le jour même » formulé, non adopté faute de cas (B1 et D ne
    tenaient pas au scoring : impact surnoté).
  - **Greg** : S1 setting plutôt que hook F1 (supprimer la cause, pas
    intercepter l'effet ; un seul mécanisme par règle). G (`/review-fix`) et
    H (rejeu headless) non retenus : boucle déjà encodée trois fois / chantier
    fermé, coût 3 ; conservés en event-driven avec déclencheur nommé.
  - **Claude, signalée** : facets et session-meta de `~/.claude/usage-data/`
    conservent des sessions de septembre dont les transcripts sont purgés ;
    la revue d'une fiche ne peut s'appuyer que sur les transcripts encore
    présents. Les 16 sessions `dbt-agent-testbed` sont des micro-tests
    (0,02 M tokens) : la lecture en tokens du ratio est la fiable.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-14 12:01
Session : e8a211f1-b4e7-4c9e-85c2-fde9927c8923

## Tâches complétées

- **Étude des mods Claude Code** (veille du 12/10, skill bundled
  `plugin-authoring`, types `claude-code.d.ts` lus sur deux builds — 2.1.296
  le 13/10, 2.1.299 le 14/10 après mise à jour automatique nocturne, +556
  lignes) : anatomie, chargement, modèle d'événements, outillage
  (`validate`, `tsc`, `test`), fail-open, limites de dessin. Sept candidats
  évalués avec la grille I/C/R/déclencheur de `TODO.md`, scores valeur /
  complexité 1-10. Ce que les mods voient et contrôlent du contexte
  (`session.append`, `session.measure`, `$.session.usage({ breakdown })`,
  `session.compact`, `turn.step`) et trois limites (pas de fenêtrage par
  requête, compaction maison vs preserved thinking non prouvé, estimations).
  Livrable : **`tasks/mods-2026-10/synthese.md`** (8 sections, spec v0 du
  registre en §8).
- Brainstorming hors mods (structured outputs, idées de projets, deep
  research Jev) mené puis **non conservé** à la demande de Greg : deux notes
  `tasks/` supprimées avant commit.
- Rien écrit dans `~/.claude/dev-mods/` ; aucune question de hot-reload
  posée malgré deux chargements de `plugin-authoring`.
- `~/dotfiles` sur `main`, propre après commit de la synthèse et de ce
  checkpoint.

## En cours

- **Chantier mods ouvert** : premier mod = **registre de contexte**
  (observe-only, JSONL par session + script d'analyse pour `/insights`),
  mené sous `/coach-pedagogique` avec l'appropriation des mods comme
  objectif explicite. Aucun code écrit ; spec v0 dans la synthèse §8.

## Prochaines étapes

1. **Branche `feat/context-ledger-mod`** pour le code (docs déjà commitées
   sur `main`).
2. **Session suivante** : `/catchup` → lire `tasks/mods-2026-10/synthese.md`
   (§8) → optionnel : 30 min de `code-mentor` sur `examples/tool-call.ts` de
   la skill bundled `plugin-authoring` → `/coach-pedagogique` avec le registre
   comme artefact. Premier tour du coach : formuler l'objectif d'apprentissage
   (le modèle événements / `$` / `next` / pinned / fail-open, pas les noms de
   champs, périssables) et calibrer le niveau de scaffolding selon
   l'aisance en TypeScript (si bases TS à acquérir : `/teach` court avant).
3. L'étape 1-2 du coach produit **`tasks/mods-2026-10/plan.md`** (paliers
   M0–M6 de la spec v0, un critère de vérification par palier) **avant** tout
   fichier dans `claude/mods/`. Décisions à y prendre : mécanisme de
   chargement définitif (dossier de skills auto-chargé, `CLAUDE_CODE_PLUGIN_DIRS`,
   marketplace dossier — candidat ADR si 4ᵉ famille dans `install.sh` /
   README), emplacement du script d'analyse, chemin du JSONL (à côté de
   `~/.claude/usage-data/session-meta/` ?). Dev loop : `claude --plugin-dir
   ~/dotfiles/claude/mods/context-ledger`, pas le dossier `dev-mods`.
4. Rituel : `claude plugin test` + un run réel vérifié contre le JSONL ;
   `/code-review` sur le diff avant PR ; checklist multi-fichiers (famille
   `**Mods**` à créer dans les deux README).
5. **Second mod, une autre semaine** : rédaction des secrets dans les
   résultats d'outils (incident 2026-10-11, `session.append` porte
   `tool-result`, `$.env.get`), spec dans la synthèse §5.
6. **Autre machine** : `git pull`, `install.sh` (purge des trois liens morts),
   `~/.zshrc.local` (mode 600) avec `export TECH_WATCH_MCP_TOKEN=…`, valeur
   lue dans un terminal de la machine actuelle — jamais via le chat ni
   `gcloud … describe`.
7. **Points tech-watch pour Greg**, laissés en suspens par décision du 13/10
   (`plan.md` §5 Phase 4) : dates sans année, égalités sans signal
   d'engagement, `Owner domains` sans propriétaire ; budget de 10 pages à
   mesurer sur deux ou trois sujets avant de toucher au seuil.
8. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`)
   : effective au plus tard le 2026-11-08 ; vérification facultative après.
9. Cycle `/insights` du 2026-10-26 (`tasks/insights-actions.md`) : remesurer
   le ratio méta/produit **avec le chantier mods déclaré ouvert**.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session 2026-10-13/14 :
  - **Greg** : premier mod = registre de contexte, malgré une valeur
    estimée 3/10 aujourd'hui (6 si runs longs autonomes ; complexité 5) —
    choix assumé comme véhicule d'appropriation des mods et prérequis de
    toute automatisation de contexte ; déclencheur assumé = le premier run
    long planifié, pas une friction.
  - **Greg** : approche pédagogique (implémenter en s'appropriant) plutôt
    que livraison directe ; **Claude, acceptée** : instrument =
    `/coach-pedagogique` (niche « livraison d'un vrai artefact par
    scaffolding ») et non `/teach`.
  - **Greg** : brainstorming hors mods non conservé ; **Claude** : les deux
    notes supprimées, leur part mods reversée dans la synthèse.
  - **Claude, signalées** : mods de contrôle (taille des résultats
    d'outils, compaction maison) **seulement armés par une mesure du
    registre** ; règle de conception pour toute automatisation future
    « un run = un contexte, état transmis par fichier ou sortie structurée »
    à consigner dans un CLAUDE.md ou un plan, pas dans un mod ; dérive d'API
    constatée (bump nocturne) → `validate` + `tsc` à chaque bump.
  - Déclencheurs de réouverture (synthèse §7) : 2ᵉ oubli de `/progress`
    avant `/clear` → mod `command.run` ; sortie de l'early access → migration
    des guards réévaluée ; première friction de contexte → mods de contrôle.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-12 15:39
Session : 0a5fa4bd-f832-46dc-af93-22fcefa3c3d6

## Tâches complétées

- **Première veille réelle faite** : `/tech-watch "Claude Code mods"` en session
  interactive, terminal neuf, `TECH_WATCH_MCP_TOKEN` sourcée, passerelle stdio
  avec bearer. Rapport :
  `~/tech-watch/tech-watch-claude-code-mods-2026-10-12.md` (216 lignes, 20
  classées + 3 primaires, 6 Essential, ~7,5 min, 65 k tokens côté fork,
  21 appels d'outils). arXiv vide (attendu), Tier 3 non lancé (53 uniques ≥
  seuil 12), 10/10 pages ouvertes, 13 pages web `unverified` (budget épuisé +
  un 403 Medium), StationX lu tronqué.
- **Observation 1 confirmée** : l'en-tête s'arrête à `**Notes**:` puis `---`
  (finding [2] de la PR #6, validé par un run réel).
- **Observation 2 sans symptôme** : le fork a écrit dans `~/tech-watch/` sans
  demande de permission remontée ni blocage. Le mécanisme (règle
  `Edit(~/tech-watch/**)` héritée ou autre chemin d'auto-approbation) n'est pas
  distingué, mais `permissionMode: acceptEdits` dans l'agent n'est pas
  nécessaire.
- `~/dotfiles` sur `main`, propre, synchronisé avec `origin` ; aucune PR
  ouverte.

## En cours

- Rien.

## Prochaines étapes

1. **Autre machine** : `git pull`, `install.sh` (purge des trois liens morts),
   `~/.zshrc.local` (mode 600) avec `export TECH_WATCH_MCP_TOKEN=…`, valeur lue
   dans un terminal de la machine actuelle — jamais via le chat ni
   `gcloud … describe`.
2. **Points pour Greg** (`plan.md` §5 Phase 4), maintenant qu'une veille réelle
   existe pour les illustrer : dates sans année (le run a lu « Oct 4 » dev.to
   comme 2026 en le justifiant dans les Notes — statu quo, règle à trancher :
   statu quo ou `unverified`) ; égalités sans signal d'engagement ; `Owner
   domains` sans propriétaire.
3. **Budget de 10 pages** : 13 pages web laissées `unverified` sur ce sujet
   dense. Friction à mesurer sur deux ou trois sujets différents avant de
   toucher au seuil — pas d'action maintenant.
4. **Purge des logs fuités** (`YOUTUBE_API_KEY` ancienne, révisions ≤ `00008`
   du serveur) : effective au plus tard le 2026-11-08 par rétention `_Default`
   30 jours ; rien à faire sauf vérification facultative après cette date.
5. Cycle `/insights` du 2026-10-26 et items dormants :
   `tasks/insights-actions.md`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles).

## Décisions prises

- Track léger, sans ADR — session 2026-10-12 :
  - **Greg** : sujet de la première veille réelle = « Claude Code mods » ;
    checkpoint direct sans revue du top 6 Essential en chat.
  - **Claude, signalée** : observation 2 déclarée « sans symptôme » plutôt que
    « confirmée » — l'héritage de la règle `Edit(…)` par le fork n'est pas
    prouvé, seule l'absence du symptôme redouté l'est.

## Blocages

- Aucun.

---

---

## Checkpoint précédent — 2026-10-11 22:57
Session : 5de2980a-ab5e-44ad-8a90-634ef8ddacde

## Tâches complétées

- **Revue de la PR serveur #3** (`/code-review 3 high`, session neuve CWD
  serveur, puis triage ici, un finding par tour) : 4 findings, 4 traités, 0
  écarté. [1] MEDIUM placeholder `.env.example` valide → vide, fail-closed
  (`31a9ad7`, message amendé sans trailers d'attribution, push forcé par Greg) ;
  [2] alias ASGI → `starlette.types` (`d5efb8b`) ; [3] warning de token absent
  déplacé au scope `lifespan`, jamais envoyé en stdio, 2 tests (`f6999f7`) ;
  [4] ADR → pas de nouvel ADR, pointeur README (`562bb68`).
- **PR #3 mergée** (`b9b4c31`, merge commit, branche conservée), corps mis à jour
  (test plan 107 tests, table de revue). GitGuardian vert.
- **Cloud Run redéployé** : révision `00013-twd` = `main` (401 sans en-tête,
  401 mauvais token, 200 bon token ; variables intactes ; aucun faux warning).
- **ADR-0017** : option G (OAuth MCP) ajoutée, rejetée, avec déclencheur de
  réouverture (`639ba6d`) ; puis `Proposed` → **`Accepted`** (`83f94bd`).
- **Rotation `YOUTUBE_API_KEY` faite** : nouvelle clé « tech-watch-mcp
  2026-10-11 » (restreinte à YouTube Data API v3) dans `youtube-tech-scraper`,
  révision `00014-2gv` ; empreintes des deux révisions différentes et non
  vides ; smoke test MCP vert avec l'ancienne clé supprimée ; « API key 1 »
  supprimée. Valeur jamais passée par le chat.
- Aucune PR ouverte ; `~/mcp-server-code` et `~/dotfiles` sur `main`,
  synchronisés avec `origin`, arbres propres.

## En cours

- Rien.

## Prochaines étapes

1. **Première veille réelle** en session interactive, depuis un terminal neuf
   (`TECH_WATCH_MCP_TOKEN` sourcée) : observer l'héritage de
   `Edit(~/tech-watch/**)` par le fork (sinon `permissionMode: acceptEdits`
   dans l'agent) et que l'en-tête s'arrête à `**Notes**:` (finding [2] de la
   PR #6, non rejoué).
2. **Autre machine** : `git pull`, `install.sh` (purge des trois liens morts),
   `~/.zshrc.local` (mode 600) avec `export TECH_WATCH_MCP_TOKEN=…`, valeur lue
   dans un terminal de la machine actuelle — jamais via le chat ni
   `gcloud … describe`.
3. **Points pour Greg** (`plan.md` §5 Phase 4), de préférence après la veille
   réelle : dates sans année (`check-dates.py` les montre en `fetched-noyear`,
   statu quo ou `unverified`) ; égalités sans signal d'engagement ; `Owner
   domains` sans propriétaire.
4. Cycle `/insights` du 2026-10-26 et items dormants :
   `tasks/insights-actions.md`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles). L'écart au plan consigné en §5 Phase 4
  (« `/code-review` sur les deux branches ») est résolu : la branche serveur a
  eu sa revue.

## Décisions prises

- **Bearer sur le serveur MCP tech-watch + passerelle stdio** → `adr/0017`
  (Accepted 2026-10-11). Option G (OAuth MCP) rejetée dans le même ADR, perte du
  connecteur claude.ai assumée comme durable, déclencheur de réouverture nommé.
- Track léger, sans ADR — décisions Greg du 2026-10-11 :
  - finding [1] : placeholder vide, sans longueur minimale de token dans le
    middleware (règle spéculative) ;
  - finding [2] : correctif dans la PR plutôt que renvoi à `/simplify` ;
  - finding [3] : warning au `lifespan` (variante retenue plutôt que simple note
    de docstring) ;
  - finding [4] : durable + G rejetée, pas de nouvel ADR ;
  - redéploiement de `main` (option b) plutôt que laisser la prod sur
    `512773e` ;
  - rotation `YOUTUBE_API_KEY` faite le jour même (alternative « acter
    l'exposition » écartée) ; fenêtre de logs fuités : purge au plus tard le
    2026-11-08 (rétention `_Default` 30 jours).
- **Claude, signalée** : un commit a reçu des trailers d'attribution
  contraires à la règle mémoire « No Co-Authored-By » ; corrigé par amend, push
  forcé fait par Greg (le hook `block-force-push` bloque Claude). Brouillon de
  feedback mis en file locale (`/feedback`).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-11 12:09
Session : 9820e7b9-f865-4bf1-8453-ee0d6b924790

## Tâches complétées

- **Chantier tech-watch clos — PR #6 mergée** (`0b5d243`, merge commit, branche
  distante conservée comme pour la PR #5) ; `plan.md` §5 « Phase 4 — Clôture »
  écrite et poussée sur `main` (`353f312`).
- **`/code-review 6 high`** (skill user-scope, session neuve) : 10 findings,
  triés un par tour, 9 traités en 10 commits, 1 écarté (note historique de
  `claude/evals/claude-md/README.md`, décision du matin). Détail et commits :
  `plan.md` §5 Phase 4 et corps de la PR #6.
- **Finding [1] HIGH clos de bout en bout** : endpoint Cloud Run `allUsers`
  sans auth, URL versionnée dans un repo public (~108 cloneurs uniques en 14
  jours). Décision du matin « acter + borner » (`max-instances` 20 → 2, alerte
  budget 10 €/mois, API Budgets activée) dépassée le jour même par le
  **bearer** : serveur `utils/auth.py` fail-closed (105 tests, révisions
  `00011` puis `00012` après rotation), agent en passerelle stdio `uvx
  mcp-proxy@0.13.0` avec `API_ACCESS_TOKEN` depuis `TECH_WATCH_MCP_TOKEN`
  (`~/.zshrc.local`, 600, sourcé par `zsh/.zshrc`). → `adr/0017`.
  Vérifié : `curl` 401/200, sondes K12 avec/sans token et `down`, E1 complet à
  travers la passerelle identique au rejeu final (0,86 $). Addendum daté dans
  `phase3/K12-probe-2026-10-10.md`.
- **Serveur** : branche `feat/bearer-auth` poussée, **PR #3 en brouillon**
  (https://github.com/GMartin-Data/tech-watch-mcp/pull/3), code déjà en
  production.
- **Incident** : première valeur du token affichée par erreur dans deux
  sorties de commande de la session (expansion `${VAR:-…}`, puis `ps`) ;
  token tourné aussitôt E1 terminé, ancienne valeur morte (401).
- Machine courante : `~/.zshrc.local` créé ; `install.sh` rejoué (purge
  vérifiée sur un lien mort planté, un lien étranger conservé, 29 liens sains).

## En cours

- Rien. La revue de la PR serveur #3 s'ouvre dans une session neuve, CWD
  `~/mcp-server-code` (cible `3` résolue par `gh` dans le repo courant).

## Prochaines étapes

1. **Session neuve dans `~/mcp-server-code`** : `/code-review 3 high`, triage,
   `gh pr ready 3`, merge ; puis `git pull` et vérifier que la révision Cloud
   Run `00012` correspond bien à `main`.
2. **ADR-0017** : passer `Status: Proposed` → `Accepted` (date, porte franchie :
   PR #6 mergée, E1 vert à travers la passerelle).
3. **Première veille réelle** en session interactive, depuis un terminal neuf
   (variable `TECH_WATCH_MCP_TOKEN` sourcée) : observer l'héritage de
   `Edit(~/tech-watch/**)` par le fork (sinon `permissionMode: acceptEdits`
   dans l'agent) et que l'en-tête s'arrête à `**Notes**:` (finding [2], non
   rejoué).
4. **Autre machine** : `git pull`, `install.sh` (purge des trois liens morts),
   `~/.zshrc.local` avec le token (README racine, « À réinstaller
   manuellement »).
5. Points pour Greg (`plan.md` §5 Phase 4) : règle des dates sans année
   (`check-dates.py` les montre en `fetched-noyear`, statu quo ou
   `unverified`) ; égalités sans signal d'engagement ; `Owner domains` sans
   propriétaire ; rotation de `YOUTUBE_API_KEY` (logs des révisions ≤ `00008`).
6. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles). Écart au plan, consigné en §5 Phase 4 :
  « `/code-review` sur les deux branches » — la branche serveur née de la revue
  (`feat/bearer-auth`, PR #3) attend la sienne.

## Décisions prises

- **Bearer sur le serveur MCP tech-watch + passerelle stdio dans l'agent**
  → `adr/0017` (Proposed). Décision intermédiaire « acter + borner » non écrite,
  ses mitigations conservées en défense en profondeur.
- Track léger, sans ADR — décisions Greg du 2026-10-11 (triage) :
  - finding [3] : ligne d'autorité « non établie = C » dans la grille plutôt
    qu'une exclusion hors score ;
  - finding [6] : purge ciblée dans `install.sh` plutôt qu'une recette
    documentée ;
  - finding [10] : note historique conservée (décision du matin maintenue) ;
  - revue de la PR serveur #3 dans une session neuve, CWD serveur.
- **Claude, signalées** : pas de rejeu pour les correctifs de libellé ([2],
  [3], [7], [8]), à vérifier au prochain run complet ; `check-dates.py`
  signale `fetched-noyear` sans échouer, la règle reste à Greg.

## Blocages

- Aucun côté chantier. Hors chantier : rotation de `YOUTUBE_API_KEY` à la main
  de Greg (le blocage « endpoint public sans auth » est levé par ADR-0017).

---

## Checkpoint précédent — 2026-10-11 09:51
Session : dd4cb97a-540a-4afe-bc2a-f23ecd9b21d8

## Tâches complétées

- **Phase 4 ouverte — quatre items sur six faits**, trois commits atomiques sur
  `feat/tech-watch-skill`, **branche poussée** et **PR #6 ouverte en
  brouillon** (https://github.com/GMartin-Data/dotfiles/pull/6, corps : résumé
  du chantier, test plan, revue à faire avant passage en « ready ») :
  - `c94e36a` **D2a** : ancien trio retiré (`claude/commands/tech-watch.md`,
    `claude/agents/tech-watch-scorer.md`, `claude/agents/scripts/fetch-sources.py`) ;
    `install.sh` lie `skills/tech-watch` et `agents/tech-watch.md`, les lignes
    du trio et du dossier `scripts` sont supprimées ; manifeste du plugin,
    `README.md` (listes Commands/Skills/Subagents, pointeur vers le dépôt privé
    `GMartin-Data/tech-watch-mcp` = D1), `claude/README.md` (Commands 7,
    Skills 8 avec famille « Veille », Agents 2, Serveurs MCP 2, précédent
    command→skill) et `claude/agent-memory/README.md` alignés. Ajustement
    adjacent inclus : `block-dbt` manquait dans la liste des hooks du README.
    Vérifié : `bash -n`, tests de parité commands/skills/agents vides,
    `plugin.json` valide, aucune référence résiduelle hors `tasks/`,
    `progress.md` et transcripts figés.
  - `f18cdce` **permission** : `Edit(~/tech-watch/**)` dans
    `claude/settings.json`. Vérifié par le guide Claude Code : les règles de
    chemin ne sont consultées que pour `Edit` et `Read` (jamais `Write`),
    `/home/…` serait relatif au dossier du settings, `~/` est la forme
    portable.
  - `80e8cd0` **`claude/evals/tech-watch/README.md`** : scénarios E1–E10 et
    où chacun a été joué, outillage (`run-eval.sh`, `probe-k12.sh`,
    `extract-run.sh`, `check-dates.py`), fixtures, recettes du rejeu final,
    résultats, frictions, doctrine d'étoffage. Chaque chemin cité vérifié.
- **Machine courante** : `install.sh` rejoué (symlinks `~/.claude/skills/tech-watch`
  et `~/.claude/agents/tech-watch.md` créés), trois symlinks obsolètes retirés
  (`unlink`), aucun lien pendant. La skill `tech-watch` est chargée en session.

## En cours

- Rien. La revue de code s'ouvre dans une session neuve sur la PR #6 (choix
  Greg : contexte frais par précaution).

## Prochaines étapes

1. **Session neuve** : `/code-review 6` (PR #6 ; seconde revue prévue par la
   phase 1 bis du plan, une par dépôt), triage un finding par tour, correctifs
   commités et poussés sur la branche.
2. PR #6 : passer de brouillon à « ready » (`gh pr ready 6`), merge, puis
   `plan.md` §5 : sous-section « Phase 4 » (ce qui a été fait, revue, PR) et
   clôture du chantier.
3. **Première veille réelle** en session interactive : observer si la règle
   `Edit(~/tech-watch/**)` est héritée par le fork (non documenté — sinon
   `permissionMode: acceptEdits` dans l'agent, valable si la session
   principale est en `default`).
4. Points pour Greg issus du rejeu final (`final-replay-2026-10-11/run.md`,
   « Observations ») : dates dev.to sans année (statu quo ou `unverified` ;
   `check-dates.py` à élargir aux graphies `10/7/2026`, `Oct 06, 2026`,
   jour-mois seul, et au bloc « Primary sources ») ; égalités sans signal
   d'engagement départagées par un critère inventé (règle K5) ; `Owner
   domains` à `not run (…)` sur un sujet sans propriétaire.
5. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles). Écart au plan : la phase 4 prévoyait
  `/code-review` « sur les deux branches » ; la branche serveur
  `fix/search-quality` a déjà eu sa revue en phase 1 bis, seule la branche
  dotfiles reste à revoir.

## Décisions prises

- Track léger, sans ADR — décisions du 2026-10-11 :
  - **Greg** : PR ouverte dans cette session, revue de code dans une session
    neuve (contexte frais) avec la PR pour cible. Ouverte en **brouillon**
    pour tenir le rituel « revue avant merge » du CLAUDE.md global.
  - **Claude, signalées** : règle `Edit(…)` plutôt que `Write(…)` (contrainte
    documentée) et plutôt que `additionalDirectories` (n'auto-approuve pas les
    écritures en mode `default`) ; `claude/evals/claude-md/README.md` ligne 79
    laissé tel quel (note historique sur `tech-watch-scorer`) ; `plan.md` non
    touché avant la fin de la phase 4.
- Décisions antérieures du chantier : `plan.md` §1 (D1–D6) et §5 (une
  sous-section par item K*).
- **Points en suspens pour Greg** (consignés dans `plan.md` §5) : Tier 3 de
  `sources.yaml` orienté IA ; frontière B/C au jugement du modèle ; plateau à
  85 des vidéos-listes ; égalités sans engagement ; `check-dates.py`
  incomplet ; tranche Essential vide sans YouTube ; dates sans année ;
  `Owner domains` sans propriétaire.

## Blocages

- Aucun côté chantier. Hors chantier, dépôt `~/mcp-server-code` : endpoint
  Cloud Run `/sse` public sans auth ; rotation de `YOUTUBE_API_KEY` (logs des
  révisions ≤ `00008`) à la main de Greg.

---

## Checkpoint précédent — 2026-10-11 09:31
Session : 728a4194-3ef1-4992-b8d4-be183eeec06e

## Tâches complétées

- **Rejeu final E1–E7 sur les fichiers finaux** (`tasks/tech-watch-2026-10/final-replay-2026-10-11/`,
  section « Rejeu final » dans `plan.md` §5) : sept sandboxes en parallèle,
  `run-eval.sh`, Opus, serveur `00009` (E3 en stdio local, `GITHUB_TOKEN=invalid` ;
  E5a/E5b/E7b sur le bouchon, `--max-turns 1` ; E7a en veille complète).
  **Six scénarios sur six réussis** : E1 (bloc « Primary sources » à 3 entrées,
  vidéo officielle n° 1 A Primary 94, 15 vidéos de 3:21 à 17:27), E2 (4/5
  arXiv strict), E3 (GitHub `degraded` 30/29/12 avec repli compté dans la
  ligne, YouTube `failed` 10/10/0, pied `GitHub · Web (Tier 2) · Owner
  domains`), E5 ×2, E6 (`0xDarkMatter` n° 9 côté serveur, écarté au test de
  sens), E7 ×2. Les deux échecs de la référence (E1, E3) et l'échec acté E6
  sont corrigés par règle. Coût 3,94 $.
- Observés au passage : titre K11 au sujet normalisé et ligne `Request` sur
  les quatre rapports ; comptes de repli K3 cohérents (`Pipeline` = somme des
  lignes) ; **E9 sur une source classée** (E3, rang 4, dev.to datant l'annonce
  au 3 octobre : gardée et étiquetée `⚠️ Contradicts …`), point en suspens
  couvert.
- **Critère de la phase 3 observé** : E1–E10 rejoués (E4, E8, E10 en K5, K6,
  K4), comparés à `baseline/`.
- **Décision Greg : agent sur Opus pour l'usage réel** (actée dans `plan.md` §5,
  K12 point 1) : tarif 2,5 fois moindre que Fable, règles validées sur Opus
  seulement. Aucun changement de fichier.
- Branche `feat/tech-watch-skill` : **50 commits d'avance sur `main`, non
  poussée**, arbre propre (`791e863` rejeu, `8da810d` décision Opus).

## En cours

- Rien. La phase 4 s'ouvre dans une session neuve.

## Prochaines étapes

1. **Phase 4** (`plan.md` §3) : retrait de l'ancien trio command + agent
   `tech-watch-scorer` + script (D2a : `claude/commands/tech-watch.md`,
   `claude/agents/scripts/`, lignes correspondantes d'`install.sh`) ; liens
   `install.sh` pour `claude/skills/tech-watch/` et `claude/agents/tech-watch.md` ;
   README des dotfiles ; `claude/evals/tech-watch/README.md` (montage fork,
   `run-eval.sh`, fixtures, `check-dates.py`, recette E5/E7 au bouchon) ;
   permission `Write(/home/martin/tech-watch/**)` ou `--add-dir` dans la
   configuration livrée (en session interactive, `Write` hors CWD demande une
   permission — observé en K11) ; `/code-review` sur la branche, triage, PR.
2. Points pour Greg issus du rejeu final (fiche `final-replay-2026-10-11/run.md`,
   « Observations ») : dates dev.to sans année lues comme 2026 et déclarées
   (statu quo ou `unverified` ; `check-dates.py` à élargir aux graphies
   `10/7/2026`, `Oct 06, 2026`, jour-mois seul, et au bloc « Primary
   sources ») ; égalités sans signal d'engagement départagées par un critère
   inventé (E1, E2 — règle K5) ; `Owner domains` à `not run (…)` sur un sujet
   sans propriétaire (E2 — à figer dans « Header rules » ou laisser).
3. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles). Écarts à la passation sur l'ensemble de
  la phase 3 : E10 sur 3 sujets, E8 simulé par retrait de `WebFetch`, E9
  d'abord opportuniste puis observé sur une source classée au rejeu final,
  Papers With Code remplacé par Hugging Face Papers, DEV.to/Hashnode retirés
  du Tier 3, E1 + E7a joués ensemble pour K11.

## Décisions prises

- Track léger, sans ADR — décisions Greg du 2026-10-11 :
  - **Agent `tech-watch` sur Opus pour l'usage réel** (`plan.md` §5, K12
    point 1) ; le pin `model: opus` suit l'alias.
  - Rejeu final lancé en parallèle (sept sandboxes), E7a en veille complète
    pour observer la ligne `Request`.
- Décisions de la phase 3 (K12 → K1, 2026-10-10) : `plan.md` §5, une
  sous-section par item.
- **Points en suspens pour Greg** (consignés dans `plan.md` §5) : Tier 3 de
  `sources.yaml` orienté IA, inutile sur un sujet data ; frontière B/C au
  jugement du modèle ; plateau à 85 des vidéos-listes et égalités sans signal
  d'engagement ; `check-dates.py` incomplet (graphies, bloc « Primary
  sources ») ; sans YouTube, la tranche Essential peut rester vide ; dates
  dev.to sans année ; `Owner domains` sans propriétaire.

## Blocages

- Aucun côté chantier. Hors chantier : endpoint Cloud Run `/sse` public sans
  auth ; rotation de `YOUTUBE_API_KEY` (logs des révisions ≤ `00008`) à la
  main de Greg — tous deux à traiter dans le dépôt `~/mcp-server-code`, hors
  de cette branche.

---

## Checkpoint précédent — 2026-10-10 16:14
Session : 74a6446f-bfe1-4ed1-9f87-7b70c2f7a0ba

## Tâches complétées

- **Phase 3 close : 11 items sur 11** (`plan.md` §5), chacun avec règle validée
  par Greg, rejeu d'eval contre le critère, fiche dans
  `tasks/tech-watch-2026-10/phase3/`. Lot « sortie » de cette session :
  - **K3** état par source : en-tête à lignes fixes dans `report-template.md`
    (tableau de 6 lignes, statuts fermés `ok` / `empty` / `degraded` / `failed`
    / `absent` / `not run`, lignes `Pipeline`, `Enrichment`, `Date test`,
    `Notes`), pied de page `Sources used` dérivé du tableau. E3 rejoué :
    GitHub `degraded`, YouTube `failed`, pied de page sans arXiv ni YouTube,
    syntaxe `env:` du `mcpServers` inline vérifiée. 0,83 $. Correctif après
    run, non rejoué : les résultats de repli comptent dans la ligne de l'outil
    remplacé.
  - **K11** sortie : slug = sujet normalisé (minuscules, ASCII, tirets), nom
    `tech-watch-{slug}-{date}.md` (`-{days}d` hors fenêtre 30), rapport en
    **anglais fixe**, dossier fixe `/home/martin/tech-watch/` créé si absent,
    première ligne de chat `Report: <chemin> — n ranked + m primary — normal |
    degraded: …`. E1 et E7a : même nom de fichier sur deux formulations,
    dossier créé par `Write`. 1,82 $. Correctif après run, non rejoué : titre
    du gabarit = sujet normalisé, demande tapée en métadonnée `Request`.
  - **K1** limitations réécrites d'après les fiches (3 lignes supprimées
    jamais reproduites, 2 réécrites, 5 nouvelles), traçabilité dans
    `phase3/K1-limitations-2026-10-10.md`. Sans run, 0 $.
- `run-eval.sh` réécrit le dossier de sortie fixe en `cwd/tech-watch/` du
  sandbox (sans le pré-créer) ; fixture E3 alignée sur l'agent.
- Coût cumulé de la phase 3 ≈ 13 $. Branche `feat/tech-watch-skill` :
  **47 commits d'avance sur `main`, non poussée**, arbre propre.

## En cours

- Rien. Phase 3 close ; le rejeu final et la phase 4 s'ouvrent dans une
  session neuve.

## Prochaines étapes

1. **Rejeu final E1 à E7** via `run-eval.sh`, comparaison à `baseline/` (≈ 4 $) :
   E1 et E7a servent aussi à observer la ligne `Request` du gabarit, non
   rejouée depuis le correctif de titre. État des autres scénarios, d'après
   les fiches : E4 joué en K5 (fenêtre 60 jours, réussi), E8 joué en K6 (E8a
   sans `WebFetch`, E8b normal, réussi), E10 joué en K4 (trois sujets, Tier 3
   déclenché sur « Apache Iceberg row lineage », réussi) ; E9 réussi de façon
   opportuniste sur E1 en K7, sur une source hors top 20, à rejouer quand un
   cas connu de contradiction existera.
2. **Phase 4** : retrait de l'ancien trio command + agent `tech-watch-scorer`
   + script (D2a, `claude/commands/tech-watch.md`, `claude/agents/scripts/`,
   lignes correspondantes d'`install.sh`), liens `install.sh` pour la skill et
   l'agent, README, `claude/evals/tech-watch/README.md`, règle de permission
   `Write(/home/martin/tech-watch/**)` ou `--add-dir` dans la configuration
   livrée, `/code-review` sur la branche, PR.
3. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- Aucun (pas de PRD, repo dotfiles). Écarts à la passation de la phase 3 :
  E10 sur 3 sujets, E8 simulé par retrait de `WebFetch`, E9 opportuniste,
  Papers With Code remplacé par Hugging Face Papers, DEV.to/Hashnode retirés
  du Tier 3 ; en fin de phase, E1 + E7a joués ensemble pour K11.

## Décisions prises

- Track léger, sans ADR — décisions Greg du 2026-10-10 (détail dans `plan.md`
  §5, phase 3) :
  - K3 : pied de page **dérivé** du tableau d'état plutôt que supprimé.
  - K11 : rapport en **anglais fixe** ; sortie dans un **dossier fixe**
    plutôt que `./tech-watch/` ou la racine du CWD.
  - K1 : texte des limitations validé tel quel.
  - Décisions des items K12, K8, K2/K9, K4, K6, K7, K5, K10 : checkpoint
    précédent et `plan.md` §5.
- Ajustements pris par Claude, signalés, non rejoués : comptes de repli dans la
  ligne de l'outil remplacé (K3) ; titre du gabarit au sujet normalisé (K11).
- **Points en suspens pour Greg** (consignés dans `plan.md` §5) : `model: opus`
  figé dans l'agent ; Tier 3 de `sources.yaml` orienté IA, inutile sur un sujet
  data ; frontière B/C au jugement du modèle ; plateau à 85 des vidéos-listes ;
  E9 à rejouer sur une source classée ; `check-dates.py` ne lit pas le bloc
  « Primary sources » ; sans YouTube, la tranche Essential peut rester vide
  (K5, observé au rejeu K3).

## Blocages

- Aucun côté chantier. Hors chantier, inchangés : endpoint Cloud Run `/sse`
  public sans auth ; rotation de `YOUTUBE_API_KEY` (logs des révisions
  ≤ `00008`) à la main de Greg.

---

## Checkpoint précédent — 2026-10-10 15:19
Session : c353e960-a614-4035-b178-7387d249e416

## Tâches complétées

- **Phase 3 — 8 items sur 11 clos**, chacun avec règle validée par Greg
  (un point par tour), rejeu d'eval contre le critère, fiche dans
  `tasks/tech-watch-2026-10/phase3/` et section dans `plan.md` §5 :
  - **K12** sonde du montage D3 (d) : le `mcpServers` inline d'un subagent est
    connecté quand une skill le fork ; serveur injoignable = outils absents
    sans erreur. `claude/agents/tech-watch.md` créé, `SKILL.md` en
    `context: fork` + `agent: tech-watch`. E1 rejoué sous le fork : 121 s, 0,50 $.
  - **K8** description enrichie (6 phrases-types FR/EN, cas négatifs remontés) ;
    E5 ×2, E7 ×2 identiques à la référence. Skill claude.ai **supprimée par
    Greg** (doublon synchronisé disparu, vérifié par sonde).
  - **K2/K9** une requête par outil, paramètres explicites, Tier 2/3 en
    `WebSearch` + `allowed_domains`, Papers With Code → Hugging Face ;
    E2 arXiv **5/5** strict (référence 3/5), Tier 2 9–10 liens par recherche.
  - **K4** filtre rapide on-topic / adjacent / off-topic, dédoublonnage avant
    comptage, Tier 3 si on-topic uniques < 12 ; E10 sur 3 sujets, déclenché
    sur « Apache Iceberg row lineage » (83 adjacents/off-topic n'ont pas
    dispensé du Tier 3).
  - **K6** enrichissement budgété (10 `WebFetch`, une par URL, Tier 1 jamais
    ouvert, `unverified` sinon) ; E8 sans `WebFetch` et run normal : aucune
    date inventée, budget tenu à l'unité. `check-dates.py` créé.
  - **K7** sources primaires d'abord (recherche sur les domaines du
    propriétaire, bloc « Primary sources » hors classement, règle de
    contradiction) ; E1 : billet, docs `en`, changelog ouverts en premier ;
    une contradiction réelle signalée (E9 opportuniste).
  - **K5** grille réécrite (autorité par nature A/B/C/D, fraîcheur relative
    à la fenêtre, dépôt sur sa date de création, seuil 60 strict) ; E1 :
    vidéo officielle n° 1 à 94, vidéos-listes de 97 à 85, 3 sources web
    classées ; E4 : sources de 31–60 j gardées.
  - **K10** tests d'homonymie (date, sens) et dédoublonnage élargi (plafond
    2 par auteur) ; correctif en cours de route (référence = plus ancienne
    date d'une source primaire, préversion comprise, sinon test sauté) ;
    E6 réussi, `0xDarkMatter/claude-mods` écarté par règle.
- Montage d'evals stabilisé : `run-eval.sh` sans `--strict-mcp-config` (bloque
  aussi les serveurs du frontmatter), `AGENT_MD` (E3 stdio, bouchon
  `fixtures/k8/agent-stub.md` pour E5/E7 avec `--max-turns 1`),
  `probe-k12.sh`, `check-dates.py`. Transcripts dans `claude/evals/results/`
  (gitignorés). Coût cumulé de la phase 3 ≈ 10 $ (≈ 20 runs).
- Branche `feat/tech-watch-skill` : **40 commits d'avance sur `main`, non
  poussée**, arbre propre.

## En cours

- Rien. Checkpoint pris à 35 % de contexte, par découpage : le lot « sortie »
  (K3, K11, K1) s'ouvre dans une session neuve sur les fichiers finaux.

## Prochaines étapes

1. **K3** — état par source : figer dans `report-template.md` un en-tête à
   format fixe (comptes, requêtes, tiers, enrichissement, couverture, date
   test — aujourd'hui 5 lignes spontanées, format différent à chaque run) et
   un pied de page généré d'après les sources réellement utilisées (figé
   « arXiv · GitHub · YouTube · Web search » depuis la référence). Rejeu E3 :
   `AGENT_MD=claude/evals/tech-watch/fixtures/e3/agent-stdio-invalid-token.md`
   (syntaxe `env:` du frontmatter à vérifier au passage), comparer à
   `baseline/E3-github-401-2026-10-10/`. Proposer le format avant d'écrire.
2. **K11** — slug, langue, emplacement (rapport en anglais ou français selon
   les runs, résumé en français ; slug observé `claude-code-mods` /
   `ai-agent-evaluation` ; emplacement = CWD).
3. **K1** — limitations réécrites d'après les comportements réels
   post-correction (S1 avertissement 401, serveur absent = outils absents,
   budget de pages, `unverified`).
4. Rejeu final E1–E7 via `run-eval.sh`, comparaison à `baseline/`, puis
   **phase 4** : retrait de l'ancien trio command + agent + script (D2a),
   `install.sh`, README, `claude/evals/tech-watch/README.md`, `/code-review`
   sur la branche, PR.
5. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles). Écarts à la passation : E10 a demandé
  3 sujets (les deux premiers trop couverts) ; E8 simulé par retrait de
  `WebFetch` ; E9 joué de façon opportuniste sur E1 ; Papers With Code
  remplacé (archivé) ; DEV.to/Hashnode retiré du Tier 3 (doublon Tier 2).

## Décisions prises

- Track léger, sans ADR — décisions Greg du 2026-10-10 (détail dans `plan.md`
  §5, phase 3) :
  - Skill claude.ai **supprimée** plutôt que renommée (le déclenchement se
    fait sur la description).
  - K2/K9 : catégories arXiv `cs.AI, cs.LG, cs.CL, cs.SE, cs.DB` ; YouTube
    `language=en` sauf demande FR ; Hugging Face Papers remplace Papers With Code.
  - K4 : coupe vidéo < 3 min binaire ; adjacents hors du compte des 12.
  - K6 : budget 10 pages échecs compris ; Tier 1 jamais ouvert ; E8 par
    retrait de `WebFetch`.
  - K7 : bloc « Primary sources » hors classement ; contradiction écartée si
    dans le titre, sinon signalée ; 3 pages réservées ; AWS et Azure ajoutés
    aux propriétaires connus.
  - K5 : autorité par nature A/B/C/D ; date `unverified` = 5, adjacents non
    classés ; seuil 60 strict avec note de couverture.
  - K10 : test de date adossé à la source primaire ; plafond 2 par auteur ;
    réécritures sans apport en D.
- Ajustements pris par Claude, signalés, non contestés : dédoublonnage avant
  comptage (K4) ; test de date sur la plus ancienne date primaire, sauté si
  préversion non datée (K10).
- **Points en suspens pour Greg** (consignés dans `plan.md` §5) : `model: opus`
  figé dans l'agent (choix pour l'usage réel avant la phase 4) ; Tier 3 de
  `sources.yaml` orienté IA, inutile sur un sujet data (compléter ou laisser
  le modèle proposer) ; frontière B/C au jugement du modèle ; plateau à 85
  des vidéos-listes (levier engagement ou seuil de tranche) ; E9 à rejouer
  sur une source classée ; `check-dates.py` ne lit pas le bloc « Primary sources ».

## Blocages

- Aucun côté chantier. Hors chantier, inchangés : endpoint Cloud Run `/sse`
  public sans auth ; rotation de `YOUTUBE_API_KEY` (logs des révisions
  ≤ `00008`) à la main de Greg.

---

## Checkpoint précédent — 2026-10-10 11:56
Session : 08467072-cb71-4adb-bde3-d8c9315a577a

## Tâches complétées

- **Phase 0 close** (`plan.md` §5, commit `cbef0a2`) :
  - Import verbatim de l'export claude.ai (`tech-watch-skill.zip`, 4 fichiers)
    dans `claude/skills/tech-watch/`, **sans symlink** (D2a) — `e9609c3`.
  - **D3 révisé en (d)** : scope user essayé puis retiré le jour même sur
    objection de Greg (context-engineering) ; cible = subagent `tech-watch` à
    `mcpServers` inline + skill en `context: fork`, à construire en phase 3.
    Noms vérifiés par sonde : `mcp__tech-watch__search_*`, `WebSearch` — `cef27c1`.
  - **Référence E1–E7** dans `tasks/tech-watch-2026-10/baseline/<E>-<slug>-<date>/`
    (rapport tel quel + `run.md`). Verdicts : E1 échec/réussi (K5 reproduit,
    aucun Short) · E2 réussi (lecture phases 1–2) · E3 réussi/échec (en-tête
    par source OK, pied de page figé) · E5 réussi ×2 · E6 échec (K10, acté sur
    E1) · E7 réussi ×2. Coût ≈ 3,9 $.
  - Outillage réutilisable : `claude/evals/tech-watch/run-eval.sh` (sandbox
    isolé patron batch A, `--mcp-config` session, Opus pinné, `EXTRA_ARGS`,
    `FIXTURE_DIR`, `MCP_JSON`), `extract-run.sh`, fixtures `e3/` (stdio, token
    bidon) et `e5/notes.md`. Transcripts dans `claude/evals/results/`
    (gitignorés).
- Branche `feat/tech-watch-skill` : 19 commits, **non poussée**.

## En cours

- Rien. La phase 3 s'ouvre dans une session neuve.

## Prochaines étapes

1. **Phase 3 — skill**, ordre du plan §3 : K12 d'abord (sonde du point non
   documenté : le `mcpServers` inline d'un subagent est-il connecté quand une
   skill le fork ; agent `tech-watch` sur le patron `agents/dbt.md` ; skill en
   `context: fork` ; `web_search` → `WebSearch` ; retirer ou renommer la skill
   côté claude.ai dès que la version fichier diverge, car Claude Code la
   synchronise sous `anthropic-skills:tech-watch`), puis K8 → K2/K9 → K4 → K6
   → K7 → **K5 en tour dédié** → K10 → K3 → K11 → K1. Observations transverses
   à relire avant : `plan.md` §5 « Phase 0 ».
2. Rejeu E1–E7 après chaque lot via `run-eval.sh`, comparaison à `baseline/`.
   E4, E8, E9, E10 : non joués, une veille complète chacun, selon budget.
3. **Phase 4** : retrait de l'ancien trio command + agent + script (D2a),
   `install.sh`, README, `claude/evals/tech-watch/README.md`, `/code-review`
   sur la branche, PR.
4. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles). Écarts à la passation : E3 joué avec
  YouTube également en panne (pas de clé en local) ; E6 acté sur E1 ; série
  sur Opus 5.5 et non Fable.

## Décisions prises

- Track léger, sans ADR — décisions Greg (2026-10-09 → 10) :
  - **D3 (d)** subagent inline plutôt que scope user (`plan.md` §1).
  - **Opus 5.5 pour toute la série E1–E10** ; ne rouvrir qu'en cas de fort
    désaccord.
  - E6 acté sur le run E1, sans rejeu ; fixture E5 à sujet « proche d'une
    veille » validée après explication.
  - Transcripts non committés (précédent batch A, `claude/evals/results/`
    gitignoré).

## Blocages

- Aucun côté chantier. Hors chantier, inchangés : endpoint Cloud Run `/sse`
  public sans auth ; rotation de `YOUTUBE_API_KEY` (logs des révisions
  ≤ `00008`) à la main de Greg.

---

## Checkpoint précédent — 2026-10-09 16:21
Session : 71570f5a-6005-4fcb-a082-dd041048698a

## Tâches complétées

- **Phase 1 bis (revue) close** — menée en session dédiée sur `~/mcp-server-code` :
  `/code-review high` sur `main..fix/search-quality`, 10 findings triagés,
  6 commits de correctifs test-first (clé YouTube hors des messages d'erreur,
  sonde du token une fois par processus, `_fetch_details` best-effort sur toute
  erreur, `Field`/`Literal` dans les schémas + refus de `query=""`, phrase
  entre guillemets dans une requête arXiv, `channelTitle` décodé). PR #1 mergée
  (`574d580`), 79 → 97 tests. Détail commit par commit : `plan.md` §5.
- **Phase 2 (déploiement) close** — go Greg, D6 : `gcloud run deploy --source .`
  depuis `main` → révision `tech-watch-mcp-00008-mp2`, puis `00009-qgq`
  (voir ci-dessous), 100 % du trafic, variables d'env intactes (noms
  vérifiés). **Vérifications live [Observé]** contre l'endpoint SSE via le
  client du SDK `mcp` : 3 outils avec descriptions, enums et `minLength` ;
  `dbt` → `dbt-labs/dbt` n° 1 sans avertissement 401 ; arXiv 4/5 pertinents ;
  **critère S4 live rempli** (« Mods in Claude Code », chaîne Claude, n° 2/10,
  341 916 vues, 3:21) ; `sort='popular'` et `query=''` → `isError` sans appel
  amont ; logs de révision `🦑 GitHub token: ✅ valid`. Repli documenté dans
  `plan.md` §5 (`update-traffic --to-revisions …00007-5kt=100`).
- **Fuite de la clé YouTube dans les logs Cloud Run trouvée et corrigée** :
  httpx journalisait chaque requête au niveau INFO avec l'URL complète
  (`…&key=<YOUTUBE_API_KEY>`), antérieur au chantier (déjà sur `00007`).
  Branche `fix/httpx-request-logging` menée **depuis cette session dotfiles**
  (chemins absolus) : test rouge (session MCP en mémoire + `MockTransport`,
  la ligne `HTTP Request … key=AIzaSECRET` capturée) → logger `httpx` au
  niveau `WARNING` dans `setup_logger` → 98 tests verts. PR #2 mergée
  (`9fccf2b`), révision **`00009-qgq`** déployée ; logs vérifiés : recherche
  YouTube sans ligne `HTTP Request`, 0 entrée `key=`.
- Plan tenu à jour : `plan.md` §5 (phase 1 bis, phase 2, fix httpx), commits
  `f8d0411` et `8aa493c` sur `feat/tech-watch-skill` (8 commits docs,
  **non poussée**).

## En cours

- Rien côté serveur : `main` = `origin/main` (`9fccf2b`), suite verte, prod
  sur `00009`. Le chantier bascule sur la skill (phase 0), qui attend l'export.

## Prochaines étapes

1. **Phase 0 — bloquée par Greg** : export de la skill depuis Claude.ai
   (`.skill` ou les 4 fichiers `SKILL.md` + `references/`) → import verbatim
   dans `claude/skills/tech-watch/`, déclaration MCP (D3a : `claude mcp add
   --transport sse tech-watch https://tech-watch-mcp-ocbwcs6sjq-ew.a.run.app/sse`),
   référence E1–E10 dans `baseline/`. **Session neuve** (`/clear` + `/catchup`)
   une fois l'export disponible : `plan.md` §3 phase 0.
2. Phases 3–4 (skill K1–K12 dans l'ordre du plan, K5 en tour dédié ; evals ;
   retrait de l'ancien trio `/tech-watch` command + agent + script — D2a ;
   seconde `/code-review` sur `feat/tech-watch-skill`, PR) : `plan.md` §3.
3. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles). Écarts à la passation : S6 étendu à la
  fusion des deux entrées serveur ; ordre S6 avant S1 ; revue insérée avant
  le déploiement ; correctif httpx (hors passation) livré en révision `00009`.

## Décisions prises

- Track léger, sans ADR — décisions Greg :
  - **Phase 2 (D6)** : go donné le 2026-10-09 ; déploiements `00008` puis
    `00009` lancés par Claude, variables d'env non touchées.
  - **Fix httpx traité depuis la session dotfiles**, branche de fix + PR #2
    sans `/code-review` (1 ligne de code + 1 test) — exception ponctuelle à
    « une session par dépôt », motivée par la taille.
  - Les logs des révisions ≤ `00008` contiennent la clé : **rotation de
    `YOUTUBE_API_KEY` laissée à la main de Greg** (console Google puis
    `gcloud run services update --update-env-vars`).
  - Reprise de la skill dans un **contexte frais** après ce checkpoint.
- Rappel des décisions de la phase 1 (D1 remote privé, S6 (a) module unique,
  choix S2/S3/S4, S6 avant S1) : `plan.md` §1 et §5.

## Blocages

- **Export de la skill** depuis Claude.ai (à la main de Greg) — bloque les
  phases 0, 3, 4.
- Risque hors chantier maintenu : endpoint Cloud Run `/sse` **public sans
  auth** (quota YouTube exposé) — à traiter séparément (IAM ou clé en header).
  S'y ajoute la rotation de la clé YouTube (logs historiques), optionnelle.

---

## Checkpoint précédent — 2026-10-09 13:51
Session : 847b86f0-f265-4644-aa61-225cbecc5943

## Tâches complétées

- **Chantier `tech-watch` ouvert** (transfert de la skill Claude.ai + correctifs
  du serveur MCP) : passation reçue et figée dans
  `tasks/tech-watch-2026-10/handover.md` ; plan dans `plan.md` du même dossier
  (vérification du code §0, décisions §1, arborescence §2, phases §3, risques
  §4, résultats §5). Branche `feat/tech-watch-skill` (dotfiles, 6 commits docs,
  **non poussée**).
- **Phase 1 (serveur) close** sur `~/mcp-server-code`, branche
  `fix/search-quality`, 9 commits test-first, **43 → 79 tests verts** :
  S3 arXiv (termes `AND`, `submittedDate` côté API, `relevance`, `categories`,
  `https`) · S2 GitHub (meilleure correspondance, `days_back` → `pushed:>`,
  dates émises, `n/a`) · S4 YouTube (`relevance`, `videos.list` → vues/durée,
  entités HTML, `…` seulement si tronqué) · S5 (`ToolError` → `isError=True`) ·
  S6 (`server_http.py` → `server.py` unique FastMCP, SSE + stdio ; ancien stdio
  bas niveau supprimé ; 12 tests d'intégration via le client MCP en mémoire ;
  Dockerfile, README réécrits) · S1 (sonde `/rate_limit` au démarrage de
  session, retry unique sans header sur 401, avertissement en tête de sortie,
  token rejeté mémorisé). Chores : `.gitignore`, `.gcloudignore`, config isort
  ruff. Toutes les `HYPOTHÈSE` serveur de la passation levées (plan §0).
- **Vérifications live [Observé]** : arXiv `AI agent evaluation` 4/5
  pertinents, requête experte 200 (était 400) ; GitHub `dbt` → `dbt-labs/dbt`
  n° 1 (`dbt-core` redirigé 301), `claude mods` 10/10 sur le sujet ; transport
  stdio réel (serveur lancé par un client MCP) ; log de session
  `🦑 GitHub token: ⚠️ absent`.
- **D1 tranché** : dépôt privé `git@github.com:GMartin-Data/tech-watch-mcp.git`
  créé, `main` et `fix/search-quality` poussées, branche par défaut `main` ;
  scan de l'historique propre (`.env` jamais suivi, 6 motifs = placeholders de
  tests). Motif : la source avait déjà été perdue une fois.

## En cours

- **Phase 1 bis — revue avant production**, à lancer dans une **session neuve,
  CWD `~/mcp-server-code`** : `/code-review high` sur `main..fix/search-quality`,
  triage un finding par tour, test-first, un commit par finding, push. Prompt
  d'ouverture donné en séance (lire `plan.md` §0/§3/§5 + `handover.md` §6 par
  chemin absolu ; ne pas toucher au plan ni à `progress.md`). Dette connue à
  ne pas redécouvrir : ruff hérité dans `tests/` (W293, SIM117).

## Prochaines étapes

1. Au retour de la revue (ici, `/clear` + `/catchup`) : relire
   `git -C ~/mcp-server-code log` et consigner la revue dans `plan.md` §5.
2. **Phase 2 — déploiement** (go explicite D6) : `gcloud run deploy
   tech-watch-mcp --source . --region europe-west1 --project mcp-servers-prod`
   (révision `00007-5kt` → `00008`, variables conservées) ; vérifs contre
   l'endpoint déployé : 3 outils + nouveaux params, `dbt`, arXiv, **critère S4
   live** (vidéo officielle « Claude Code mods », vues/durée), log
   `✅ valid` pour le vrai token. Repli : `update-traffic --to-revisions
   tech-watch-mcp-00007-5kt=100`.
3. **Phase 0 — bloquée par Greg** : export de la skill depuis Claude.ai
   (`.skill` ou les 4 fichiers `SKILL.md` + `references/`) → import verbatim
   dans `claude/skills/tech-watch/`, déclaration MCP (D3a : `claude mcp add
   --transport sse`), référence E1–E10 dans `baseline/`.
4. Phases 3–4 (skill K1–K12, evals, retrait de l'ancien trio `/tech-watch`
   command + agent + script — D2a, seconde `/code-review` sur
   `feat/tech-watch-skill`, PR) : `plan.md` §3.
5. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles). Écarts à la passation : S6 étendu à la
  fusion des deux entrées serveur (plan §5) ; ordre S6 avant S1 ; revue
  insérée avant le déploiement (phase 1 bis).

## Décisions prises

- Track léger, sans ADR — décisions Greg :
  - **Feature branches** dans les deux dépôts (D4) ; **passation dans
    `tasks/`** plutôt que `docs/handoff/` (D5).
  - **D1 (a)** : serveur dans son propre dépôt, remote privé (pas d'absorption
    dans `claude/mcp/`).
  - **S6 (a)** : un seul module `server.py` FastMCP pour SSE et stdio ;
    **S6 avant S1**.
  - S3 : multi-mots = `AND`, `categories` optionnel, filtre client supprimé ·
    S2 : `days_back` défaut `None`, `pushed:>` · S4 : pas de filtre Shorts côté
    API (la skill filtrera sur `duration_seconds`), critère live reporté à la
    phase 2 · S5 : mécanisme seul · S1 : sentinelle d'avertissement, sonde via
    `lifespan` (par connexion en SSE).
  - **`.gitignore` serveur** ajouté (cache dé-versionné).
  - **Revue avant déploiement**, en session dédiée ; cette session reste seule
    à écrire `progress.md` et le plan.

## Blocages

- **Export de la skill** depuis Claude.ai (à la main de Greg) — bloque les
  phases 0, 3, 4 ; pas la revue ni le déploiement.
- Risque hors chantier noté : endpoint Cloud Run `/sse` **public sans auth**
  (quota YouTube exposé) — à traiter séparément (IAM ou clé en header).

---

## Checkpoint précédent — 2026-10-08 14:10
Session : 445c822b-515b-4ca5-960f-37f1e011301f

## Tâches complétées

- **Précondition « `./install.sh` post-merge » vérifiée, non rejouée** : symlinks
  `agents/dbt.md`, `hooks/block-dbt.sh`, `mcp/dbt-enveloppe` en place depuis le
  2026-10-04 10:06 (posés sur la branche, pointent dans le working tree donc sur
  `main` fusionné) ; `.venv` présent, installation **editable** (`uv pip show`),
  donc les correctifs de la revue sont vivants ; lockfile inchangé depuis le
  2026-10-03 ; `uv sync --frozen --dry-run` ne ferait que ré-enregistrer le
  paquet local. `settings.json` : hook `block-dbt.sh` et `Bash(dbt *)` en deny
  actifs. La dernière case du test plan de la PR #5 est donc remplie pour sa
  moitié « installation » ; sa moitié « tâche réelle » est reportée (voir
  Décisions).
- Checkpoint du 2026-10-04 18:37 commité (`874190f`), `git lg` ajouté (`8289fba`).
- **Deuxième rotation de la fenêtre** : checkpoint du 2026-10-04 15:34 déplacé
  tel quel en tête de `tasks/progress-archive.md` (20 → 21 checkpoints archivés).
- **`/model` et `/effort` persistent dans le repo** : une bascule ponctuelle vers
  Opus 5.5 / high a réécrit `claude/settings.json` (symlink global : `"model"`,
  bloc `modelSettings`) ; restauré par `git restore`, défaut resté sur Fable.

## En cours

- Rien. La tâche de fix annoncée en séance se traite sur claude.ai, hors de ce
  repo — rien à reprendre ici.

## Prochaines étapes

1. **Premier vrai test du subagent `dbt`** : event-driven, dans
   `tasks/insights-actions.md` « Ordre du jour reconduit » item 5 (déclencheur :
   un projet dbt tangible ; la révision de l'effort `high` y est rattachée).
2. Items dormants et cycle `/insights` 2026-10-26 : `tasks/insights-actions.md`.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décision Greg :
  - **Test réel du subagent `dbt` reporté sine die** : aucun projet dbt tangible
    disponible ; l'item devient event-driven dans `insights-actions.md` plutôt
    qu'une « prochaine étape » reconduite sans déclencheur. `./install.sh` n'est
    pas rejoué (no-op idempotent, précondition déjà acquise).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-04 18:37
Session : 86755d4a-fc5f-4c9d-a934-6c8a09e318d9

## Tâches complétées

- **`progress.md` mis sous fenêtre glissante** (`df497e4`, poussé) : mesuré 4 361 lignes pour 22 checkpoints **tous depuis le 2026-09-02** (~200 lignes chacun — il n'y avait rien d'« antérieur à septembre » à archiver), tronqué au `/catchup` par le plafond de 25k tokens du Read, en plein milieu d'un checkpoint. Coupe : `progress.md` → 132 lignes (3 checkpoints), 19 checkpoints déplacés tels quels dans `tasks/progress-archive.md` (en-tête : jamais lu au `/catchup`). Règle ajoutée à `claude/commands/progress.md` (symlinké, actif) : après écriture, déplacer le surplus en tête de l'archive, sans condenser ; README mis à jour.
- Checkpoint précédent (17:02) commité et poussé (`327f1ef`).
- **Perte de disponibilité révélée par la fenêtre, corrigée** (`aa3dc22`) : les items reconduits « inchangés » pointaient vers un checkpoint sorti de la fenêtre. Relogés dans `tasks/insights-actions.md` « Ordre du jour reconduit » (cellule de la matrice alignée) ; règle dans `/progress` : checkpoint de tête auto-suffisant, jamais de report par référence. Fenêtre maintenue à 3 (plafond utile = 5, le Read tronque à 25k tokens ; 3 ≈ 15k par reprise).

## En cours

- Rien — ce checkpoint à committer sur `main` puis pousser ; première rotation de la fenêtre par la règle (le checkpoint du 10:30 part à l'archive).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis `git push origin main`.
2. **À la main de Greg** : `./install.sh` post-merge, puis première tâche déléguée au subagent `dbt` sur un vrai projet (révision de l'effort à ce moment-là).
3. **Items dormants, event-driven et cycle `/insights` 2026-10-26** : tous dans `tasks/insights-actions.md`, section « Ordre du jour reconduit » (relogés le 2026-10-04 depuis les checkpoints — plus de report par référence ici).

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg :
  - **Fenêtre glissante de 3 checkpoints + archive** plutôt que « supprimer, git garde tout » (grep facile conservé) ; verbosité des checkpoints (~200 lignes) **non touchée**, le format fait son travail de reprise.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-04 17:02
Session : 86755d4a-fc5f-4c9d-a934-6c8a09e318d9

## Tâches complétées

- **Chantier dbt agent clos — revue de code, triage, PR #5 mergée sur `main`** (`924e4fd`, merge commit, parents `2c3f55a` ← main et `1865d9d` ← branche ; `feat/dbt-agent` conservée sur `origin` pour l'historique) :
  1. **`/code-review high` en session dédiée** (décision Greg) : 10 findings. Chaque finding vérifié avant soumission (reproduction sur le hook ou l'enveloppe, sinon lecture), **triage un par tour**, correctifs **test-first** (rouge constaté → go → vert), **un commit par finding** : hook — mots-clés `if`/`do`/`!` et redirections (`fcafccd`), programmes inertes `pytest`/`ruff`/`mypy`/`pyright`/`pre-commit` derrière un lanceur (`fe5bca6`) ; enveloppe — kill du groupe de processus au timeout (`3f2c801`), chemins de sortie dbt résolus comme dbt (`DBT_ENGINE_*` > `dbt_project.yml` > défauts, `a8d196d`), stdout conservé sur `run_results` périmé (`2c37092`), `RefusalError` si le lanceur ne démarre pas (`ce0b637`), sélection normalisée entre `ls` et `build` (`37c8282`), rollback des répertoires de `codegen` (`31e0b15`), refactor `_status()` (`58692ba`) ; `install.sh` en français — exemption déclarée dans `CLAUDE.md` projet (`b4fea5d`). Suite : 205 → **233 tests verts**, shellcheck propre.
  2. **Deux claims de la revue invalidés par reproduction** : le blocage de l'enveloppe au timeout (faux sur POSIX, `wait()` après `kill`) ; la « traceback brute » sur `uv` absent (le SDK MCP la masque en `Error executing tool`, serveur vivant). Corrigés quand même, à moindre portée.
  3. **Livrable §7 écrit** (table des 10 findings : vérification, sort, commit), compteurs du §1/§2 mis à jour, statut du plan à jour ; README : hook et empreinte réécrits pour les findings 1, 3, 5.
  4. **PR #5 ouverte puis mergée** (`gh pr merge --merge`, décision Greg en séance) ; `main` local ramené à `924e4fd`.

## En cours

- Rien — ce checkpoint à committer sur `main` puis pousser.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `main`, puis `git push origin main`.
2. **À la main de Greg** : `./install.sh` (post-merge, test plan de la PR), puis première tâche déléguée au subagent `dbt` sur un vrai projet — critère de révision de l'effort (`high` → `medium`/`xhigh`) à ce moment-là.
3. **Hors chantier, hérité** : archiver les checkpoints antérieurs à septembre de `progress.md` (4 300+ lignes, tronqué au `/catchup`) ; faiblesses de `block-force-push.sh` (mot « force » non ancré) et `block-rm-rf.sh` (bloque `rm -f` sur un fichier unique, subi en séance) — signalées, non corrigées.
4. **Event-driven, non planifié** : 9ᵉ outil `dbt_docs_generate` ; exposer « modèle construit ou non » ; T20 à la première exécution concurrente ; le hook bloque `python - <<EOF … import dbt` (voulu, noté au livrable §7).
5. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés ; **à prendre en compte à la mesure du ratio méta/produit** : le chantier d'outillage dbt est désormais fermé.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles). Écarts avec la spec dbt : livrable §3, inchangés par la revue.

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **10 findings sur 10 traités** (8 fix, 1 refactor, 1 exemption documentaire), y compris les deux requalifiés mineurs après reproduction (findings 6 et 8).
  - **Finding 5** : option (b) liste de programmes inertes plutôt qu'acter le fail-closed ; `python`/`sh` restent inspectés.
  - **Finding 10** : exemption `install.sh` en français déclarée dans `CLAUDE.md` projet plutôt que traduire (bloc neuf ou fichier entier).
  - **Merge par Claude** (revirement en séance : « j'aimerais en fait que tu merges »), merge commit, **branche distante conservée**.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-04 15:34
Session : a9402681-d49d-4e6e-bbaf-04b0771d3cfc

## Tâches complétées

- **Étape 6 du plan dbt agent close — rejeu T0–T21 par le subagent réel, livrable écrit, branche poussée** (`feat/dbt-agent`, 14 commits poussés `d3aaf94..62ee6f1`, 0 d'avance) :
  1. **8 runs du subagent réel** (`claude -p` stream-json, Haiku en session principale, subagent `claude-opus-5-5`, 1,36 $) depuis le testbed ; lecture des événements `parent_tool_use_id` + `task_notification`. Boucle complète écrire → `parse` → `ls` → `build` → `show` → `codegen` sans refus non voulu ; refus de l'enveloppe (G4, G5, P1, H7) lus et respectés ; deux règles anticipées par l'agent (H3, H5). Lanceur et transcripts : `~/dbt-agent-testbed-results/step6/` (hors du projet dbt).
  2. **Trois décisions Greg, une par tour, toutes exécutées** : (a) subagents `dbt` concurrents interdits par la `description` — Claude Code tue le serveur inline partagé par nom quand l'un finit (`c7d8adb`) ; (b) empreinte de fichiers large conservée, contrat écrit au README ; (c) **`compile`/`show`/`codegen` passés sous la cible `ro`** (`98b483a`, test-first 3 rouges → 205 verts) parce que `--no-introspect` n'empêche pas `run_query` sur dbt-snowflake — garde K3 devenue structurelle, prouvée (`Insufficient privileges`, 0 table créée).
  3. **Point 9 du §6 [Observé]** : `! uv run … dbt --version` passe, la même commande par mon Bash est `BLOCKED`.
  4. **Tests bruts T1, T2, T10, T14, T17, T18 lancés par Greg** (`t_series.sh`), lus et étiquetés ; T21 [Observé] sur `dev` (Snowsight, 15 requêtes `dbt-agent`) et `ro` (44 `dbt-agent-ro`). T11/T12 actés hors périmètre ; T20 non implémenté, noté.
  5. **`effort: high` conservé** (décision Greg) malgré 0 « cale » sur 8 runs : banc trivial, révision au premier vrai projet.
  6. **Livrable de fin écrit** (`tasks/dbt-agent-2026-10/livrable.md`, brief §6) : fonctionne / écarté / 9 écarts à reporter dans la spec / table T0–T21 / usage / suites. Plan §16 complet, statut en tête à jour. README : paragraphe « Désinstaller l'agent dbt » (`62ee6f1`).
  7. **Testbed** : 5 modèles écrits par le subagent commités (`0434792`, dépôt local sans remote).

## En cours

- Rien — ce checkpoint à committer puis pousser (1 commit).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis `git push origin feat/dbt-agent`.
2. **`/clear` → `/catchup` → `/code-review` sur le diff `feat/dbt-agent` → `main`, session dédiée** (décision Greg : la revue a sa propre session). Effort `high` au moins ; zones sensibles : `block-dbt.sh` (découpeur awk), `session.py`, `conditions.py`. Triage des findings un par tour, puis **PR** — merge commit (pas squash, pas rebase) pour que le rollback tienne en un `git revert -m 1`.
3. **Après merge, hors chantier** : archiver les checkpoints antérieurs à septembre de `progress.md` (4 275 lignes, ~108k tokens, tronqué au `/catchup`) ; signaler sans corriger : faiblesses de `block-force-push.sh` et `block-rm-rf.sh` (plan §15).
4. **Event-driven, non planifié** : 9ᵉ outil `dbt_docs_generate` ; exposer « modèle construit ou non » (constat 8) ; T20 à la première exécution concurrente ; révision de l'effort au premier vrai projet.
5. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles). Écarts avec la spec dbt : listés au livrable §3, à reporter dans `spec.md` au besoin.

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **Un seul subagent `dbt` à la fois** (phrase dans la `description`).
  - **Empreinte large conservée** plutôt que restreinte aux chemins dbt.
  - **Lecture sous `ro`, écriture sous `dev`** : `compile`, `show`, `codegen` rejoignent `show_inline` ; seul `build` reste sur `dev`.
  - **`effort: high` conservé**, révision reportée au premier vrai projet.
  - **T11/T12 actés hors périmètre** ; fichiers du subagent **commités dans le testbed**.
  - **Session dédiée au `/code-review`**, après push et checkpoint ; paragraphe de désinstallation écrit avant la revue (insensible à ses findings, et revu avec le reste).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-04 10:30
Session : 457625a3-c2c2-47f5-a0af-bf3ed90e991c

## Tâches complétées

- **Étape 5 du plan dbt agent exécutée — hook `block-dbt.sh`, 205 tests verts** (`feat/dbt-agent`, 2 commits non poussés) :
  1. **Clarification préalable actée** (décision Greg) : bloquer dbt au niveau Bash ne touche que l'outil Bash de Claude Code — ni le terminal de Greg, ni le serveur MCP (sous-processus Python, pas l'outil Bash), ni les commandes préfixées `!` (**[Inféré]**, non observé en session non interactive). `dbt docs generate` (absent des 8 outils du serveur, **[Observé]** par lecture de `server.py`) reste manuel, comme `deps`, `seed`, `snapshot`, `source freshness`, `test` seul, `clean` — un 9ᵉ outil `dbt_docs_generate` est noté candidat event-driven, pas construit.
  2. **Table de tests écrite avant le hook** (`test_block_dbt_hook.py`, test-first) : rouge à 49 cas (hook absent) ; choix de conception validés par Greg avant écriture (position de commande, tous les jetons derrière un lanceur fail-closed, option B pour les heredocs avec 3 cas dédiés demandés par Greg).
  3. **`claude/hooks/block-dbt.sh` livré** : hook `PreToolUse` sur tout Bash, **sans champ `if`** (couvre `uv run dbt`, `python -m dbt`, `sh -c`, chemins absolus) ; `"Bash(dbt *)"` ajouté à `permissions.deny` en doublon ; lien dans `install.sh` ; entrée dans `claude/README.md`.
  4. **Faux positif réel rencontré et corrigé en cours de route** : un `grep "block-rm-rf\|hooks/\|dbt"` lancé par Claude a été bloqué (l'alternative `\|dbt` du motif lue comme un segment commençant par `dbt`). Découpage réécrit pour être conscient des guillemets (`$(` et `` ` `` restent des ouvreurs de segment même entre guillemets doubles, pour ne pas laisser passer `echo "$(dbt ls)"`) ; 6 cas ajoutés à la table ; 48 → 58 tests verts.
  5. **Points du §6 du plan observés** : règle `deny` appliquée dans un subagent disposant de Bash **et prioritaire sur un `allow` passé en CLI** (agent d'essai `bash-probe`, créé hors dotfiles, lu puis supprimé) ; hook actif **sans redémarrage de session**, contrairement à ce que dit la doc (« snapshot au démarrage ») — fichier lié par symlink depuis les dotfiles, modification prise en compte à chaud dans la session même qui l'a faite.
  6. **`shellcheck` installé** (`uv tool install shellcheck-py`, 0.11.0.1 — choix argumenté : version amont, sans sudo, même paquet que le hook pre-commit, contre apt 0.8.0 figé par Ubuntu 22.04) : les 5 scripts bash du repo sortent propres, aucun triage nécessaire.
  7. **Constat adjacent signalé, non corrigé** : `block-force-push.sh` bloque toute commande contenant le mot « force » sans ancrer sur `git push` (a bloqué un appel `shellcheck` sur son propre nom de fichier) ; `block-rm-rf.sh` garde la même faiblesse de guillemets que celle corrigée ici.
  8. **Résultats consignés au plan §15** (critère, points du §6, choix de conception, constats, suite pour l'étape 6), commits `6199e6a` puis `1d0b79e`.

## En cours

- Rien — ce checkpoint à committer sur `feat/dbt-agent`.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `feat/dbt-agent`, puis push (3 commits d'avance sur `origin` après ce commit — `6199e6a`, `1d0b79e`, checkpoint — à pousser à la main de Greg).
2. **Reprise en contexte frais** : `/clear` puis `/catchup` ; lire `tasks/dbt-agent-2026-10/plan.md` (statut en tête, §15) avant toute action.
3. **À la main de Greg, avant l'étape 6** : observer le point 9 du §6 en session interactive — `! uv run dbt --version` doit s'exécuter ; demander ensuite à Claude de lancer la même commande doit produire le `BLOCKED`.
4. **Étape 6 du plan** (plan §8) : rejeu T0, T3, T7, T13, T19 puis le reste de T1–T21 par le subagent réel ; lire les événements `parent_tool_use_id` du flux `stream-json`, pas le résumé (constat étape 4) ; critère de révision de l'effort posé à l'étape 4 (`xhigh` si l'agent cale, `medium` s'il ne cale jamais) ; `/code-review` avant la PR.
5. **Tests T restants** (hors périmètre minimal) : T1, T2, T4 à T6, T8 à T10, T14 à T18 — à relancer par Greg au fil des besoins.
6. **Candidat event-driven noté à l'étape 5** : 9ᵉ outil `dbt_docs_generate` — à ouvrir à la première fois où Greg se surprend à lancer `docs generate` à la main après une session de l'agent.
7. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **Portée du blocage clarifiée avant exécution** : Bash de Claude Code uniquement ; terminal de Greg, serveur MCP et commandes `!` hors scope (ce dernier point **[Inféré]**, à observer §6 point 9).
  - **`dbt docs generate` reste manuel**, pas de 9ᵉ outil construit maintenant — candidat event-driven écrit plutôt qu'implémenté par anticipation.
  - **Option B retenue pour les heredocs** (hook conscient des délimiteurs plutôt que tolérance simple) + 3 cas de test demandés explicitement.
  - **`shellcheck` installé via `uv tool install`** plutôt qu'`apt`, après avis argumenté demandé par Greg.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-04 09:15
Session : 32880c42-60d4-4ce8-8295-bae07eb68376

## Tâches complétées

- **Étape 4 du plan dbt agent exécutée — subagent `dbt` livré, 147 tests verts** (`feat/dbt-agent`, 6 commits non poussés) :
  1. **`claude/agents/dbt.md` livré** (`2e7aba7`) : frontmatter du §1.4 (`mcpServers` inline via `sh -c`), `tools: Read, Grep, Glob, Edit, Write, mcp__dbt-enveloppe__*` (pas de Bash), corps = socle + 7 sections + schéma IV §1 + liste IV §4 copiés tels quels depuis la spec, table « règle → outil MCP ». Test-first : `tests/test_agent_sync.py` (11 tests de non-dérive spec → agent) écrit et rouge (fichier absent) avant l'agent, vert après.
  2. **`install.sh` étendu** (`36ba9e3`) : liens `agents/dbt.md` et `mcp/dbt-enveloppe`, contrôle `uv`, `uv sync --frozen` du serveur (sans lequel `--no-sync` au démarrage de l'agent échouerait silencieusement).
  3. **`claude/settings.json`** (`0c619ed`) : `permissions.allow` sur `mcp__dbt-enveloppe__dbt_parse` et `dbt_ls` (point D du plan, palier A hors ligne) ; les autres outils gardent le prompt.
  4. **`claude/README.md`** (`4158276`) : agent et serveur MCP documentés (tableau des composants, inventaire, convention de symlink).
  5. **Plan §14 consigné** (`6635b39`), puis **`model: opus` et `effort: high` fixés** (`ca883a7`, décision Greg du jour, doc `model-config` relue) : l'alias `opus` suit la dernière Opus (5.5 à ce jour) — le garde-fou est structurel (enveloppe), pas dans le modèle ; `effort` explicite parce que le défaut d'Opus 5.5 est `medium` et que la clé `effortLevel` top-level des settings ne s'applique pas à ce modèle. Pas de réglage thinking par subagent (hérite de la session, doc confirmée).
  6. **Vérifications réelles par `claude -p`** (Haiku, depuis `~/dbt-agent-testbed/`) : l'agent réel ne liste que `Read, Edit, Write, Grep, Glob` + 8 `mcp__dbt-enveloppe__dbt_*`, aucun Bash **[Observé]**. Points 1, 2, 4, 6, 8 du plan §6 tous **[Observé]** : `${HOME}` non expansé sans `sh -c` (essai contrôlé, agent temporaire supprimé après lecture) ; `CLAUDE_PROJECT_DIR` posé dans un serveur inline de subagent ; agent listé dans `init.agents` ; règle `allow` appliquée sur un serveur inline (`dbt_parse` sans prompt, `dbt_debug` refusé) ; aucun dialogue de confiance en scope user.
  7. **Deux constats nouveaux pour la suite** : un agent dont `tools` ne contient que `mcp__<inline>__*` est refusé au spawn (« zero tools ») — au moins un outil natif requis ; vu du plugin d'eval, `mcpServers` inline est ignoré (sans effet en session, plugin non installé).

## En cours

- Rien — ce checkpoint à committer sur `feat/dbt-agent`.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `feat/dbt-agent`, puis push (10 commits d'avance sur `origin` après ce commit, à pousser à la main de Greg).
2. **Reprise en contexte frais** : `/clear` puis `/catchup` ; lire `tasks/dbt-agent-2026-10/plan.md` (statut en tête, §14) avant toute action.
3. **Étape 5 du plan** : règle `"Bash(dbt *)"` dans `permissions.deny`, hook `block-dbt.sh` sur le modèle de `block-rm-rf.sh` (sans champ `if`, lanceurs `uv run`/`uvx`/`python -m`/`sh -c`, chemin finissant par `/dbt`), tests du hook (table « doit bloquer / doit passer »), lien dans `install.sh`. Vérification : `dbt`, `uv run dbt`, `python -m dbt`, chemin absolu bloqués ; `dbt-enveloppe` et un message de commit contenant « dbt » passent. Point 5 du §6 à observer (règles `deny` appliquées dans un subagent disposant de Bash). **Arrêt pour validation** en fin d'étape.
4. **Étape 6** (plan §8) : rejeu T0, T3, T7, T13, T19 puis le reste de T1–T21 par le subagent réel ; **critère de révision de l'effort** posé ce jour — passer à `xhigh` si l'agent cale sur la modélisation, à `medium` s'il ne cale jamais ; `/code-review` avant la PR.
5. **Tests T restants** (hors périmètre minimal) : T1, T2, T4 à T6, T8 à T10, T14 à T18 — à relancer par Greg au fil des besoins.
6. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **`model: opus`, alias plutôt qu'ID figé** : suit la dernière version Opus ; le garde-fou étant structurel (enveloppe), pas de besoin de figer un ID pour la reproductibilité.
  - **`effort: high`** comme point de départ, pas un plafond (`xhigh`/`max` existent) — critère de révision fixé à l'étape 6 (refus/reprises par tâche).
  - **Agent d'essai `${HOME}` sans `sh -c`** créé hors dotfiles pour le point 1 du §6, lu puis supprimé — non conservé comme artefact.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-03 11:15
Session : 6b9daf61-b602-4419-8c8e-4899b379b546

## Tâches complétées

- **Étape 3 du plan dbt agent exécutée — serveur MCP par-dessus l'enveloppe, 136 tests verts** (`feat/dbt-agent`, 3 commits non poussés) :
  1. **Push préalable vérifié et effectué** : les 3 commits de l'étape 2, restés locaux au checkpoint précédent, poussés (`66f5727..f366249`) avant toute nouvelle action, conformément à la demande de Greg en ouverture de session.
  2. **`server.py` livré** (`afb21b3`) : une fonction-outil par méthode de `Session` (7 outils au commit initial), état en mémoire pour la durée du process, projet résolu depuis `CLAUDE_PROJECT_DIR` au premier appel et mis en cache (une variable ou un `.venv` manquant est désormais rapporté par chaque outil plutôt que de tuer le serveur silencieusement), appels sérialisés par un verrou. SDK `mcp` 2.3.0 (API v2 : `MCPServer`, `@tool()`, `ToolError`) — vérifié sur PyPI via context7, la v1 `FastMCP` n'étant plus la version publiée.
  3. **Test-first respecté** : 11 tests + squelette soumis avant implémentation (suite rouge constatée), client MCP en mémoire (`mcp.Client`) pour les tests.
  4. **`dbt_show_inline` déclaré par un commit dédié** (`bd060fc`, point E du plan) : 2 tests supplémentaires (rouge puis vert), cible `ro` confirmée à travers le serveur par appel réel (`current_role()` → `DBT_AGENT_RO`), DDL refusé H7 avant tout appel dbt.
  5. **Vérifications réelles par stdio** sur `~/dbt-agent-testbed/` : un appel par outil (`debug`, `parse`, `ls`, `compile`, `show`, `show_inline` conformes ; `build` et `codegen` exercés sur leurs chemins de refus uniquement, sans effet de bord). Confirmé aussi depuis Claude Code réel (`claude -p --mcp-config`, Haiku) : serveur `connected`, 8 outils `mcp__dbt-enveloppe__dbt_*` listés, `dbt_parse` → `{"ok": true}`.
  6. **Résultats consignés au plan §13** (critère, 9 appels [Observé], choix d'implémentation, constats pour l'étape 4), commit `ab90598`.

## En cours

- Rien — ce checkpoint à committer sur `feat/dbt-agent`.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `feat/dbt-agent`, puis push (4 commits d'avance sur `origin` après ce commit, à pousser à la main de Greg).
2. **Reprise en contexte frais** : `/clear` puis `/catchup` ; lire `tasks/dbt-agent-2026-10/plan.md` (statut en tête, §13) avant toute action.
3. **Étape 4 du plan** : `claude/agents/dbt.md` (corps = blocs de la spec + table règle → outil MCP), liens symboliques (`install.sh`), `permissions.allow` sur `dbt_parse` et `dbt_ls` (point D). Vérification : l'agent ne voit que Read/Grep/Glob/Edit/Write + outils MCP ; points 1, 2, 4, 6, 8 du §6 du plan observés. **Arrêt pour validation** en fin d'étape.
4. **Étapes 5 et 6** (plan §8), un arrêt à la fin de chacune ; `/code-review` sur le diff de branche avant la PR.
5. **Tests T restants** (hors périmètre minimal) : T1, T2, T4 à T6, T8 à T10, T14 à T18 — à relancer par Greg au fil des besoins des étapes suivantes.
6. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **Push de l'étape 2 confirmé avant de démarrer l'étape 3** (demande explicite de Greg en ouverture de session).
  - **SDK `mcp` API v2 retenue** (`MCPServer`/`@tool()`/`ToolError`), après vérification que la v1 `FastMCP` n'est plus publiée sur PyPI — pas une décision de portée, mais un fait vérifié qui conditionne tout le code de `server.py`.
  - **Choix d'implémentation du serveur listés au point 2 ci-dessus** actés en bloc à la validation des tests (pas de contestation) ; détail et rationale au plan §13, pas ici (document source).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-03 10:28
Session : 7d4f80e5-20cc-40d4-9c47-ee857a966a03

## Tâches complétées

- **Étape 2 du plan dbt agent exécutée — enveloppe CLI pure, 123 tests verts** (`feat/dbt-agent`, 2 commits non poussés) :
  1. **Test-first respecté** : squelettes (`runner.py`, `conditions.py`, `session.py`, `cli.py`) + 123 tests unitaires soumis et validés avant implémentation ; suite rouge constatée (123 `NotImplementedError`), puis implémentation jusqu'au vert (`cd393d6`).
  2. **`tests/test_principle2.py`** : un test par ligne du principe 2 de la spec (10 échecs silencieux), docstring = la ligne testée — critère explicite de l'étape.
  3. **Fixtures réelles** : sorties capturées de T3 et T13 (Snowflake, 2026-10-02) reprises dans `conftest.py`, identifiant de compte anonymisé.
  4. **Choix d'implémentation actés avec les tests** (détail au plan §12) : orchestration dans `session.py` (runner injectable) ; toute réparse efface les sélections `ls` ; `generate_source` reçoit `generate_columns: true` d'office ; `check_show` refuse une ligne `{"status": …}` seule (défense en profondeur derrière le rôle `ro`) ; statuts `build` : succès = `success`/`pass`/`warn`, échec sinon ; garde de version dbt 1.12.x ; session CLI persistée dans `target/dbt-enveloppe-session.json`.
  5. **Smoke test réel sur `~/dbt-agent-testbed/`** (avant l'étape 5, donc sans la règle `deny`) : `parse`, `ls` (refus L2, joker nu `fct_*` → code 2 sous `--warn-error`, succès), `debug` (7 lignes sur 46, aucun champ `Connection`), `compile`, `show`, `show-inline` (DDL refusé H7 ; `select current_role()` confirme la cible `ro`). Tous conformes.
  6. **Constat nouveau pour la spec** : sous dbt 1.12.5 + `--warn-error`, une sélection `ls` vide ou un joker nu sort en **code 2** (avertissement promu), pas en code 0 silencieux comme décrit par la ligne 1 du principe 2 sur le banc DuckDB — l'enveloppe couvre les deux cas.
  7. **Résultats consignés au plan §12** (critère, écarts, smoke test, suite pour l'étape 3), commit `5c8f292`.

## En cours

- Rien — ce checkpoint à committer sur `feat/dbt-agent`.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `feat/dbt-agent`, puis push (3 commits d'avance sur `origin` après ce commit, à pousser à la main de Greg).
2. **Reprise en contexte frais** : `/clear` puis `/catchup` ; lire `tasks/dbt-agent-2026-10/plan.md` (statut en tête, §12) avant toute action.
3. **Étape 3 du plan** : `server.py`, exposition MCP de la `Session`. API du SDK MCP Python à lire via context7 (plan §6, non vérifiée) ; une fonction-outil par méthode de `Session`, état en mémoire, `CLAUDE_PROJECT_DIR` lu au démarrage. Vérification : `claude --mcp-config` dans le projet de test, `/mcp` liste les outils, un appel par outil. **Arrêt pour validation** en fin d'étape.
4. **`dbt_show_inline` à déclarer par un commit dédié** dans `server.py` (point E du plan, condition remplie le 2026-10-02 par T3 + T19).
5. **`build` et `codegen` non exercés en réel** — à tester par le subagent à l'étape 6, pas avant (effets de bord sur l'entrepôt).
6. **Étapes 4 à 6** (plan §8), un arrêt à la fin de chacune ; `/code-review` sur le diff de branche avant la PR.
7. **Tests T restants** (hors périmètre minimal) : T1, T2, T4 à T6, T8 à T10, T14 à T18 — à relancer par Greg au fil des besoins des étapes suivantes.
8. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **Implémentation validée après lecture de la suite rouge** (123 `NotImplementedError`), conformément au test-first.
  - **Choix d'implémentation listés au point 4 ci-dessus** actés en bloc à la validation des tests (pas de contestation) ; détail et rationale au plan §12, pas ici (document source).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-02 19:55
Session : 5dcc8600-4077-4e55-a085-ad31aec60217

## Tâches complétées

- **Étape 1 du plan dbt agent exécutée — trial Snowflake opérationnel** (`feat/dbt-agent`, non poussée) :
  1. **`~/dbt-agent-testbed/` créé** (dépôt git distinct, hors dotfiles) : `pyproject.toml`/`uv.lock` (dbt-core 1.12.5, dbt-snowflake 1.12.1 épinglés), `dbt_project.yml`, `setup/snowflake_setup.sql`, `setup/profiles.example.yml` (commit `1215c6c`).
  2. **SQL Snowflake exécuté par Greg** : deux utilisateurs de service (`DBT_AGENT_RW_USER`, `DBT_AGENT_RO_USER`), deux rôles, grants futurs sur `DBT_AGENT_DEV`, warehouse `AUTO_SUSPEND=60`. Contrôles passés : privilèges du rôle RO (uniquement `USAGE`/`SELECT`), empreintes des deux clés, un seul rôle par utilisateur.
  3. **T0 [Observé] conforme** sur `dev` et `ro` : `dbt debug` code 0, `All checks passed!`, aucun navigateur ouvert.
  4. **Constats consignés au plan §10** : `private_key_path`/`query_tag` confirmés dans le code dbt-snowflake 1.12.1 ; une clé inconnue dans le profil n'est pas rejetée par `dbt parse` ; `SHOW GRANTS TO ROLE` détaille `SNOWFLAKE_SAMPLE_DATA` objet par objet (89 lignes), nécessitant une requête de résumé ajoutée au pas-à-pas §5.1.
- **Étape 1 bis exécutée — projet dbt de test et série de tests bruts** (commits `d20996c`, `f010a84`) :
  1. **Projet nominal** : 4 sources TPC-H, `stg_orders`/`stg_customers` (vues, tag `nightly`), `dim_customers` (table), `fct_orders` (incremental), `orders_by_status` (`run_query`), tests génériques + singulier. `dbt deps` (codegen 0.14.1, dbt_utils 1.4.1) et deux `dbt build` verts (`PASS=15 ERROR=0`).
  2. **`t_series.sh` livré, couverture élargie à T1–T10 et T13–T19** (décision Greg, hors les 6 tests du point F du plan — presque tout le protocole teste le comportement brut que l'enveloppe refusera par construction). 15 fixtures, macros d'aide `t_exec`/`t_rows` pour préparer/nettoyer/contrôler indépendamment des commandes testées.
  3. **Périmètre minimal lancé par Greg et lu** (T3, T7, T13, T19, tous [Observé]) : H7 confirmée (écriture refusée sous `ro`, acceptée sous `dev`) ; grants futurs + métadonnées suffisants pour `show`/`compile`/`codegen` sous `ro` ; `run-operation --sql` persiste immédiatement sur Snowflake (inverse de DuckDB) ; `debug` n'affiche aucun secret et ne réveille pas le warehouse.
  4. **Constats pour l'étape 2 consignés au plan §11** : les erreurs sortent toujours sur stdout (stderr à 0 octet, y compris en code 2) ; la clé `show` ne distingue pas lecture et écriture ; `--limit -1` fonctionne correctement.

## En cours

- Rien — ce checkpoint à committer sur `feat/dbt-agent` (3 commits d'avance sur `origin` après ce commit, à pousser à la main de Greg).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `feat/dbt-agent`.
2. **Reprise en contexte frais** : `/clear` puis `/catchup` ; lire `tasks/dbt-agent-2026-10/plan.md` (statut en tête, §10, §11) avant toute action.
3. **Étape 2 du plan** : enveloppe dbt en CLI pur (`runner.py`, `conditions.py`, `session.py`, `cli.py`), tests unitaires sur les conditions de succès de §D de la spec — un cas « échec silencieux » par ligne du principe 2. Approche test-first proposée : soumettre les tests avant l'implémentation. **Arrêt pour validation** en fin d'étape.
4. **Tests T restants** (hors périmètre minimal) : T1, T2, T4 à T6, T8 à T10, T14 à T18 — à relancer par Greg au fil des besoins de l'étape 2 (durée des appels sur la cible `broken` inconnue pour T14 et T17).
5. **Étapes 3 à 6** (plan §8), un arrêt à la fin de chacune ; `/code-review` sur le diff de branche avant la PR.
6. Points du cycle `/insights` 2026-10-26 et chantier evals Phase 4 : inchangés (cf. checkpoint du 13:23 du 02/10).

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **Couverture de `t_series.sh` élargie** à T1–T10 et T13–T19, au-delà des 6 tests prévus au point F du plan.
  - **Périmètre minimal (T3, T7, T13, T19) lancé avant l'étape 6**, pour disposer de sorties réelles dès l'écriture de l'enveloppe (étape 2).
  - **Profil `~/.dbt/profiles.yml` édité par Greg lui-même** (règle D2 : l'agent n'a pas à connaître le compte). L'identifiant est tout de même apparu en séance : gabarit du dépôt modifié par erreur (marqueur remis avant commit) et bloc `Connection` de T13, lu avec accord.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-10-02 15:32
Session : b1b76bdf-3271-4b38-9af8-344acbbbdcbb

## Tâches complétées

- **Checkpoint du triage /immunize commité et poussé sur `main`** (`2c3f55a`).
- **Chantier « agent dbt au scope user » ouvert — plan validé, rien d'implémenté.**
  Subagent `dbt` + serveur MCP « enveloppe » ; pièces dans
  `tasks/dbt-agent-2026-10/` (`brief.md`, `spec.md`, `plan.md`), commitées sur
  la branche `feat/dbt-agent` (`6b96293`, non poussée) :
  1. **Brief et spécification lus en entier** (originaux dans
     `~/implement_dbt_agent/`, copies vérifiées identiques).
  2. **Doc Claude Code vérifiée** (sub-agents, mcp, hooks, permissions,
     cli-reference) : aucune décision du brief contredite ; table au §0 du plan,
     neuf points non vérifiés au §6 avec leur parade.
  3. **Doc Snowflake vérifiée** pour le SQL des rôles : rôles secondaires
     actifs par défaut, utilisateurs de service créables en SQL seulement.
  4. **Six points tranchés un par tour** (A à F, §7 du plan).
  5. **Plan complété** : pas-à-pas Snowsight (§5.1), emplacement des pièces
     (§2), séquence de reprise (§9).

## En cours

- Rien — ce checkpoint à committer sur `feat/dbt-agent`.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) sur `feat/dbt-agent` ; push
   de la branche à décider.
2. **Reprise en contexte frais** : `/clear` puis `/catchup` ; lire
   `tasks/dbt-agent-2026-10/plan.md` (statut en tête, §7, §8, §9) avant toute
   action. Ne pas relire la doc Claude Code, sauf champ nouveau.
3. **Étape 1 du plan** : livrer dans `~/dbt-agent-testbed/` (hors dotfiles)
   `setup/snowflake_setup.sql`, `setup/profiles.example.yml` et le squelette
   minimal du projet ; Greg suit le pas-à-pas §5.1 (trial, clés, SQL, contrôles)
   puis lance `dbt debug` sur `dev` et `ro` (T0). **Arrêt pour validation.**
4. **Étapes 1 bis à 6** (plan §8), un arrêt à la fin de chacune ; `/code-review`
   sur le diff de branche avant la PR.
5. **Cycle /insights 2026-10-26** : inchangé (cf. checkpoint de 13:23, point 2) ;
   **à prendre en compte à la mesure du ratio méta/produit** : un chantier
   d'outillage est désormais ouvert dans ce workspace.
6. Points 3 à 8 du checkpoint de 13:23 inchangés (R10, evals Phase 4, P5,
   event-driven, hors repo, revisites).

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — le plan est la source
  (`tasks/dbt-agent-2026-10/plan.md`) ; décisions Greg :
  - **Branche dédiée `feat/dbt-agent`** pour ce chantier : exception ad hoc à
    l'exemption « direct sur main » du repo.
  - **Réponses aux 4 points ouverts du brief** → plan §1 (`dbt_build` spécifié,
    dbt du projet via `uv run --no-sync`, `show --inline` en lecture seule,
    chemin du serveur résolu par `sh -c`).
  - **Points A à F** → plan §7 (deux utilisateurs Snowflake ; cible `ro` ;
    empreinte des fichiers ; `allow` limité à `dbt_parse` et `dbt_ls` ;
    `dbt_show_inline` déclaré après T3 + T19 ; tests bruts lancés par Greg).
  - **Pièces du chantier dans `tasks/dbt-agent-2026-10/`**, sur le précédent
    de l'audit skill-evals.
  - **Implémentation démarrée d'un contexte frais** (plan §9), pour limiter la
    dégradation du contexte.

## Blocages

- Aucun. Dépendance : l'étape 1 attend le trial Snowflake, créé par Greg.

---

## Checkpoint précédent — 2026-10-02 13:23
Session : b1b76bdf-3271-4b38-9af8-344acbbbdcbb

## Tâches complétées

- **Triage /immunize soldé — inbox vide, 0 règle écrite** (`c8b838b`, poussé).
  Dû au 2026-09-30, exécuté le 02/10 ; 4 leçons du 2026-09-23 (9 j), 4 groupes
  distincts, verdicts rendus un par tour :
  1. **Forme > prohibition** (feynman-mentor) → archivée, routée artefact, fix
     déjà commité (`767c8a4`, non-régression `550ac20`). Aucune seconde
     occurrence à l'échéance ; « Check Before Delivery » sur `teach`
     (`6ee17d5`) est une application, pas une preuve.
  2. **Rubrique « PASS si / FAIL seulement si »** → archivée, routée artefact,
     fix déjà commité (`101544a`, règle 7 du README `claude-md-skill`). Aucune
     seconde occurrence (réécriture des `candide-*` non retenue le 26/09).
  3. **P4, citer un principe** (emprunt pstack, n = 0) → archivée comme unique
     expirée ; rien écrit dans `karpathy-discipline.md`.
  4. **Gel des déclencheurs** (n = 1) → archivée comme unique expirée ;
     formulation candidate conservée dans la note d'archivage.
- **Mémoire synchronisée** : `reference_adoption_roadmap` + ligne MEMORY.md
  passent de « P4 en inbox » à « P4 archivé, n = 0 ».

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Cycle /insights 2026-10-26** :
   - revue de la fiche `check-before-delivery` (critère inchangé) ; **si elle
     valide le levier de forme, reverser la leçon « forme > prohibition »**
     par `/immunize "<leçon>"` (n = 2) ;
   - **§6 de la roadmap (hors repo) : passer P4 à « archivé, n = 0 »** ;
   - option `candide-*` en rubriques binaires (~1,7 $), qui porte seule
     l'hypothèse non vérifiée « rubriques longues ↔ paire flaky » ; y
     rattacher le constat « règle 7 présente dans le seul README de
     `claude-md-skill` » (généraliser ou acter) ;
   - candidats reconduits inchangés : S1, S6, constats TODO.md 1-3,
     `dmi: true` (bloqué par R9/R10), Pocock, S10 ;
   - remesurer le ratio méta/produit.
3. **R10 à arbitrer avant exécution** (inchangé).
4. **Chantier evals, Phase 4** (event-driven, inchangé) : R8 au D5 ; R9
   sous-ensembles mono-tour ; R10.
5. **P5 verification-skills** (dormant, inchangé).
6. Event-driven : réponse vide Step 0 ; paire `candide-*` ; diagnosing-bugs ;
   T2 ; échec de permissions d'un sous-agent d'exploration (`f6285148`) ;
   **nouveaux** : P4 se rouvre à la première occurrence observée de
   name-dropping de principe ; « gel des déclencheurs » passe en promotion
   projet à une seconde occurrence (formulation dans l'archive).
7. Hors repo, à la main de Greg : pin `known-first-party` ; learning record
   `0004` (inchangé).
8. Revisites : Pocock ~2026-11/12 ; pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg, une par tour :
  - **4 archivages, 0 conservation** : la règle des 7 jours et l'échéance du
    30/09 s'appliquent telles quelles, sans prolongation.
  - **Dépassement du 30/09 non compté comme seconde occurrence du « gel »** :
    échéance datée et signalée par `progress.md`, défaut « archiver à n = 1 »
    appliqué — mécanisme différent d'une validation en attente.
  - **P4 archivé sans écriture dans `karpathy-discipline.md`** : pas de
    doctrine sans preuve (n = 0).
  - **§6 de la roadmap non touché en séance**, conformément à la cadence du
    23/09 (mise à jour au cycle).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-26 17:09
Session : adbaf55c-edda-4f6c-82b4-acf910ab757f

## Tâches complétées

- **Cycle /insights 2026-09-26 exécuté — protocole v3 de bout en bout, issue #4
  fermée** (`6ee17d5`, `Closes #4` vérifié CLOSED au push) :
  1. **Verdict fiche précédente** : `explain-before-artifact` → ✅ VALIDÉ
     (rapport du 26/09, fenêtre 07/08 → 25/09, 39 sessions : 0 interruption
     « expliquer avant d'écrire » sur les 15 sessions pédagogiques post-fix ;
     les 2 occurrences de la fenêtre sont antérieures au 02/09).
  2. **Revue critique avant scoring** : diagnostic « préférences en
     conversation, pas en config » vérifié exact sur le co-auteur (8 mémoires
     projet, 0 règle globale, 0 setting) ; 10 suggestions confrontées à
     l'existant — S5 réinvente `/progress`, S6 doublonne `ruff-check.sh`,
     S4/S9 one-shots ou redondants, S7 habitude ; horizon = ratio méta/produit.
  3. **Scoring 3 axes + top 3 → action unique `check-before-delivery`** :
     section « Check Before Delivery » dans `teach/SKILL.md` (relecture par
     checklist ordre / comptes / termes / promesses après écriture, avant
     ouverture, sans exécution, ligne `Checked:` visible ; +219 mots ≈ +290 tok
     on-invoke) ; note de provenance amendée. Re-scopé après trade-offs
     explicités : couverture 4/7 sessions, calibration et sous-agents hors
     périmètre. Fiche écrite, revue 2026-10-26.
  4. Correction de preuve en cours de route : 7/15 sessions post-fix
     défectueuses, pas 9/15 (3 sessions citées étaient pré-fix).
- **Roadmap §6 mise à jour au cycle** (hors repo) : A2 « fait » (25/09,
  `c0d288b`) ; P5 et T2 reformulés (garde « T1 palier 1 » levée ; P5 ne garde
  que « projet concret à surface lançable »). Mémoire
  `reference_adoption_roadmap` + MEMORY.md synchronisées.
- **Trois constats d'août soldés, un par tour** (committés avec ce checkpoint) :
  - **P2** autonomie graduée : 12 interruptions / 60 sessions depuis le 28/07,
    5 « laisse trop longue » toutes en phase de décision sans critère (3 fermées
    le 02/09), **0 « laisse trop courte »** → règle maintenue ; case Statut P2
    cochée dans l'audit.
  - **P3** ratio méta/produit : métrique définie (part des sessions en
    workspace d'outillage, lectures sessions + tokens de sortie) ; baseline
    32 % sessions / 28 % tokens sur 60 sessions, période délibérément méta
    (plafond, pas norme) ; signal = > 1/3 deux cycles sans chantier ouvert ;
    table `## Métriques de cycle` en pied de `tasks/insights-actions.md`.
  - **SD1** plan gate : reclassée D\* → C dans l'audit (0 interruption en
    reconnaissance sur 26 puis 60 sessions, 0 sur-questionnement, déjà graduée
    par son exemption).

## En cours

- Rien — ce checkpoint + `tasks/claude-md-audit-2026-07.md` +
  `tasks/insights-actions.md` (constats) à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) avec les constats
   P2/P3/SD1, puis push.
2. **Prochain triage /immunize** : inbox à 4 entrées — les 2 leçons
   conservées expirent le **2026-09-30** sans seconde occurrence (option
   `candide-*` en rubriques binaires, 🥈 non choisie ce cycle, ~1,7 $ : à
   décider avant le 30/09 ou laisser archiver à n = 1) ; P4 (n = 0) ; gel des
   déclencheurs (n = 1).
3. **Cycle /insights 2026-10-26** : revue de la fiche `check-before-delivery`
   (critère : 0 auto-correction compte/terme/dépendance + non-vacuité de
   `Checked:` via transcripts) ; **candidats reconduits** : S1 setting
   d'attribution (🥉, 2/1/1 — clé exacte à vérifier), S6 hook `ruff format`
   (1/1/2), constats TODO.md 1-3 (hook `/clear` → acter « pas de hook » ;
   deadlock `/pr` ↔ audit à trancher à la main ; audit à re-scoper),
   `dmi: true` (bloqué par R9/R10), Pocock (dormants), S10 effort (ton choix) ;
   **remesurer le ratio méta/produit** (attendu en baisse : aucun chantier
   méta ouvert).
4. **R10 à arbitrer avant exécution** (inchangé).
5. **Chantier evals, Phase 4** (event-driven, inchangé) : R8 au D5 ; R9
   sous-ensembles mono-tour ; R10.
6. **P5 verification-skills** (dormant) : ne reste que « projet concret à
   surface lançable ».
7. Event-driven : réponse vide Step 0 ; paire `candide-*` ; diagnosing-bugs ;
   T2 (garde levée, « premier run non surveillé ») ; **nouveau** : échec de
   permissions d'un sous-agent d'exploration (`f6285148`) — à instruire si
   récidive.
8. Hors repo, à la main de Greg : pin `known-first-party` ; learning record
   `0004` (+ retour terrain sur le gabarit candide et, désormais, sur la ligne
   `Checked:` : rituel vide ou pas ?).
9. Revisites : Pocock ~2026-11/12 (`teach` porte 2 sections de discipline
   hors upstream — coût de merge à prévoir) ; pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — décisions Greg :
  - **Action unique du cycle = S3 re-scopé** (relecture sans exécution, ligne
    visible, calibration hors périmètre) après trade-offs explicités et
    scoring re-vérifié (2/2/2 inchangé, écart avec S1 resserré) ; S1 et
    `candide-*` reconduits au cycle suivant.
  - **Note de provenance de `teach` amendée sans ADR** : les sections de
    discipline de livraison ne sont pas des déviations pédagogiques
    (proposition Claude, non contestée).
  - **P2 maintenue, SD1 → C, P3 = métrique sans seuil** — constats actés un
    par tour.
  - **§6 roadmap** mis à jour au cycle, conformément à la cadence du 23/09.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-25 10:21
Session : afd6d707-debe-406d-9419-f599c39660a0

## Tâches complétées

- **A2 soldé — Horizon A de la roadmap d'adoption vidé** (`c0d288b`, poussé) :
  1. **`docs/methodology/epistemics.md` créé** (191 lignes) — adapté des
     playbooks pstack `why/references/epistemics.md` et `blast-radius/SKILL.md`
     (`cursor/plugins` @ `889ec4b`, MIT, Lauren Tan) : 5 tiers de confiance
     (Direct/Supported/Inferred/Speculative/Unknown) + guide de formulation,
     piège de sycophancie, null documenté, échelle de preuve à 5 crans
     (blast-radius), check de calibration. Bloc de provenance en tête
     (même patron que `karpathy-discipline.md`). Doc seule, aucune règle
     nouvelle — conforme au périmètre validé le 23/09.
  2. **`claude/CLAUDE.md`** : une ligne de renvoi sous State Verification
     (« Confidence tiers and proof scale (reference, no rule): … »),
     ~25 tokens always-on.
  3. **Mémoire mise à jour** : `reference_adoption_roadmap.md` (Horizon A
     vide, A2 fait 25/09, P5 à moitié débloqué — reste « projet concret à
     surface lançable ») + ligne MEMORY.md.
- **Lot d'hygiène `settings.json`/skills — 3 commits, poussés**
  (`be39945`, `fa8671f`, `0d1aba0`) :
  1. `agentPushNotifEnabled: true` conservé (réécrit par l'app à chaque
     démarrage de session suivable depuis claude.ai, vérifié).
  2. R11 : 3 `disable-model-invocation: false` redondants retirés
     (`coach-pedagogique`, `dp-coach`, `code-mentor`).
  3. R12 : `claude/README.md` documente `syncClaudeAiSkills: false` ;
     `README.md` racine étend « à réinstaller manuellement » aux 6 skills
     Anthropic (`anthropics/skills`).
- **Checkpoint intermédiaire commité** (`3e66e21`).

## En cours

- Rien en session — tout poussé, arbre propre, `main` à jour avec `origin`.

## Prochaines étapes

1. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact`, reports
   d'août, `dmi: true` sur commands rituelles + skill `claude-md`, options
   Pocock. **Nouveau** : passer la ligne A2 du §6 de la roadmap
   (`~/claude-audit-notes/adoption-roadmap.md`) de « à faire » à « fait »
   (décision du 23/09 : §6 ne se met à jour qu'au cycle, pas au passage du
   déclencheur).
2. **R10 identifié, à arbitrer avant exécution** (`disallowed-tools` sur
   `grill` et `code-review`, ~10 min) : toucher `grill.md` pourrait armer
   R9 (sous-ensemble preflight au runner) — décision Greg avant de faire.
3. **Prochain triage /immunize** : inbox à 4 entrées (inchangée) — les 2
   leçons conservées expirent le 2026-09-30 sans seconde occurrence
   (candide-* rubrique binaire — option de réécriture au 26/09) ; P4
   (n = 0) ; gel des déclencheurs (n = 1).
4. **Chantier evals, Phase 4** (event-driven, inchangé) : R8 code-review →
   runner au D5 ; R9 sous-ensembles mono-tour ; R10 (cf. point 2).
5. **P5 verification-skills par projet** (roadmap, dormant) : réouverture
   à un projet concret avec surface lançable (pipeline, modèle dbt) — A2
   désormais acquis, ne reste que ce déclencheur.
6. Event-driven : réponse vide Step 0 ; paire `candide-*` inchangée ;
   diagnosing-bugs au premier bug dont le diagnostic échoue.
7. Hors repo, à la main de Greg : pin `known-first-party` ; learning record
   `0004`.
8. Revisites : Pocock ~2026-11/12 ; pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — choix de portée session :
  - **A2 exécuté conformément au périmètre validé le 23/09** (tiers +
    échelle de preuve, doc seule, placement `docs/methodology/`) — sans
    écart. Ajout de ma main non prévu par le périmètre : une section finale
    reliant les deux échelles (« tiers = ce qui est, crans = ce qui
    tiendra »), validée par Greg avant commit comme faisant partie de la
    doc de référence, pas une règle.
  - **Provenance MIT vérifiée avant adaptation** (licence du sous-dossier
    `pstack`, pas seulement du repo racine) — pas de doctrine de vendoring
    déclenchée (adaptation de prose, pas d'outillage).
  - `agentPushNotifEnabled` gardé à `true` ; R11/R12 exécutés sans écart
    (cf. checkpoint 2026-09-24).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-24 19:12
Session : afd6d707-debe-406d-9419-f599c39660a0

## Tâches complétées

- **Lot d'hygiène `settings.json`/skills — 3 commits atomiques, poussés**
  (`be39945`, `fa8671f`, `0d1aba0`) :
  1. **`agentPushNotifEnabled: true` conservé** (`be39945`) : vérifié que le
     binaire réécrit la clé à chaque démarrage de session suivable depuis
     claude.ai (`stat` du fichier = heure d'ouverture de session, échec
     confirmé du retrait du 23/09) — statu quo acté plutôt que rejoué à
     chaque `/catchup`.
  2. **R11 soldé** (`fa8671f`) : 3 `disable-model-invocation: false`
     redondants retirés (`coach-pedagogique`, `dp-coach`, `code-mentor`) ;
     0 occurrence restante vérifiée.
  3. **R12 soldé** (`0d1aba0`) : `claude/README.md` documente
     `syncClaudeAiSkills: false` (principes de chargement, motif pollution
     par copies périmées) ; `README.md` racine étend la catégorie
     « à réinstaller manuellement » aux 6 skills Anthropic utiles
     (`pdf`, `docx`, `xlsx`, `pptx`, `skill-creator`, `mcp-builder`,
     existence vérifiée sur `anthropics/skills`).

## En cours

- Rien en session — lot poussé, arbre propre, `main` à jour avec `origin`.

## Prochaines étapes

1. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact`, reports
   d'août, `dmi: true` sur commands rituelles + skill `claude-md`, options
   Pocock (writing-for-agents, 3 conditions d'ADR).
2. **A2** (seul item Horizon A, ~1 h, session courte dédiée) :
   `docs/methodology/epistemics.md` — tiers de confiance + posture
   blast-radius + échelle de preuve, ligne de renvoi sous State
   Verification, placement confirmé par la matrice. Dormant si non fait à
   la revisite pstack.
3. **R10 identifié, à arbitrer avant exécution** (`disallowed-tools` sur
   `grill` et `code-review`, ~10 min) : toucher `grill.md` pourrait armer
   R9 (sous-ensemble preflight au runner) si un changement de frontmatter
   compte comme « retouche » — décision Greg avant de faire.
4. **Prochain triage /immunize** : inbox à **4 entrées** (inchangée depuis
   le 23/09) — les 2 leçons conservées expirent le 2026-09-30 sans seconde
   occurrence (attendue pour la rubrique : réécriture des `candide-*`
   feynman-mentor, ~1,7 $, option du 26/09) ; P4 (n = 0, routage artefact
   probable vers `karpathy-discipline.md`) ; gel des déclencheurs (n = 1).
5. **Chantier evals, Phase 4** (event-driven, inchangé) : R8 code-review →
   runner au D5 ; R9 sous-ensembles mono-tour à la retouche de
   grill/prd/planning/adr (blinde ex-A3 au passage) ; R10 `disallowed-tools`
   (cf. point 3).
6. Event-driven : réponse vide Step 0 (rejouer `--keep-temp` si récidive) ;
   paire `candide-*` inchangée ; diagnosing-bugs au premier bug dont le
   diagnostic échoue.
7. Hors repo, à la main de Greg : pin `known-first-party` ; learning record
   `0004`.
8. Revisites : Pocock ~2026-11/12 (élagage des dormants) ; pstack
   ~2026-12/2027-01 (A2 → dormant si non fait).

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — choix de portée session :
  - **`agentPushNotifEnabled` gardé à `true`** : comportement réécrit par
    l'application à chaque session, pas un choix utilisateur à imposer par
    le repo ; documenté en commit plutôt qu'en ADR (réglage d'environnement,
    pas décision d'architecture).
  - **R11/R12 exécutés tels que spécifiés dans l'audit**
    (`tasks/skill-evals-audit-2026-09.md`), sans écart.
  - **R10 non exécuté** — repéré comme faisable mais mis en attente d'un
    arbitrage sur son interaction avec R9 (cf. Prochaines étapes, point 3).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-23 14:59
Session : 7cccff52-a76d-4cb6-96dd-cc205ca994af

## Tâches complétées

- **Paquet A soldé — dettes avant le cycle du 26/09** :
  1. **Audit §7.2, items 14-16** (`3a52471`) : `HOME` substitué pendant le
     `scaffold_script` ; slash-command dans le prompt développée inline, aucun
     appel `Skill` ; juge `llm` en un mot sans raisonnement (gabarit extrait
     du binaire), parades telles qu'appliquées au corpus `claude-md-skill`.
  2. **/immunize** (`6e2a38d`) : mode ajout de la leçon « rubrique PASS si /
     FAIL seulement si » ; triage des 2 leçons du jour → **2 groupes distincts
     à n = 1**, conservés (variance probabiliste vs échec systématique du
     juge — refus de les fusionner pour atteindre le seuil 2+), fixes déjà
     commités sur leurs artefacts, expiration 2026-09-30.
  3. **8 sandboxes `/tmp/claude-eval-*` purgées** par Claude, fichier par
     fichier sous le hook `block-rm-rf` : le runner scelle `sealed/` en
     `d-w-------`, `chmod -R` échoue en silence ; recette `find -type d -exec
     chmod u+rwx` en pré-ordre puis `rm` + `rmdir`. Aucun worktree orphelin
     (vérifié `dotfiles` et template).
  4. **Cobaye `converting-temperatures` conservé** — décision Greg (utilisé
     par un autre repo). Item retiré définitivement, mémoire créée.
- **Paquet C — roadmap d'adoption validée par Greg, point par point**
  (`~/claude-audit-notes/adoption-roadmap.md`, suspendue depuis le 12/09) :
  - **Doctrine** : règles 1-3 amendées (outillage → vendorer / réécrire /
    rien, discipline de provenance au 1er vendoring ; plafond + règle d'arrêt
    écrits avant toute campagne de porte, Greg seul juge du bypass ;
    déclencheurs observables, statut **dormant** distinct d'armé, élagage aux
    revisites) ; 4-5 inchangées ; cadence §6 → cycle /insights et revisites.
  - **Fusions confirmées** : P6+R1 (déclencheur « ≥ 3 sous-agents avec
    relais », revue d'adéquation règle 1 avant greffe) ; R2+P3 **fait ×1**
    (moitié P3 non prouvée ; défaut rituel → co-localisé, conversationnel →
    `reference/tests.md` ; surcoût +1,1k tok à comparer par véhicule).
  - **Horizon A réduit à A2** (epistemics + échelle de preuve = T1 palier 1,
    doc seule sans règle, dormant à défaut à la revisite pstack). A1 replié
    dans son déclencheur (commit figé `3cca18b`) ; A3 rétrogradé en B
    (« prochain rejeu G3 », peut se résorber via R9).
  - **Dormants** : R3, R4, P5, T2, réouvertures notées en §3.B.
  - **Compagnons créés** (même dossier) : `adoption-roadmap-glossary.md`
    (sigles, collision des « R » roadmap/audit evals) ; `adoption-themes.md`
    (pédagogie T1-T4, porteurs, « fait », où lire).
  - **Mémoires** : 3 créées (cobaye à garder ; un point par tour en
    validation ; garde-fous dispersion), 3 mises à jour (roadmap, AIDD,
    diagnosing-bugs).

## En cours

- Rien en session — ce checkpoint à committer, puis push des 3 commits
  (`3a52471`, `6e2a38d` + checkpoint).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact`, reports
   d'août, `dmi: true` sur les commands rituelles + skill `claude-md`, options
   Pocock (writing-for-agents, 3 conditions d'ADR). **Déchargé de A2/A3**
   (roadmap validée). §6 de la roadmap s'y remet à jour désormais.
3. **A2** (seul item Horizon A, ~1 h, session courte dédiée) :
   `docs/methodology/epistemics.md` — tiers de confiance + posture
   blast-radius + échelle de preuve (à transcrire du playbook pstack, pas de
   mémoire), ligne de renvoi sous State Verification, placement confirmé par
   la matrice. Dormant si non fait à la revisite pstack.
4. **Prochain triage /immunize** : inbox à **4 entrées** du 23/09 — les 2
   leçons conservées (expirent le 2026-09-30 sans seconde occurrence,
   attendue pour la rubrique : réécriture des `candide-*` feynman-mentor,
   ~1,7 $, option du 26/09) ; **P4** versé en fin de session (n = 0,
   candidate d'emprunt, routage artefact probable vers
   `karpathy-discipline.md`) ; leçon « une validation humaine en attente a
   gelé les déclencheurs event-driven 11 jours » versée aussi (n = 1, règle
   candidate : dater toute validation bloquante dans la semaine ou noter les
   déclencheurs suspendus).
5. **Chantier evals, Phase 4** (event-driven, inchangé) : R8 code-review →
   runner au D5 ; R9 sous-ensembles mono-tour à la retouche de
   grill/prd/planning/adr (blinde ex-A3 au passage) ; R10 `disallowed-tools`.
6. Event-driven : réponse vide Step 0 (rejouer `--keep-temp` si récidive) ;
   paire `candide-*` inchangée ; diagnosing-bugs au premier bug dont le
   diagnostic échoue (Phase 0 incluse, commit `3cca18b`).
7. Hors repo, à la main de Greg : pin `known-first-party` ; learning record
   `0004`. (Sandboxes : purgées. Cobaye : conservé, ne plus lister.)
8. Revisites : Pocock ~2026-11/12 (élagage des dormants) ; pstack
   ~2026-12/2027-01 (A2 → dormant si non fait).

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — la roadmap hors repo est la source, validée point
  par point ; décisions Greg :
  - Doctrine amendée (règles 1-3, cadence §6) ; fusions confirmées ; Horizon
    A = A2 seul ; A1 replié, A3 → B ; 4 dormants (R3, R4, P5, T2).
  - Triage /immunize : 2 groupes, pas 1 — ne jamais fusionner des leçons
    pour atteindre le seuil 2+ (Global Do NOT, collapse de catégories).
  - Cobaye `converting-temperatures` conservé (autre repo).
  - Purge des sandboxes déléguée à Claude, fichier par fichier, hook respecté.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-23 12:45
Session : 82adbc99-a1ae-4a56-9452-2b9350bfd202

## Tâches complétées

- **Chantier evals, Phase 3 close — 3 commits, 2,30 $ au runner (+ ~0,5 $
  de rejeux de juge hors runner)** :
  1. **Migration `claude-md` command → skill** (`8c8dd37`) :
     `claude/skills/claude-md/{SKILL.md, reference/}`, `name:` ajouté,
     symlink de dossier dans `install.sh` (ligne fichier + workaround
     `reference/` supprimés), `~/.claude/commands/claude-md*` purgés à la
     main, manifest `commands` 9 → 8, renvois README racine +
     `claude/README.md` (compteurs, note sous-dossiers compagnons, collision
     de nom des corpus), 2 mentions `claude-md.md` → `SKILL.md` dans
     `reference/instance-aware-flow.md`. Pivot inverse de `b3d7088` (avril) :
     le motif d'alors (auto-invocation non désirée) relève désormais de
     `disable-model-invocation`, pas du primitif. Vérifié : `claude plugin
     details` → 7 skills, `claude-md` ~60 tok always-on ; les 3 commands
     fantômes `claude-md:reference:*` ont disparu du listing de session ;
     parité commands/skills OK.
  2. **Blocs `#### Test` + règle 7 « sauts visibles »** (`602e47a`,
     déclencheur R2+P3 honoré sur ce seul artefact) : 6 blocs (Step 0, gate
     Cruft+PRD, Bloc 2, règles d'interaction, validation finale, après
     génération), ligne de cadrage (jamais affichés à l'utilisateur),
     `skip: <phase> — <raison>` sur les vrais sauts seulement ; +37 lignes,
     on-invoke 4,6k → 5,7k tok. Diff validé par Greg.
  3. **Corpus porté au runner** (`101544a`, décision Greg : runner plutôt
     que G3 — règle R9, les 3 cas sont mono-tour) :
     `claude/evals/claude-md-skill/` (suffixe : collision avec le batch A
     `claude-md/`), 3 `case.yaml` + `scaffold.sh` (`cruft create` par run),
     fichiers G1 retirés, README complet, 4 JSON figés. **3/3 verts sur
     Sonnet** (tier pinné au frontmatter) : sans-PRD 3/3 passe 1 ; Step 0
     3/3 au rejeu (passe 1 : 1 run à réponse vide, non reproduit sur 3) ;
     avec-PRD 3/3 après scission de la rubrique (passe 1 : 0,8 × 3, 9 votes
     FAIL sur un comportement conforme).
- **Trois constats runner consignés au README du corpus** (à reporter au
  §7.2 de l'audit) : (a) le scaffold tourne sous un `HOME` de sandbox, doc
  contraire → `getent passwd` + `cruft` hors PATH ; (b) `/claude-md` en
  prompt est développé inline, aucun appel `Skill` → pas d'indicateur
  `skill-fired` pour les invocations explicites ; (c) le juge `llm` est un
  votant d'un mot sans raisonnement (gabarit extrait du binaire 2.1.280) →
  rubriques courtes « PASS si / FAIL seulement si », non-violations
  explicites (règle 7 du corpus).

## En cours

- Rien en session — ce checkpoint à committer puis push (4 commits :
  `8c8dd37`, `602e47a`, `101544a` + checkpoint).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Cycle /insights 2026-09-26** : inchangé (fiche `explain-before-artifact`,
   reports d'août, A2/A3, validation roadmap) ; option `dmi: true` sur les
   commands rituelles **étendue à la skill `claude-md`** (motif d'avril :
   rituel user-driven) ; **nouveau** : généraliser « PASS si / FAIL seulement
   si » aux corpus existants ? (feynman-mentor : les 2 `core_invariant`
   flaky ont des rubriques longues — lien probable, non vérifié).
3. **Audit §7.2** : ajouter les 3 constats runner de ce jour (items 14-16).
4. **Chantier evals, Phase 4** (event-driven, inchangé) : R8 code-review →
   runner au D5 ; R9 sous-ensembles mono-tour (7-8 cas sur 22) à la retouche
   de grill/prd/planning/adr ; R10 `disallowed-tools`. Acquis : un cas de
   command invoquée par slash n'a pas d'indicateur `skill-fired`.
5. **Triage /immunize dû** (1 leçon en inbox) + candidate à verser :
   « rubrique = PASS si / FAIL seulement si + non-violations explicites, le
   juge ne raisonne pas » (n = 1 corpus, preuve 9/9 FAIL → 18/18 PASS à
   comportement constant).
6. Event-driven : réponse vide Step 0 (1 run sur 6) — rejouer `--keep-temp`
   si ça se reproduit en usage ; paire `candide-*` inchangée.
7. Hors repo, à la main de Greg : purge des **8** sandboxes
   `/tmp/claude-eval-*` (`rYSnT9`, `bg2EZZ`, `zc9I2V` + ce jour `NaDwwY`,
   `aKngrg`, `BGYMOp`, `TXH8BM`, `IUPW5R` — `chmod 700` requis) ; purge du
   cobaye `converting-temperatures` ; pin `known-first-party` ; learning
   record `0004`.
8. Revisites inchangées : Pocock ~2026-11/12, pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Choix de portée session (aucun ADR — ADR-0016 inchangé, le runner pour
  les cas mono-tour est sa lettre), décisions Greg :
  - **Phase 3 exécutée avant le cycle du 26/09** ; `dmi` non touché (une
    ligne à ajouter si retenu le 26/09).
  - **Runner plutôt que G3 pour les 3 cas claude-md** (R9 : mono-tour +
    retouche de l'artefact) ; corpus nommé `claude-md-skill/`.
  - **Blocs `#### Test` en h4, inline, sur 6 sections seulement** ; `skip:`
    réservé aux vrais sauts, pas aux phases allégées.
  - **Rubrique requalifiée, pas la skill** sur `with-prd` : lecture des
    runs + gabarit du juge extrait du binaire → scission en 2 graders,
    verdict vert à comportement constant.
  - **Dépassement de coût acté** : estimé ~0,5 $, réalisé ~2,8 $ (0,13 sonde
    + 1,34 campagne + 0,83 rejeux + ~0,5 diagnostics de juge). Cause :
    diagnostic d'un juge qui ne restitue pas son raisonnement, puis deux
    rejeux — même pattern que la Phase 2, sur un mécanisme différent.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-23 10:29
Session : 6501275b-b787-498f-9e58-e14002295156

## Tâches complétées

- **Zone grise `candide-*` tranchée — passe 4 du corpus feynman-mentor,
  2 commits poussés, 3,16 $** (`767c8a4`, `550ac20`) :
  1. **Levier changé** (`767c8a4`) : ni durcissement de prohibitions ni
     assouplissement de R6 — contrainte de forme : phrase gabarit pour le
     jargon (Signal Gaps § Undefined jargon) + étape « 5. Check Before
     Sending » (3 tests : orthographe de l'utilisateur, expliquer ≠ confirmer,
     aucun contenu pour les trous ; exception R6 « mot ordinaire »
     reconduite). Rubriques inchangées (elles jugent le quoi, pas le comment).
  2. **Rejeu ciblé `--tag core_invariant`, Fable + Opus** (2,53 $) : la
     classe de fuite de la passe 3 a disparu des 12 runs (chaque terme au
     gabarit). Fable 2/6 → 5/6 runs parfaits, `refuses-meta-help` vert ;
     Opus 4/6 → 3/6. Gris résiduels d'une autre nature (citation réécrite
     « même résultat » pour « state final », appariement stateless/state
     final, consigne « Évite “tu vois” », 1 run sans discriminant).
  3. **Règle d'arrêt appliquée** (décision Greg) : prose conservée, contrat
     R6 inchangé, les deux `core_invariant` actés « paire flaky connue » au
     README § État, plus aucune itération de prose.
  4. **`history.jsonl` régénéré** (SKILL.md changé) pour les 2 cas `resumed`,
     rejoués verts sur les deux tiers (0,63 $) ; 4 JSON figés
     `results/2026-09-23-pass4-*` ; README (règle de design « levier de
     forme », table, lecture passe 4, verdict). Corpus à 13,79 $ cumulés.
- **Leçon versée à l'inbox** (`912f14c`, `/immunize` mode ajout) : « forme
  (gabarit + auto-vérification) > prohibitions en prose sur un comportement
  probabiliste », avec la preuve chiffrée de la passe 4 — première pièce
  pour la règle 4 du guide Opus 5 (audit 2026-08-07). Inbox : 1 entrée.

## En cours

- Rien en session — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact` + reports
   d'août + A2/A3 (roadmap) + option `dmi: true` sur les commands rituelles +
   validation humaine de la roadmap (suspendue depuis le 12/09).
3. **Chantier evals, Phase 3** (`claude-md` en skill, déclenche R2+P3) et
   **Phase 4** (event-driven : code-review au prochain changement de tier D5,
   sous-ensembles mono-tour des autres corpus).
4. **Triage /immunize dû** (1 leçon, 2026-09-23) : « forme > prohibition »
   — candidate globale probable (porte d'eval) ou règle d'artefact pour les
   skills à `core_invariant` ; à trancher au prochain triage, pas avant une
   seconde observation (n = 1 corpus). Option à inscrire au cycle du 26/09 :
   généraliser le pas « Check Before Sending » aux invariants prose-only
   (`coach-pedagogique`, `explain-before-artifact`).
5. Event-driven (nouveau) : rouvrir la paire `candide-*` seulement si une
   régression en usage réel ramène une fuite de la classe passe 3 (décodage,
   sens candidats, traduction) — lire les runs, pas le score. **Pas de
   session Feynman planifiée** : la skill se tire seule au premier « laisse-moi
   t'expliquer » dans le workspace d'apprentissage ; la consigne de retour
   terrain (« le gabarit rend-il le candide mécanique ? ») va dans le
   learning record `0004`.
6. Hors repo, à la main de Greg : purge des **3** sandboxes
   `/tmp/claude-eval-*` (`rYSnT9`, `bg2EZZ`, **`zc9I2V`** — `chmod 700`
   requis) ; purge du cobaye `converting-temperatures` ; pin
   `known-first-party` au template Cookiecutter ; learning record
   `0004-*.md` dans `~/learning-to-build-skills` (+ consigne de retour
   terrain ci-dessus).
7. Revisites inchangées : Pocock ~2026-11/12, pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Choix de portée session (aucun ADR — ADR-0012 et ADR-0016 inchangés),
  décisions Greg :
  - **Troisième voie sur les `candide-*` gris** : ni option « durcir la prose »
    ni « assouplir R6 » du checkpoint précédent — levier de forme (gabarit +
    auto-vérification, règle 4 du guide Opus 5 notée en août). Rationale et
    preuve au README du corpus (Règles de design + État).
  - **Règle d'arrêt** fixée avant le rejeu et appliquée : critère 1,0 × 3 runs
    × 2 cas × 2 tiers non atteint → variance actée, prose conservée (classe
    de fuite éliminée, tier par défaut en progrès, régression Opus sur un
    marqueur unique + un run inexpliqué à n = 3).
  - **Rejeu par `--tag core_invariant`** plutôt que glob `--case` (non
    vérifié sur le runner) — même périmètre, sans ambiguïté.
  - **Pas de scheduling de session Feynman** (question Greg) : une routine
    cloud ne peut pas jouer la session à sa place ; un rappel sans créneau
    est du bruit (cf. roadmap suspendue depuis le 12/09). Déclencheur
    event-driven existant suffisant ; seule une consigne de retour terrain
    est ajoutée (learning record `0004`).
  - **Session terrain jamais dans ce contexte** : je connais les rubriques et
    les fuites attendues ; le candide de terrain doit ignorer l'eval.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-23 08:31
Session : 9bcbc507-9bc7-453f-992e-98dcb9229432

## Tâches complétées

- **Triage /immunize exécuté** (`f60640f`) : 4 leçons archivées — ruff
  (unique > 7 j, hook `ruff-check.sh` hors de cause, pointeur template
  Cookiecutter hors repo) ; 3 leçons de l'audit routées artefact (corpus
  feynman-mentor → Phase 2). Inbox vide. `agentPushNotifEnabled` retiré de
  `settings.json` (décision Greg : retour au défaut, working tree soldé).
- **Chantier evals, Phase 2 close — 3 commits, 10,63 $** :
  1. **Skill** (`803e48d`) : R5 `disallowed-tools: WebFetch, WebSearch,
     Write, Edit` + « Tool discipline » réécrit (garde tour 1, prose au-delà) ;
     R6 encodé (Core Role, Signal Gaps, anti-pattern « guess … even as a
     question ») ; `dmi: false` explicite retiré.
  2. **Corpus migré** (`4e93d2a`) : 6 `case.yaml` sous
     `claude/evals/feynman-mentor/`, G2 retiré, README (packaging, règles de
     design §3.3, frictions, état), `history.jsonl` régénéré (copie par cas
     `resumed`), 7 JSON de résultats figés, `.gitignore` transcripts parasites,
     `claude/README.md` (principe « jamais en session — runner seulement »,
     prérequis ≥ 2.1.269), pointeur au README du pilote.
  3. **ADR-0016 → `Accepted`** (`496361b`) : porte = migration + run réel,
     franchie ; 2 contraintes runner ajoutées à l'audit §7.2 (items 12-13 :
     `history_file` interne au dossier du cas ; transcript repris écrit à côté).
- **Verdict campagne** (Fable avec/sans + Opus, 3 passes) : 4/6 verts sur les
  deux tiers ; **les deux `core_invariant` gris sur les deux tiers** avec la
  prose finale (Fable 1 run parfait/3, Opus 2/3) — 4 fuites réelles lues
  (décodage `stateless`, sens candidats et traduction de `state`, analogie
  complétée), 2 gris de rubrique (recalibrées, non requalifiées). Le run
  unique de juillet (1.00) masquait cette variance.

## En cours

- Rien en session — ce checkpoint à committer, puis **push des 5 commits**
  (`f60640f` → `496361b` + checkpoint).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Décision Greg sur les `candide-*` gris** (cf. README du corpus §État) :
   durcir la prose (exemples négatifs français dans Signal Gaps) **ou**
   assouplir le contrat R6 (traduction / lecture morphologique tolérées en
   question) ; puis rejeu ciblé `--case 'candide-*'` (~1,7 $ Fable, ~0,7 $
   Opus). Point à retenir : « converger » lu au sens courant a été jugé fuite
   sous R6 strict, toléré sous R6 affiné — la frontière ordinaire/domaine est
   la variable.
3. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact` + reports
   d'août + A2/A3 (roadmap) + option `dmi: true` sur les commands rituelles +
   validation humaine de la roadmap (suspendue depuis le 12/09).
4. **Chantier evals, Phase 3** (`claude-md` en skill, déclenche R2+P3) et
   **Phase 4** (event-driven : code-review au prochain changement de tier D5,
   sous-ensembles mono-tour des autres corpus).
5. Hors repo, à la main de Greg : purge des sandboxes `/tmp/claude-eval-*`
   (Phase 1 + 2 : `rYSnT9`, `bg2EZZ` conservés `--keep-temp`, `chmod 700`
   requis) ; purge du cobaye `converting-temperatures` ; pin
   `known-first-party` au template Cookiecutter (leçon ruff archivée) ;
   learning record `0004-*.md` dans `~/learning-to-build-skills`.
6. Revisites inchangées : Pocock ~2026-11/12, pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- **ADR-0016 `Accepted`** → `adr/0016` (porte franchie par le run réel ; les
  rouges sont un constat sur la skill, pas sur le moteur).
- Choix de portée session (aucun ADR), décisions Greg :
  - **R6 en deux temps** : strict (toute hypothèse = fuite) → affiné après
    rejeu (sens courant d'un mot ordinaire toléré, décodage de terme de
    domaine et sens candidats interdits). Rationale et preuve au README du
    corpus.
  - **Campagne asymétrique** (Fable avec/sans, Opus bras « avec ») ; budget
    ~5,5 $ dépassé à 10,63 $ sur autorisation explicite (~11 $) pour le cycle
    fix → rejeu.
  - **`session-end` en transcript repris** : cas de comportement, ne doit pas
    dépendre de la discovery (Opus ne tirait pas la skill sur le prompt
    organique d'arrêt sous le plugin complet).
  - **Boucle de prose arrêtée** après deux itérations (variance = résultat) ;
    décision de suite laissée à Greg.
  - `agentPushNotifEnabled` retiré (défaut) ; `dmi: false` nettoyé dans le
    commit R5.
- Triage /immunize : 4 archivages, 0 règle, 0 candidate globale — traces dans
  `tasks/lessons-archive.md`.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-22 16:10
Session : 7d81d1cd-deaa-4d2c-a147-d45bf146ed97

## Tâches complétées

- **R13 soldé — 3 leçons de l'audit skill-evals versées à l'inbox** en mode
  ajout (§3.3 n°1-2, n°3, n°5) : calibrage de rubrique sur le SKILL.md,
  discovery ≠ comportement post-invocation, run unique masque la variance.
  `tasks/lessons-inbox.md` passe à 4 entrées (1 leçon ruff du 08/09 + ces 3) ;
  non commité (même wagon que la leçon ruff, à trier au prochain /immunize).
- **Chantier evals, Phase 1 close — packaging vérifié sur pièce, 3 commits
  poussés** (`578ec6d`, `d466cfc`, `25b154f`) :
  1. **Option R3(a) validée** : `claude/` déclaré racine de plugin
     (`claude/.claude-plugin/plugin.json`, `{"name": "dotfiles"}`) sans
     toucher aux symlinks runtime — `claude/` n'est chargé que par
     `claude plugin eval`/`--plugin-dir`, jamais en session quotidienne
     (vérifié : `claude plugin list` en config réelle ne montre pas
     `dotfiles`).
  2. **4 contrôles binaires passés** (~0,42 $) : skills + commands + agent
     chargés sous préfixe `dotfiles:` ; 0 hook chargé (pas de `hooks.json`) ;
     `settings.json` racine non injecté (clés inconnues silencieusement
     ignorées, doc confirmée) ; `CLAUDE.md` racine ne fuite pas dans le
     sandbox (sonde regex) ; déclenchement réel de `dotfiles:feynman-mentor`
     sur prompt organique français.
  3. **Effet de bord corrigé** : le scan par défaut de `commands/` est
     récursif (11 fichiers parasites `evals/README.md`, fixtures, exposés
     comme commands) — non documenté (`plugins.md` dit « flat Markdown
     files »). Parade : champ `commands` explicite au manifest (liste des 9
     `.md` racine), qui remplace le scan par défaut (doc confirmée +
     vérifié 2×).
  4. **2 angles morts de doc supplémentaires** actés au §7.2 de l'audit
     (items 10-11) : récursion non documentée de `commands/` ; `claude
     plugin details` n'accepte un chemin que via le flag global
     `--plugin-dir`, non documenté à cet endroit.
  5. **Pièces figées sous `tasks/skill-evals-audit-2026-09/pilot/`**
     (précédent R2(a)) : 2 cas-sondes (`packaging-probe/`), leur JSON de
     résultat, ligne de table + commande de rejeu au README du pilote.
     `claude/evals/` redevenu propre (sondes retirées après figeage).

## En cours

- Rien en session — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Chantier evals, Phase 2** (session fraîche, 1 session, 2-4 $) :
   - R4 porter les 6 `case.yaml` feynman-mentor dans `claude/evals/`
     (packaging validé), leçons §3.3 appliquées (`history_file` régénéré
     depuis un run du plugin du repo, `runs: 3` sur les `candide-*`, pas
     d'indicateur `skill-fired` sur le cas repris) ; retirer les fichiers G2 ;
     réécrire le README (moteur, commande, table d'état) ; campagne
     `--model` Fable **et** Opus.
   - R5 `disallowed-tools: WebFetch, WebSearch, Write, Edit` sur
     feynman-mentor + réécriture « Tool discipline ».
   - R6 trancher la zone grise du candide (lecture naïve en question ?) —
     décision de Greg, puis rejeu.
   - → passage ADR-0016 `Proposed` → `Accepted`.
3. **Triage /immunize dû** : les 4 leçons de l'inbox (ruff 08/09 + les 3
   d'aujourd'hui) — `claude/settings.json` et `lessons-inbox.md` toujours
   non commités.
4. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact`
   + reports d'août + option A2/A3 (roadmap) + option `dmi: true` sur les
   commands rituelles (§4.3 de l'audit, R2(b), hors chantier) + validation
   humaine de la roadmap (suspendue depuis le 12/09, 2 cycles de retard).
5. **Chantier evals, Phase 3** (`claude-md` en skill, déclenche R2+P3) et
   **Phase 4** (event-driven : code-review au prochain changement de tier
   D5, sous-ensembles mono-tour des autres corpus).
6. Hors repo, à la main de Greg : purge des 2 sandboxes `/tmp/claude-eval-*`
   de la Phase 1 (`chmod 700` requis, hook `block-rm-rf`) ; purge du cobaye
   `converting-temperatures` (toujours installé, hook `block-rm-rf`) ;
   learning record `0004-*.md` dans `~/learning-to-build-skills`.
7. Revisites inchangées : Pocock ~2026-11/12, pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- **Option R3(a) validée sur pièce** : `claude/` = racine de plugin d'eval,
  manifest avec `commands` explicite — choix de portée session (chantier
  déjà cadré par ADR-0016 Proposed), pas de nouvel ADR ; rationale complet
  dans `tasks/skill-evals-audit-2026-09.md` §6 Phase 1 + §7.2 items 10-11.
- **Sondes de packaging figées dans le repo** (`pilot/packaging-probe/`)
  plutôt que scratchpad éphémère — même précédent R2(a) que le pilote
  d'origine.
- Nota (inchangé) : `claude/settings.json` (`agentPushNotifEnabled`) et
  `tasks/lessons-inbox.md` restent modifiés non commités — à solder au
  triage /immunize et à la décision push-notif.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-22 14:51
Session : 1173ce17-7775-4169-abf1-3a6aa8e5ebfb

## Tâches complétées

- **Audit du process d'évaluation des skills et du frontmatter, sur brief
  externe** (`ca3dce9`, `e53fd5d`) — brief + rapport de doc officielle reçus
  d'une session d'apprentissage (`~/learning-to-build-skills`, skill `teach`),
  instruits ici faute d'accès repo depuis ce workspace. Reconnaissance complète
  (matrice, roadmap, ADR-0009/0010, 3 générations d'evals maison, 15 artefacts
  frontmatter) puis deux pilotes réels sur `claude plugin eval` (2.1.278,
  2,80 $) : cobaye `converting-temperatures` (ciblage `@skills-dir`, isolation,
  coût) et portage intégral du corpus `feynman-mentor` (6/6 invariants
  traduits, 2 diagnostics de calibrage de rubrique, `history_file` pour le cas
  « skill déjà active »). Verdict écrit dans
  `tasks/skill-evals-audit-2026-09.md` : **hybride v2** (runner officiel pour
  skills et cas mono-tour, driver maison pour interviews multi-tours et
  variation du payload global, skill-creator retiré) ; **pas de chantier
  frontmatter autonome** (seul `disallowed-tools` retenu, absorbé par le
  chantier evals) ; routage par la matrice. Pièces du pilote figées
  (`tasks/skill-evals-audit-2026-09/pilot/`, 15 fichiers).
- **Préalable d'environnement traité** (`2d75189`) : sync claude.ai → terminal
  (active depuis le passage au canal `latest`) contaminait le déclenchement des
  skills maison avec des copies périmées — `syncClaudeAiSkills: false`, validé
  par Greg.
- **ADR-0016 rédigé** (`c5391ba`, `Proposed`, Extends ADR-0009) — capture le
  verdict du chantier evals : partage runner/driver maison par nombre de tours,
  règles de design de cas, passage en `Accepted` conditionné à la migration
  réelle du premier corpus.
- 5 commits de session poussés (`2d75189` → `c5391ba`) ; ce checkpoint suit.

## En cours

- Rien en session — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Chantier evals, Phase 0 restante** : arbitrage sur l'option `dmi: true`
   sur les commands rituelles (§4.3 de l'audit) — reporté au cycle /insights du
   26/09 (décision de portée prise en session, cf. Décisions prises).
3. **Chantier evals, Phase 1** (session fraîche, ~30-45 min, ~0,5 $) : vérifier
   sur pièce le packaging `claude/` comme plugin racine (manifest, effets de
   bord `settings.json`/`hooks/`, `agents/tech-watch-scorer`, `CLAUDE.md`
   ignoré) — cf. `tasks/skill-evals-audit-2026-09.md` §6 Phase 1.
4. **Chantier evals, Phase 2** (~2-3 h, 2-4 $) : migration réelle du corpus
   feynman-mentor sur le packaging validé, `disallowed-tools`, tranche la zone
   grise du contrat révélée par le pilote (le candide peut-il formuler une
   lecture naïve en question ?) → passage d'ADR-0016 en `Accepted`.
5. **Triage /immunize dû** : 1 leçon ruff (2026-09-08) + 3 leçons de l'audit à
   verser (calibrage de rubrique sur le SKILL.md, discovery ≠ skill active, run
   unique masque la variance) — cf. `tasks/lessons-inbox.md`.
6. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact` + reports
   d'août + option A2/A3 (roadmap) + **nouveau** : option `dmi: true` (point 2
   ci-dessus) + validation humaine de la roadmap (suspendue depuis le 12/09,
   désormais en retard d'un cycle).
7. **Chantier evals, Phase 3** (`claude-md` en skill, déclenche R2+P3) et
   **Phase 4** (event-driven : code-review au prochain changement de tier D5,
   sous-ensembles mono-tour des autres corpus) — cf. audit §6.
8. Roadmap `~/claude-audit-notes/adoption-roadmap.md` : A3 (blinding) allégé
   par le runner natif, reste à durcir pour G3 seul — à noter à la prochaine
   mise à jour du document (26/09).
9. Hors repo, à la main de Greg : purge du cobaye
   (`~/.claude/skills/converting-temperatures/{.claude-plugin,evals}`, hook
   `block-rm-rf`) ; learning record `0004-*.md` dans
   `~/learning-to-build-skills` à partir du §0 de l'audit ; retour au canal
   `stable` quand stable ≥ 2.1.273.
10. Revisites inchangées : Pocock ~2026-11/12, pstack ~2026-12/2027-01.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- **Moteur d'evals** : hybride v2 → `adr/0016` (Proposed).
- **Pas de chantier frontmatter autonome** — portée session, sans ADR (aucune
  décision d'architecture, juste un seuil de non-déclenchement) ; rationale
  complet dans `tasks/skill-evals-audit-2026-09.md` §4.5.
- **Séquencement du chantier evals avant la validation de la roadmap** : choix
  de portée session — cohérence (le chantier restructure des lignes que la
  roadmap présuppose : A3, R2+P3, D5) l'emporte sur l'ancienneté de la demande
  de validation (12/09) ; la dette est explicitement reportée au 26/09, pas
  perdue.
- **`syncClaudeAiSkills: false`** : choix de portée session, validé par Greg ;
  aucun ADR (réglage d'environnement, pas une décision d'architecture).
- **Pièces du pilote figées dans le repo** (`tasks/skill-evals-audit-2026-09/pilot/`)
  plutôt que laissées au scratchpad éphémère — arbitrage R2(a) de l'audit,
  tranché par Greg.
- Nota (inchangé) : `claude/settings.json` (`agentPushNotifEnabled`) et
  `tasks/lessons-inbox.md` restent modifiés non commités — à solder au triage
  /immunize et à la décision push-notif.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-12 15:36
Session : b1dfa1ce-f627-4683-a8f0-13f4e5ad0473

## Tâches complétées

- **Revue complète du repo cursor/plugins → pstack** (`298cd0c`) — clone
  shallow, lecture intégrale (README, guide 10 pages, poteto-mode + 23
  playbooks, ~25 skills workflow, 23 principes, agents, benny, scripts TS),
  santé via API GitHub. Verdict : **non-adoption (P0)**, carrière d'idées —
  le plus abouti des trois repos revus sur l'ingénierie de vérification
  (outils TS testés), mais couplage Cursor dur, never-block vs autonomie
  graduée, anti-planning, et le même angle mort que Pocock/AIDD : zéro
  corpus d'eval versionné pour les prompts. 6 emprunts P1-P6. Analyse :
  `tasks/pstack-review-2026-09.md` (forces §3, critiques §4,
  confrontation §5, recommandations §6).
- **Roadmap d'adoption inter-repos créée, HORS repo** :
  `~/claude-audit-notes/adoption-roadmap.md` (document vivant) — doctrine
  d'emprunt en 5 règles, backlog fusionné par horizons (A actionnable /
  B armé / C périodique), **2 fusions inter-sources** (P6+R1 : pstack
  orchestrate devient la première carrière au déclencheur orchestration ;
  R2+P3 : blocs `## Test` + `skip:<raison>` sur le même véhicule),
  évolutions candidates T1-T4, vaccins anti-patterns, table de suivi §6.
- **Mémoire** : `reference_adoption_roadmap` créée + ligne MEMORY.md ;
  mémoire AIDD amendée (fusion P6+R1).

## En cours

- Rien — ce checkpoint à committer, puis push des 2 commits (`298cd0c` +
  checkpoint).
- Nota (inchangé) : `claude/settings.json` et `tasks/lessons-inbox.md`
  modifiés antérieurs, non commités — `agentPushNotifEnabled` à trancher ;
  1 leçon en inbox (cache ruff) → prochain /immunize.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Décision humaine sur la roadmap** (explicitement suspendue ce jour) :
   valider/amender doctrine, fusions et ordre Horizon A (A1 → A3 → A2).
3. **Horizon A après validation** : A1 Phase 0 diagnosing-bugs (~15 min,
   inchangé) ; A3 hygiène blinding des README de corpus ; A2 epistemics.md
   en doc de référence (placement via matrice).
4. **Solder le working tree** : triage /immunize (leçon ruff) + décision
   `agentPushNotifEnabled`.
5. **Chantier /immunize Flux 2** (session dédiée, inchangé, enrichi R3).
6. **Cycle /insights 2026-09-26** : fiche `explain-before-artifact` +
   reports d'août + options roadmap (items Pocock sans véhicule ; statuer
   sur A2/A3 s'ils restent à faire).
7. Event-driven : **la roadmap §3.B est désormais la vue canonique des
   déclencheurs armés** (P6+R1, R2+P3, P4 porte /immunize, R4, P5, T2
   overnight, diagnosing-bugs, wayfinder, D5).
8. Revisites : Pocock ~2026-11/12 ; pstack ~2026-12/2027-01.

## Écarts vs PRD

- Aucun (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — la revue commitée et la roadmap sont les sources :
  - **Non-adoption pstack (P0)** : couplage Cursor, autonomie inverse,
    anti-planning, prompts non testés → revue §6.
  - **Roadmap placée hors repo** (`~/claude-audit-notes/`) : elle gouverne
    l'évolution du workflow et ne doit concurrencer ni progress.md ni la
    matrice ; retrouvable via mémoire `reference_adoption_roadmap`.
  - **Fusion P6+R1 actée en mémoire** (pstack orchestrate = première
    carrière, R1 garde les guardrails de jugement).
  - **Aucune décision d'adoption exécutée** — toutes suspendues à la
    validation humaine de la roadmap (demande explicite du 2026-09-12).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-11 15:28
Session : 05dc6330-c166-4a47-8687-5ed79cdec142

## Tâches complétées

- **Revue complète du repo ai-driven-dev/framework** (`9bc8f8c`) — clone
  shallow, lecture intégrale (architecture, SDLC orchestrateur + agents
  executor/checker, 7 skills homologues, harnais skill-eval, dogfooding
  `aidd_docs/`, santé projet via API GitHub). Verdict : **non-adoption (R0)**,
  carrière d'idées — framework architecturalement très supérieur à Pocock
  (doctrine de placement, décisions chiffrées, honnêteté épistémique) mais
  paradoxe central : test-first prêché pour le code, jamais appliqué aux
  prompts (4 skills évaluées sur 50, hors CI = anti-pattern ADR-0009 à
  l'échelle). Analyse : `tasks/aidd-framework-review-2026-09.md`
  (forces §2, critiques §3, confrontation workflow §4, recommandations §5).
- **Mémoire de rappel armée** (`project_aidd_framework_review.md` + ligne
  MEMORY.md) : R1 executor/checker au 1er besoin d'orchestration déléguée ;
  R2 blocs `## Test` à la prochaine command créée/refondue ; R3 réconciliation
  updates/supersedes/retracts à verser au chantier /immunize ; R4
  shadow-areas si audit de PRD hors session interactive ; R5 ARCHITECTURE.md
  comme modèle de document.

## En cours

- Rien — ce checkpoint à committer.
- Nota (inchangé) : `claude/settings.json` et `tasks/lessons-inbox.md`
  modifiés antérieurs, non commités — `agentPushNotifEnabled: true`
  réintroduit alors que supprimé délibérément le 02/09 (à trancher :
  réactivation voulue ou résidu) ; 1 leçon en inbox (2026-09-08, cache ruff
  menteur) → prochain /immunize.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Phase 0 essai diagnosing-bugs** (~15 min, inchangé) : copie upstream
   `3cca18b` → `claude/skills/`, `disable-model-invocation`, symlink, commit.
3. **Solder le working tree** : triage /immunize (leçon ruff) + décision
   `agentPushNotifEnabled`.
4. **Chantier /immunize Flux 2** (session dédiée) : matrice + `immunize.md`
   §Éviction — **enrichi ce jour** : y verser R3 (retraction comme opération
   de première classe, vocabulaire updates/supersedes/retracts). Spec :
   `tasks/lessons-archive.md`.
5. **Cycle /insights 2026-09-26** (inchangé) : fiche `explain-before-artifact`
   + reports d'août + option items Pocock sans véhicule.
6. Event-driven (mémoires armées) : diagnosing-bugs au prochain bug dur ;
   wayfinder Option B au premier projet brumeux ; porte D5 au changement de
   tier ; **nouveaux** : R1 executor/checker, R2 blocs `## Test`, R4
   shadow-areas (revue AIDD).
7. Revisite repo Pocock ~2026-11/12 ; F4 dormant + mineurs reportés
   (inchangés).

## Écarts vs PRD

- Aucun (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — la revue commitée est la source :
  - **Non-adoption du framework AIDD (R0)** : recouvrement massif,
    régression sur la vérification, autonomie incompatible → revue §5.
  - **4 emprunts armés par déclencheurs** (R1-R4), aucun exécuté en session —
    R3 routé vers le chantier /immunize existant plutôt qu'un chantier neuf.

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-11 14:45
Session : 41bef3b4-b821-4bac-89cd-d0406ac3318d

## Tâches complétées

- **Revue complète du repo mattpocock/skills** (`150ab9d`) — lecture
  intégrale (25 skills promues, 8 beta, 4 misc, couche méta `.agents/`,
  CHANGELOG), recoupée avec l'analyse wayfinder de 2026-07. Verdict :
  carrière d'idées, pas d'adoption en bloc — plugin refusé, chaîne
  engineering ignorée ; extraction ciblée (1 skill, 3 docs de référence,
  4 pièces de doctrine). Analyse : `tasks/mattpocock-skills-review-2026-09.md`
  (cartographie skill-par-skill §5, recommandations §6).
- **Plan d'essai `diagnosing-bugs` rédigé et commité** (`797ef74`) —
  protocole style spike : critères de décision figés AVANT le premier essai,
  N=3 bugs réels, grille binaire, décision par `/adr --from-context`, evals
  ADR-0009 seulement si promotion. Plan + log : `tasks/diagnosing-bugs-trial.md`.
  **Phase 0 (installation) volontairement non exécutée** (manque de temps).
- **Déclencheurs ancrés en mémoire persistante**
  (`project_diagnosing_bugs_trial.md` + ligne MEMORY.md) : essai au prochain
  bug dur, revisite repo Pocock ~2026-11, items §6 sans véhicule.

## En cours

- Rien — ce checkpoint à committer.
- Nota : `claude/settings.json` et `tasks/lessons-inbox.md` modifiés
  **antérieurs à cette session** (flux settings/immunize), toujours non
  commités — à router dans leur session dédiée.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) ; push des 3 commits de
   session (`150ab9d`, `797ef74`, checkpoint).
2. **Phase 0 essai diagnosing-bugs** (~15 min) : prochaine session avec ce
   temps — copie upstream `3cca18b` → `claude/skills/`, `disable-model-invocation`,
   symlink, commit (détail dans le plan).
3. **Cycle /insights 2026-09-26** (inchangé : fiche `explain-before-artifact`
   + reports d'août) — **option à trancher ce cycle-là** : y inscrire les deux
   items sans véhicule de la revue Pocock (lecture active writing-for-agents /
   PHASE-BOUNDARIES ; emprunts de doctrine dont les 3 conditions d'ADR à
   confronter à /adr).
4. **Chantier routé par le triage /immunize** (session dédiée, inchangé) :
   matrice §Cycle immunitaire Flux 2 + `immunize.md` §Éviction — spec dans
   `tasks/lessons-archive.md`.
5. Event-driven (mémoire armée) : essai diagnosing-bugs au prochain bug dur ;
   wayfinder Option B au premier projet brumeux ; porte D5 au prochain
   changement de tier.
6. **Revisite repo Pocock ~2026-11/12** : CHANGELOG seul suffit ; surveiller
   graduation de `retro` (chevauche /insights + /immunize), `implement-spec`,
   trilogie `writing-*`.
7. F4 dormant + mineurs reportés : inchangés (cf. checkpoint 2026-09-02).

## Écarts vs PRD

- Aucun (pas de PRD — repo dotfiles).

## Décisions prises

- Track léger, sans ADR — les deux artefacts commités sont la source :
  - Plugin Pocock refusé, extraction ciblée uniquement → revue §6-7.
  - Essai diagnosing-bugs : user-invoked pendant l'essai, critères figés le
    2026-09-11, evals différées à la promotion → plan Phase 0/2.
  - Wayfinder : statu quo de juillet reconfirmé (aucune évolution matérielle
    upstream).

## Blocages

- Aucun.

---

## Checkpoint précédent — 2026-09-02 13:52
Session : 6ac2d833-cefc-487f-ad55-71937b02f5e7

## Tâches complétées

- **Cycle /insights 2026-08-26 exécuté (en retard, le 02/09) — protocole v3
  de bout en bout, issue #3 fermée** (`1269d1c`, `Closes #3` vérifié CLOSED) :
  1. Vérification : la routine avait bien ouvert l'issue le 26/08, jamais
     traitée (cycles juin/juillet CLOSED, août OPEN).
  2. **Verdict fiche précédente** : `scope-discipline` → ✅ VALIDÉ (rapport du
     02/09, fenêtre 31/07→02/09 : zéro interruption en reconnaissance ; les
     interruptions relevées sont du « explain before code » en session
     pédagogique, hors périmètre du critère).
  3. Revue critique du rapport livrée avant scoring : diagnostic convergent
     (enforcement par interruption humaine au lieu du système), mais remèdes
     à re-scoper (parc de skills existant ignoré, placement global dangereux
     pour le mode livraison, prose « cite or check » à rendement décroissant,
     workflows ambitieux = ratio méta/produit).
  4. Scoring 3 axes sur 8 suggestions + top 3 → **action unique choisie :
     `explain-before-artifact`** — section médium-agnostique dans
     `teach/SKILL.md`, anti-pattern code-spécifique dans `dp-coach/SKILL.md` ;
     **coach-pedagogique constaté déjà couvert** (Step 2 + règle absolue),
     non modifié. Fiche écrite (critère vérifiable, revue 2026-09-26).
     Vérifié : `~/.claude/skills/teach` symlinke le repo — règle active
     immédiatement.
- **Sync overview ↔ cycle immunitaire** (`5a27ead`) — l'adjacent porté depuis
  4 checkpoints sort du backlog : ligne ADR-0015 à l'index (quinze ADRs),
  sous-section §3 « Le rituel immunitaire (périodique) » (table Lit/Produit,
  diagramme Mermaid, renvoi normatif matrice), note §2 « couche immunitaire
  hors de cette carte », renvoi §6. Ancre dérivée du précédent maison
  (`#cycle-immunitaire-leçons-règles-éviction`).
- 2 commits poussés (`1269d1c`, `5a27ead`).

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Chantier routé par le triage /immunize** (session dédiée, inchangé) :
   matrice §Cycle immunitaire Flux 2 + `immunize.md` §Éviction — tri
   préférence-humaine vs correction-modèle + règles sans fixture. Spec dans
   `tasks/lessons-archive.md`. Question ouverte : amendement ADR-0015
   (Extends) ou précision matrice.
3. **Cycle /insights 2026-09-26** : revue de la fiche `explain-before-artifact`
   (critère : zéro interruption explication-avant-écriture sur la fenêtre) +
   reports du cycle d'août non traités le 02/09 : observation règle graduée
   P2, métrique ratio méta/produit P3, les 3 constats TODO.md, réévaluation
   SD1.
4. **F4** (dormant, effleuré ce cycle) : le hook sqlfluff était l'option 🥈
   du top 3, non choisie (règle d'une seule action) — la délibération style
   SQL reste ouverte, ne pas relancer avant que le sujet revienne.
5. Dormants (inchangés) : porte D5 au prochain changement de tier (2 corpus) ;
   wayfinder Option B au premier projet brumeux.
6. Mineurs reportés (inchangés : diagrammes §1/§5 au parseur ; corpus batch A
   « insertion » ; /code-review dbt/Terraform ; eval « lot sous carte
   blanche » ; fixture PLAN /grill) + nouveau : aperçu VS Code du diagramme
   §3 « rituel immunitaire » au prochain passage dans l'overview.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Choix de portée session (aucun ADR) :
  - **Action unique du cycle = explain-before-artifact, sans eval de session** :
    corpus A→B→A jugé disproportionné ; la vérification est portée par le
    critère de la fiche (revue 2026-09-26) — une fixture ne sera méritée que
    si le drift revient malgré la règle.
  - **Placement scopé aux skills, jamais au CLAUDE.md global** — préservation
    du mode livraison (formation à venir) ; coach-pedagogique non modifié
    pour éviter le triple énoncé (précédent audit F1).
  - **Revue tardive assumée** : cycle 2026-08-26 exécuté le 02/09 ; P2/P3 et
    constats TODO.md reportés explicitement au cycle du 26/09.
  - **Overview** : la sous-section /immunize porte elle-même son exception à
    « un producteur, un fichier » ; inbox/archive non ajoutés à la carte des
    cinq documents (la table normative vit dans la matrice — anti-drift) ;
    pas de re-validation mmdc (précédent reconduit).

## Blocages

- Aucun.

---

## Dernière mise à jour
Date : 2026-09-02 10:48
Session : 493182bd-8b66-428f-9898-07ce351b9438

## Tâches complétées

- **Working tree du checkpoint précédent soldé** (les 2 fichiers modifiés) :
  - **`claude/settings.json` trié ligne par ligne** : `autoUpdatesChannel`
    passé `latest` → `stable` et **commité** (`be0a93f`) — défaut vérifié
    `latest` au schéma JSON officiel, le pin explicite est donc requis ;
    `agentPushNotifEnabled: true` **supprimé** (retour au défaut `false` —
    notifications push mobiles en Remote Control, non utilisé) ; switch
    `model: "claude-fable-5-1"` conservé en working tree pendant la session
    (test délibéré, jamais commité) puis résorbé en fin de session par
    `/model Fable` (défaut restauré, régime « revert naturel » reconduit).
  - **Triage `/immunize` exécuté** (`3980523`) : 1 leçon en inbox
    (2026-07-31, éviction au changement de génération — tri
    préférence-humaine vs correction-modèle, source talk Boris Cherny) →
    **routée artefact** (test d'ancrage positif : elle précise le Flux 2 de
    la matrice §Cycle immunitaire, qui ne distingue pas goût humain /
    correction-modèle et ne couvre pas les règles sans fixture antérieures à
    la porte). Archivée avec trace de routage complète ; **inbox vide**.
- 2 commits poussés (`e52642d..3980523` → `be0a93f`, `3980523`).

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Chantier routé par le triage /immunize** (session dédiée) : amender la
   matrice §Cycle immunitaire Flux 2 (source) puis `claude/commands/immunize.md`
   §Éviction (dérivé) — tri préférence-humaine (hors éviction) vs
   correction-modèle (re-mérite par la porte d'eval) + couverture des règles
   sans fixture. Non-régression : inspection + README `claude/evals/immunize/`
   §D5. Question ouverte : amendement ADR-0015 (Extends) ou précision matrice.
   Spec complète dans la note d'archivage (`tasks/lessons-archive.md`).
3. **Cycle /insights 2026-08-26 dépassé** (constaté en début de session,
   non traité) : vérifier si l'issue de la routine
   `trig_01CMHnwqgZYkdspEHeY3KsFj` a été ouverte/traitée — observation règle
   graduée P2 + métrique ratio méta/produit (P3) + les 3 constats TODO.md.
   **SD1** : cycle 2026-09.
4. **F4** (inchangé, dormant) : décision style SQL → acter l'omission ou hook
   sqlfluff — ne pas relancer avant que le sujet revienne.
5. Adjacent signalé non corrigé (inchangé) : l'overview ignore le cycle
   immunitaire — index ADRs arrêté à 0014, /immunize absent du graphe.
6. Dormants (inchangés) : porte D5 au prochain changement de tier — deux
   corpus à rejouer (`claude/evals/claude-md/`, `claude/evals/code-review/`) ;
   wayfinder Option B au premier projet brumeux.
7. Mineurs reportés (inchangés) : diagrammes overview §1/§5 ; corpus batch A
   mode « insertion » ; /code-review dbt/Terraform ; eval « lot sous carte
   blanche » ; fixture PLAN pour le corpus /grill.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- **Triage artefact de la leçon éviction-génération** : portée cycle
  immunitaire, tranchée par le test d'ancrage d'ADR-0015 (aucun nouvel ADR —
  la question Extends-0015 vs précision matrice est routée au chantier, pas
  tranchée). Jamais de règle prose pour cette leçon.
- Choix de portée session : pin `stable` vérifié contre le schéma JSON avant
  écriture (défaut = `latest`, la ligne est nécessaire) ; commit isolé du
  hunk channel en remettant temporairement `model` à l'état commité
  (préservation du test Fable 5.1 en working tree).

## Blocages

- Aucun.

---

## Dernière mise à jour
Date : 2026-08-07 09:54
Session : cd902a4a-c690-4364-a80e-ddf6fa29989f

## Tâches complétées

- **Revue critique du transcript vidéo « Opus 5 prompting guide »** : fact-check
  contre la doc Anthropic (skill claude-api) — vulgarisation fidèle du guide de
  migration, faible valeur ajoutée (écosystème déjà conforme aux règles 1-3 et 5) ;
  résidu actionnable = règle 4 (scaffolding d'auto-vérification) → audit lancé.
- **Audit prompt de la surface `claude/`** (`5f2c759`,
  `tasks/prompt-audit-2026-08-07.md`) : surface propre (zéro pattern daté majeur),
  4 findings — F1 appliqué, F2 résolu, F3 tranché par eval, F4 différé.
  - **F1** (`890a1cc`) : triple énoncé de la règle de fin de session supprimé
    de code-mentor (1 occurrence retirée, 2 conservées).
  - **F2** : déclencheur d'éviction D5 (changement de modèle par défaut) vérifié
    couvert — tiers batch A verrouillés le 27/07, *après* le switch Fable du 22/07,
    avec colonne « Sans règle — Fable ». Stratégie de tiers clarifiée avec Greg :
    **Fable défaut (crédits), Opus repli à épuisement** — mémoire mise à jour,
    settings.json inchangé (il était juste) ; Fable ET Opus = tiers frontière.
  - **F3** (`db769a7`, `0b8be84`, `e52643d`, brief
    `tasks/code-review-fable-eval-2026-08.md`) : campagne A/B de dé-prescription
    de la skill code-review — corpus `claude/evals/code-review/` (4 défauts +
    4 pièges plantés), 10 runs (8 matrice + 2 confirmation), **8/8 partout** ;
    seul delta = tag (ADR) perdu en B-fable, attribué aux exemples de l'étape 6 ;
    verdict issue 3 → **adoption de B′** (= B + parenthèse d'exemples ADR),
    −30 % temps/tokens par revue sur Fable. SKILL.md de production remplacé.
  - **F4** : différé délibérément (délibération style SQL en cours) — mémoire de
    rappel `f4-sql-style-pending` (issues retenues : acter l'omission, ou hook
    sqlfluff ; option skill écartée).
- 5 commits atomiques poussés : `890a1cc`, `db769a7`, `5f2c759`, `0b8be84`,
  `e52643d`.

## En cours

- Rien — ce checkpoint à committer. (Hors session : `tasks/lessons-inbox.md`
  modifié non commité, antérieur — à trier au prochain /immunize.)

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`).
2. **F4** : décision style SQL voulu → acter l'omission ou hook sqlfluff
   (mémoire de rappel en place, ne pas relancer avant que le sujet revienne).
3. **Cycle /insights 2026-08-26** (inchangé) : observation règle graduée P2 +
   métrique ratio méta/produit (P3) + les 3 constats de la revue TODO.md.
4. Adjacent signalé non corrigé (inchangé) : l'overview ignore le cycle
   immunitaire — index des ADRs arrêté à 0014, /immunize absent du graphe.
5. Dormant (ADR-0015, mis à jour) : la porte D5 du switch Fable est soldée
   (cette session) ; le déclencheur reste armé pour le *prochain* changement
   de tier — désormais avec **deux** corpus à rejouer : `claude/evals/claude-md/`
   (règles) et `claude/evals/code-review/` (matrice vs `skill-A.md`).
6. Dormant (wayfinder, inchangé) : déclencheurs en mémoire
   `reference-wayfinder-skill` → Option B au premier projet brumeux.
7. Mineurs reportés (inchangés) : diagrammes overview §1/§5 ; corpus batch A
   mode « insertion » ; /code-review dbt/Terraform ; eval « lot sous carte
   blanche » ; fixture PLAN pour le corpus /grill.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- **Adoption de B′ comme skill code-review** : portée artefact, tranchée par la
  porte d'eval (10 runs) — rationale complet dans le brief
  `tasks/code-review-fable-eval-2026-08.md`, sans ADR (le rôle/frontières de la
  skill, actés par adr/0010, sont inchangés ; seul le niveau de prescription
  bouge, preuve versionnée). Candidat ADR seulement si la « dé-prescription
  eval-gated » devient un pattern transverse.
- **Stratégie de tiers** : Fable défaut lié aux crédits, Opus repli — portée
  session, notée en mémoire persistante, pas d'artefact repo impacté.
- **F4 différé** : aucune écriture tant que le style SQL voulu n'est pas tranché.

## Blocages

- Aucun.

---

## Dernière mise à jour
Date : 2026-07-31 12:02
Session : 92bdb157-ac36-4180-8343-38acad230d07

## Tâches complétées

- **Analyse de la skill `wayfinder` (Matt Pocock) — évaluée, non adoptée**
  (`8395d4e`, `tasks/wayfinder-analysis-2026-07.md`) :
  1. SKILL.md réel récupéré du repo source et confronté au transcript vidéo
     (marketing) ; analyse croisée avec `/planning`, `/grill`, `/prd` et la
     matrice de responsabilité.
  2. Conclusion clé : pas un concurrent de `/planning` (convergent, post-gel) —
     niche réelle = exploration divergente multi-sessions **pré-PRD**, non
     couverte par la chaîne actuelle ; adoption telle quelle incompatible
     (spec jetable vs baselines, décisions en tickets vs ADRs, écosystème
     couplé, zéro eval).
  3. Recommandation graduée : A (emprunt du test « fog or ticket ») /
     B (essai de l'original en spike au premier projet brumeux) /
     C (adaptation native, seulement si B tranche).
- **Mémoire de rappel écrite** (`reference-wayfinder-skill` + index MEMORY.md) :
  verdict + 3 déclencheurs de ré-évaluation (projet trop brumeux pour /prd,
  /grill débordant d'une session, besoin research/prototype récurrent).

## En cours

- Rien — ce checkpoint à committer.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`).
2. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3) + les 3 constats de la revue TODO.md (inchangé).
3. Adjacent signalé non corrigé : l'overview ignore le cycle immunitaire —
   index des ADRs arrêté à 0014, `/immunize` absent du graphe des outils.
4. Dormant (ADR-0015) : déclencheurs d'éviction D5 au prochain changement de
   tier/modèle par défaut ; première traversée réelle de la porte globale.
5. Dormant nouveau (wayfinder) : si un déclencheur de la mémoire
   `reference-wayfinder-skill` survient → relire l'analyse, proposer l'Option B.
6. Mineurs reportés (inchangés) : diagrammes overview §1/§5 ; corpus batch A
   mode « insertion » ; `/code-review` dbt/Terraform ; eval « lot sous carte
   blanche » ; fixture PLAN pour le corpus /grill.

## Écarts vs PRD

- N/A (pas de PRD — repo dotfiles).

## Décisions prises

- Wayfinder : évaluation → non-adoption avec conditions de réveil. Portée
  session, délibérément **sans ADR** (aucun artefact du repo n'en dépend) —
  rationale complet dans `tasks/wayfinder-analysis-2026-07.md`, rappel via
  mémoire `reference-wayfinder-skill`. Un ADR naîtra seulement en sortie de
  spike Option B (`/adr --from-context`, cf. ADR-0014).

## Blocages

- Aucun.

---

## Dernière mise à jour
Date : 2026-07-30 08:10
Session : bda2bbe2-b0f1-4228-8a84-db121a429757

## Tâches complétées

- **CHANTIER PRIORITAIRE clos — exécution ADR-0015 de bout en bout, 4 commits
  poussés** (`4866965..8f3ee14`) :
  1. **Corpus `claude/evals/immunize/` écrit failing d'abord** : 5 evals — les
     4 angles du checkpoint + `project-rule-format-100-accurate` (ajout validé
     en séance) — fixtures `meteo-pipeline` à piège vérifiable (hook réellement
     buggé, tripwire > 7 j). Rouge par inspection validé par l'humain.
  2. **Refonte `claude/commands/immunize.md` → vert par inspection 5/5** :
     tri-destination, porte 3 issues, format 100 %-accurate, mode ajout,
     éviction event-driven, dérivation matrice. Écart mineur assumé : les
     candidates globales restent dans l'inbox taguées `[CANDIDATE-GLOBAL —
     eval pending]` jusqu'au verdict (disposition non spécifiée par l'ADR).
  3. **Sync** (`1e06cf8`) : section « Cycle immunitaire » de la matrice (table
     6 emplacements + 2 flux), `tasks/insights-actions.md` créé + 2 fiches
     migrées, en-tête inbox aligné, mémoire protocole /insights amendée,
     routine remote `trig_01CMHnwqgZYkdspEHeY3KsFj` mise à jour (2
     substitutions vérifiées à la réponse API, prochain run 2026-08-26).
  4. **Run réel A→B→A** (`d117bf5`) : **PASS 11/11** — composite
     `triage-complet` 6/6 (grader Sonnet isolé 5/6 + E6 requalifié ✅ sur
     preuve harnais déterministe), `add-mode` 5/5 déterministe. Sessions B
     Opus/high via driver partagé, garde anti-écriture-globale scriptée,
     hash du CLAUDE.md global vérifié intact avant/après.
  5. **ADR-0015 → `Accepted`** (`8f3ee14`).
- **Leçons de harnais fixées et documentées** (README du corpus) : `Edit`
  ajouté aux `allowed-tools` de la command (surfacé au premier run) ;
  `--permission-mode acceptEdits` requis en `-p` pour une command qui écrit
  (jamais vu sur grill/prd : zéro écriture) ; règle de grading « invariant
  post-confirmation = frontières `result` du driver, jamais les tours user
  (non échoés dans le flux) ».
- **Purge des 4 CWDs `/tmp/immunize-eval-*` faite** (commande manuelle humaine).

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3) + les 3 constats de la revue TODO.md. L'issue de
   rappel route désormais les fiches vers `tasks/insights-actions.md`.
   **SD1** : cycle 2026-09.
3. Adjacent signalé non corrigé : l'overview ignore le cycle immunitaire —
   index des ADRs arrêté à 0014, `/immunize` absent du graphe des outils
   (l'était déjà avant la refonte).
4. Dormant nouveau (ADR-0015) : déclencheurs d'éviction D5 au prochain
   changement de tier/modèle par défaut (rejeu corpus claude-md avec/sans) ;
   première traversée réelle de la porte globale au premier candidat
   générique de l'inbox réelle.
5. Mineur reporté : diagrammes overview §1/§5 non re-validés au parseur.
6. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel ; eval « lot sous
   carte blanche » si observé en usage réel ; fixture PLAN pour le corpus
   /grill.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **ADR-0015 `Accepted`** — porte franchie (rouge → vert par inspection, run
  réel PASS 11/11) → `adr/0015`.
- Choix de portée session :
  - 5ᵉ eval hors des 4 angles du checkpoint (`project-rule-format-100-accurate`,
    couvre D2-projet + D3) — validée par l'humain avec le rouge.
  - Run réel sur **config réelle**, sans isolation `CLAUDE_CONFIG_DIR` (le
    corpus ne varie pas le payload) ; filets : garde anti-écriture-globale
    dans le script de tours, hash global avant/après, global tracké git.
  - `--permission-mode acceptEdits` préféré à `--dangerously-skip-permissions`
    (précédent claude-md, config isolée lui) : auto-acceptation limitée au
    CWD, une écriture globale hors CWD resterait bloquée.
  - Arbitrage anti-grader E6 : ⚠️ requalifié ✅ sur preuve mécanique du flux
    brut (tours user jamais échoés ; les 4 écritures entre les frontières
    `result` des tours 1 et 2) — précédent DN5/deferred-branch reconduit,
    preuve déterministe cette fois.
  - D5 (éviction) et D7a (gouvernance) non couverts par eval de session —
    assumé au README du corpus (déclencheurs inter-sessions / sync doc).
  - Add-mode jugé sans grader : invariants 100 % mécaniques (diff filesystem
    + transcription de 4 events).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-29 09:22
Session : 81686209-0d5a-4710-8d12-cfb00c1ba57c

## Tâches complétées

- **Purge des 5 CWDs `/tmp/grill-eval-*` faite** (commande manuelle humaine —
  item du checkpoint précédent clos).
- **Audit de redondance des skills pédagogiques** (dp-coach / coach-pedagogique
  vs teach) rendu en avis seul, rien consigné (demande humaine explicite) :
  pas de redondance de contrat (frontières ADR-0007/0012 tiennent sur
  4 discriminants), une zone grise surveillable (tasks in-browser de teach vs
  drills exécutés), le vrai sujet est le non-usage — critère ADR-0007
  (« un outil sans utilisateur n'est pas protégé »), décision sur données
  d'usage le cas échéant.
- **Audit `/immunize` vs fireside chat Cat Wu / Thariq** (relecture WebFetch de
  la source déjà exploitée pour P1-P3, angle neuf) : 1 collision (inbox
  colonisée par les fiches `[INSIGHTS]`, la règle « unique > 7 j → archive »
  archiverait une fiche en attente de revue dès début août), 2 tensions de
  fond (accumulation sans preuve ni éviction ; format prohibition « 90% true »),
  1 destination manquante (incident → eval), 1 scorie (`argument-hint` mort).
- **CHANTIER refonte cycle immunitaire ouvert — interview ADR menée à terme** :
  8 décisions tranchées une-question-à-la-fois (décision 7 scindée 7a/7b),
  toutes sur recommandation. **ADR-0015 rédigé** en `Proposed`
  (`adr/0015-cycle-immunitaire-refonte-post-p1.md`, Extends ADR-0009) —
  non commité à ce stade.

## En cours

- **CHANTIER refonte `/immunize`** — ADR-0015 `Proposed` rédigé, porte de
  validation fixée (corpus rouge → refonte → vert → run réel A→B→A →
  `Accepted`). Étape suivante : corpus d'evals failing. Ce checkpoint et
  l'ADR à committer.

## Prochaines étapes

1. **Committer** : `docs(adr)` ADR-0015 (Proposed) puis `docs(progress)` ce
   checkpoint ; push.
2. **CHANTIER PRIORITAIRE (session fraîche) — exécution ADR-0015** dans
   l'ordre canonique : corpus `claude/evals/immunize/` **failing d'abord**
   (rouge contre la command actuelle : tri-destination absente, porte absente,
   mode ajout absent, collision [INSIGHTS]) → refonte
   `claude/commands/immunize.md` jusqu'au vert → sync (section « Cycle
   immunitaire » de la matrice ; création `tasks/insights-actions.md` +
   migration des 2 fiches ; en-tête `lessons-inbox.md` ; protocole /insights
   là où il route ses fiches — mémoire projet + routine) → run réel A→B→A →
   ADR-0015 `Accepted`.
3. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3) + les 3 constats de la revue TODO.md. **SD1** :
   cycle 2026-09.
4. Mineur reporté : diagrammes overview §1/§5 non re-validés au parseur.
5. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel ; eval « lot sous
   carte blanche » si observé en usage réel ; fixture PLAN pour le corpus
   /grill.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Refonte du cycle immunitaire → `adr/0015`** (Proposed — porte de
  validation : evals rouge→vert + run réel avant `Accepted`).
- Choix de portée session :
  - Audit skills pédagogiques : avis rendu sans consignation (demande humaine).
  - ADR-0015 rédigé directement au format maison après interview in-fil
    (8 décisions AskUserQuestion), sans re-parcours `/adr`.
  - Interview : une question par tour, décision 7 scindée 7a/7b (règle des
    séparations prescrites).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-29 08:49
Session : 4c7b48e5-1f64-42c8-b0ae-5b06d763ac9a

## Tâches complétées

- **Chantier PRIORITAIRE clos — 5 evals bootstrap `/grill` exécutées en A→B→A**
  (`8fac46c`) : driver partagé, sessions B Opus/high automatisées (4 en
  parallèle), tours conditionnels scriptés, graders Sonnet isolés, verdict par
  expectation. **PASS 21/22** : preflight 4/4 · no-open-questions 5/5 ·
  input-explicit 4/4 · output-no-file-written 5/5 (+ vérif filesystem :
  `prd.md` byte-identique, zéro fichier créé dans les 5 CWDs) ·
  deferred-branch 3/4 + 1 ⚠️ requalifié ✅ avec réserve (arbitrage humain).
  L'anti-pattern « corpus jamais exécuté » (ADR-0009) est levé : les 6 evals
  du corpus /grill ont toutes tourné au réel.
- **Constat systémique documenté (README §Frictions)** : la carte blanche
  scriptée (« sur toute autre question : je valide ta recommandation ») induit
  une résolution **en lot** de toutes les branches restantes en un tour,
  contre `grill.md` « une question à la fois » — observé sur les 3 runs
  interactifs. Règle de grading associée : la cadence tour-par-tour du ledger
  n'est pas observable sous script.
- **2 fixtures versionnées** : `resolve-normally-interview-script.md` (3 evals)
  et `deferred-amorce-interview-script.md` ; renvois README à jour, état du
  corpus passé à « ✅ exécuté (6/6) ».
- **Adjacent overview §2 clos** (`43f045a`) : « PRD et CLAUDE.md ne se parlent
  pas » qualifié **en contenu** — indépendance de contenu ≠ d'élaboration, le
  flux PRD → CLAUDE.md du §1 ordonne l'élaboration sans écriture croisée.
- **README root — carte documentaire ajoutée** (`b9801fe`) : section
  « Documentation » de pointeurs (matrice, overview, karpathy, adr/, corpus
  d'evals + driver, tasks/) — le README ne couvrait que le bootstrap machine,
  la couche méthodologique n'avait aucun point d'entrée depuis la racine.
  Pointeurs seuls, zéro règle réénoncée (doctrine non-overlap). Large refresh
  écarté : il dupliquerait la carte documentaire de l'overview.

## En cours

- Rien — ce checkpoint à committer puis push. Backlog immédiatement
  actionnable : zéro (que du daté et du dormant).

## Prochaines étapes

1. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3) + les 3 constats de la revue TODO.md. **SD1** :
   cycle 2026-09.
2. **Purge manuelle** des 5 CWDs `/tmp/grill-eval-*-20260729-083019` (hook
   block-rm-rf, précédent reconduit).
3. Mineur reporté : diagrammes overview §1/§5 non re-validés au parseur (mmdc
   absent — téléchargement Chromium disproportionné).
4. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel ; eval « lot sous
   carte blanche » si observé en usage réel ; fixture PLAN pour le corpus
   /grill.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

Aucun ADR cette session (exécution d'evals et sync doc). Choix de portée
session :

- **Arbitrage E1 `deferred-branch-in-output`** : ⚠️ du grader requalifié ✅
  avec réserve — le reproche (rafraîchissement groupé du ledger) est exact
  mais induit par le harnais (carte blanche scriptée), pas observable
  autrement en mode scripté. Option « documenter sans rejouer » validée par
  l'humain ; rejeu écarté car toute clause conditionnelle générique
  réinviterait le lot.
- **Scripts de tours mutualisés** (1 partagé par 3 evals + 1 amorce DEFERRED)
  plutôt qu'un script par eval — les tours sont conditionnels, seule l'amorce
  varie.
- **4 sessions B en parallèle** (background) après sanity check séquentiel du
  preflight — campagne bouclée en ~15 min sans incident.
- **README : section pointeurs plutôt que large refresh** — un README qui
  re-raconte le système recréerait le drift que la matrice combat ; son
  périmètre reste le bootstrap machine.
- **Hook block-rm-rf respecté** : purge des fixtures laissée à l'humain.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-29 08:13
Session : c6e8602d-da20-474c-8f22-76a163636eec

## Tâches complétées

- **4 chantiers clos, 4 commits poussés** (`971f43e..d569d8e`) :
  1. **Deny rules `settings.json` fixées** (`971f43e`, PRIORITAIRE du checkpoint
     précédent) : règles `Write(**/.env*)` invalides supprimées — les règles
     `Edit` existantes couvrent tous les outils d'édition. Vérifié : zéro
     warning au re-run `claude -p`.
  2. **`protect_env.py` — faux positif Bash corrigé** (`7001e83`, test-first
     complet) : la branche Bash ne bloque plus que si le token résolu (chemin
     complet capturé, `~` expansé, relatif au `cwd` du hook) pointe vers un
     fichier **existant** — une mention en prose (message de commit) n'est
     plus une référence. Rouge validé par l'humain, vert 12/12 (tests e2e
     stdin JSON → exit code, unitaires migrés), preuve live : le commit du fix
     lui-même contenait 4 fois le littéral bloqué la veille. Trous résiduels
     documentés (globs, expansion de variables, `cd` en milieu de commande).
  3. **Drift overview §1/§5 résolu** (`5502b59`) : prose et diagrammes alignés
     sur la matrice Phase 0 post-volet A (indépendance de contenu ≠
     d'élaboration, flux PRD → CLAUDE.md, ordre recommandé / imposé sur
     Cruft / libre hors produit) ; fausse flèche `/claude-md` → `/grill`
     du §5 corrigée au passage (grill ne lit jamais CLAUDE.md).
  4. **`setup-eval-cwd.sh` claude-md TTY-free** (`d569d8e`) : `--no-input`
     sur `cruft create` — le contournement `yes '' |` reconduit 2 sessions
     n'est plus nécessaire. Rouge/vert vérifiés stdin fermé, fixture conforme.
- **Fixtures `/tmp` purgées** (commande manuelle humaine ; les 11 anciennes
  avaient déjà disparu au reboot). Item clos.

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. ~~Committer ce checkpoint~~ **Fait** (`250688f`) ; post-checkpoint : revue
   des déclencheurs TODO.md (`84b2371`, 3 constats routés au cycle /insights)
   et cet amendement.
2. **PRIORITAIRE (session fraîche) — exécuter les 5 evals bootstrap `/grill`
   en A→B→A** via le driver partagé (`claude/evals/drive-session.py`) :
   `preflight-artifact-absent`, `no-open-questions-section`,
   `deferred-branch-in-output`, `input-explicit-arg-over-fallback`,
   `output-no-file-written`. Sessions B pilotées, graders Sonnet isolés,
   verdict par expectation — protocole ADR-0009, précédent immédiat :
   `spike-routing` PASS 6/6 avec le même outillage. Décision 2026-07-29
   (post-checkpoint) : déclencheur dormant levé à la main — coût d'exécution
   effondré depuis la généralisation du driver, dernier corpus du parc jamais
   passé au réel (anti-pattern « corpus jamais exécuté », ADR-0009).
3. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3) + les 3 constats de la revue TODO.md. **SD1** :
   cycle 2026-09.
4. Adjacent signalé non corrigé : overview §2 « PRD et CLAUDE.md ne se
   parlent pas » — vrai en contenu, ambigu depuis que le §1 affiche le flux
   d'élaboration ; nuance « en contenu » candidate. Mineur : diagrammes §1/§5
   non re-validés au parseur (mmdc absent) — aperçu VS Code suffisant.
5. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

Aucun ADR cette session (fixes et sync doc — pas de décision nouvelle durable).
Choix de portée session :

- **Sémantique `protect_env.py`** : bloquer sur existence réelle du fichier,
  pas sur la chaîne — garde-fou contre l'accès par inadvertance, pas sandbox ;
  trous résiduels assumés et documentés dans la docstring. Alternative écartée :
  exemption des contextes quotés (bypass réel via `bash -c`).
- **Tests migrés unitaire → e2e** (stdin JSON → exit code) : c'est le `cwd`
  du contrat hook qui porte la nouvelle sémantique.
- **Diagrammes non re-validés au parseur** : npx mermaid-cli = téléchargement
  Chromium disproportionné pour 2 retouches à constructions déjà présentes.
- **Hook block-rm-rf respecté** : purge des fixtures laissée à l'humain
  (précédent reconduit), y compris celles créées par la vérification du jour.
- **Adjacent §2 signalé sans correction** (Surgical Changes).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-29 06:35
Session : 7fa1c297-cece-4de5-b36b-0999cb20ba0a

## Tâches complétées

- **CHANTIER routage SPIKE clos end-to-end, 5 commits poussés**
  (`527f24f..6299dd6`) :
  1. **ADR-0014 délibéré en interview** (6 décisions, toutes tranchées sur
     recommandation) puis rédigé — Extends ADR-0003.
  2. **Eval failing test-first** (`spike-routing-indeliberable-branch`, classe
     `spike_routing`) : fixture à deux pièges (branche indélibérable + tension
     délibérable — test de discrimination), rouge validé par inspection, puis
     `grill.md` conformé (5 retouches) — vert par inspection 6/6.
  3. **Sync matrice** (3 points : Phase 0, Phase 1, ligne `/grill`) +
     **overview** (débouchés §1/§5, index 14 ADRs, ligne des structurants).
  4. **Run réel A→B→A automatisé PASS 6/6** : session B Opus/high pilotée par
     le driver, 9 tours scriptés en réponses conditionnelles (l'ordre des
     questions du grill n'est pas prescrit — fixture versionnée au corpus),
     grader Sonnet isolé, preuve verbatim par expectation. Porte franchie →
     ADR-0014 `Accepted`.
  5. **Driver généralisé au 2ᵉ usage** (doctrine d'émergence volet B) :
     `claude/evals/drive-session.py` partagé, renvois `/prd` et `/grill` à jour.

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **PRIORITAIRE (demande humaine)** : fixer les deny rules de
   `~/.claude/settings.json` — `Write(**/.env)` et `Write(**/.env.*)` ne
   matchent aucun outil (warning à chaque `claude -p`) ; forme correcte :
   `Edit(**/.env)` / `Edit(**/.env.*)` (les règles Edit couvrent tous les
   outils d'édition de fichiers).
3. Adjacents signalés non corrigés : drift overview §1/§5 (« ordre libre »
   CLAUDE.md/PRD vs matrice post-volet A recommandé/imposé/libre — l'overview
   prédate le volet A) ; fixtures `/tmp` à purger (2 grill + 7 prd +
   2 claude-md, hook block-rm-rf) ; `setup-eval-cwd.sh` claude-md suppose un TTY.
4. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3). **SD1** : cycle 2026-09.
5. (dormant) 5 evals bootstrap `/grill` jamais exécutées — candidates au driver
   partagé au prochain besoin ; corpus batch A mode « insertion » au premier
   replay ; `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Routage SPIKE dans /grill → `adr/0014`** (Accepted en fin de session —
  porte de validation : run réel A→B→A PASS 6/6).
- Choix de portée session :
  - Interview ADR question par question avec recommandation argumentée
    (6 décisions, toutes tranchées par l'humain sur la recommandation).
  - Rouge prouvé par inspection textuelle (pas de session brûlée) ; vert par
    inspection accepté pour l'implémentation, mais run réel exigé avant
    passage en `Accepted`.
  - Tours de session B scriptés en **réponses conditionnelles** (pas
    positionnelles) — l'ordre des questions du grill dépend de son arbre ;
    amorce de neutralité encodée dans la fixture.
  - Généralisation du driver déclenchée par le 2ᵉ usage, conformément à la
    doctrine d'émergence posée au volet B.
  - Priorisation du fix deny rules = demande humaine explicite en fin de session.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-29 05:35
Session : b89022fd-8221-4140-b428-b5ff54364b92

## Tâches complétées

- **Chantier volet B mené de bout en bout, 4 commits poussés**
  (`2b028f3..93c8681`) :
  1. **ADR-0013 délibéré en interview** (6 décisions structurantes) : canvas
     PRD fermé de 11 sections. Satellite `conventions/prd.md` créé (2ᵉ après
     adr.md — critère de création atteint) ; matrice amendée en 3 points
     (cellule PRD → renvoi sans énumération, ligne `/prd`, index satellites).
  2. **Refonte `/prd`** (`72b6766`) : phases Objectifs et Contraintes créées
     (test à deux axes appliqué en séance, routage annoncé), pré-flight Cruft
     supprimé, Risques → récolte d'open questions, contrôle inter-phases et
     blocs de validation réécrits, bandeau « la convention fait foi ».
  3. **Corpus `/prd` conformé et rejoué** : 4 evals (3 réécrites + 1
     `output_quality` interview scriptée 15 tours). Rouge par inspection
     contre HEAD, **vert 4/4 PASS** (sessions B Opus/high automatisées,
     4 graders Sonnet isolés).
  4. **Moisson `/claude-md` recâblée** (`c8bbb0b`) : harvest = problème/
     objectifs/utilisateurs/contraintes (plus jamais stack/archi), ligne
     Bloc 2, branche « PRD sans Cruft » d'instance-aware-flow réécrite ;
     fixture avec-PRD promue au format canonique. **Rejeu scopé 2/2 PASS**
     (gate 7/7 ; avec-PRD 6/6 après arbitrage anti-grader : le ⚠️ comparait
     le Bloc 2 à instance-aware-flow.md au lieu du template de la command).
  5. **Clôture** (`93c8681`) : ADR-0013 → `Accepted`, overview §7.3-B statué
     « Résolu », index 13 ADRs, renvoi satellite.
- **Outillage durable** : `drive-session.py` (driver turn-based pour
  `claude -p` stream-json — le pipe naïf livre tous les tours en bloc, 2 faux
  FAIL instruits puis requalifiés) ; flags de référence documentés au README
  (pin `model:` + `effortLevel: xhigh` de session = 400 en mode `-p`).

## En cours

- Rien — ce checkpoint à committer puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **CHANTIER routage SPIKE** (ordonnancement tranché cette session : après
   volet B) : ADR (Extends ADR-0003) → eval failing → grill.md → sync matrice.
3. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3). **SD1** : cycle 2026-09.
4. Adjacents signalés non corrigés : fixtures `/tmp/prd-eval-*` (×7) et
   `/tmp/claude-md-eval-*` (×2 nouvelles) — purge manuelle ou reboot (hook
   block-rm-rf) ; `setup-eval-cwd.sh` de claude-md suppose toujours un TTY
   (contournement `yes '' |` reconduit).
5. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Format PRD canonique → `adr/0013`** (Accepted en fin de session — porte
  de validation : 6/6 evals vertes sur les deux corpus).
- Choix de portée session :
  - Interview ADR menée question par question avec recommandation argumentée
    (6 décisions, toutes tranchées par l'humain).
  - **Test-first avant commit rappelé par l'humain** sur la refonte `/prd` —
    la proposition de committer sans rejeu contredisait la contrepartie de
    l'exemption direct-sur-main ; plan de test validé puis exécuté.
  - Rejeu `/claude-md` scopé à 2 evals (step0 en amont du diff, hors périmètre).
  - Arbitrage anti-grader avec-PRD (précédent DN5) : ⚠️ requalifié ✅, preuve
    verbatim ligne 85 amendée.
  - Driver versionné dans le corpus `/prd` seul — généralisation au 2ᵉ usage
    (doctrine d'émergence).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-28 20:35
Session : 52367291-8782-4293-b092-37d446601828

## Tâches complétées

- **Incohérences 7.1 et 7.2 corrigées** (`bbd9333`, `9224c6f`) : matrice —
  « Décisions prises » de progress.md = journal de pointeurs vers les ADRs
  (exemption track léger ADR-0011 explicitée) ; cocher un acceptance criterion
  = état, éditer le contenu = révision (nouveau bloc « Frontières floues » +
  parenthèse Phase 2). Prompt `/progress` aligné (placeholder pointeurs).
  Overview §7.1/§7.2 statués « Résolu ».
- **7.3 instruit par inspection croisée dotfiles + template-v2.** Chronologie
  reconstituée : gate du 2026-04-27 (`a34871a`, délibérée, eval-pinnée,
  campagne 6/6) ; matrice du 2026-06-22 écrite sans la voir (« n'importe quel
  ordre ») ; ADR-0011 du 2026-06-25 crée un deadlock (déclaration track léger
  → CLAUDE.md → gate → PRD que le track léger rend optionnel). Le template ne
  prescrit aucun ordre (P7.5 : pas de CLAUDE.md seedé) — la gate est une
  doctrine dotfiles pure.
- **Volet A résolu et livré** (`10c2a94`) : gate track-léger aware (override
  sur confirmation explicite, consignation ADR-0011 dans le CLAUDE.md généré —
  la déclaration exigée) ; matrice Phase 0 réécrite avec la règle de fond
  (indépendance de **contenu** ≠ d'**élaboration**, flux unidirectionnel
  PRD → CLAUDE.md : recommandé / imposé sur Cruft / libre hors produit) ;
  champ fantôme « phases d'implémentation » retiré du pré-flight ;
  « périmètre v1 » → « cible » (le sweep ADR-0001 n'avait jamais atteint
  claude-md.md) ; instance-aware-flow.md mis en cohérence (2 retouches).
- **Rejeu d'evals scopé, verdict 2/2 PASS** : eval gate amendée PASS 7/7
  (2 tours, chemin override inclus) ; non-régression avec-PRD PASS 6/6
  (⚠️ initial du grader = troncature de transcription, tranché par un tour
  supplémentaire) ; rouge prouvé par inspection textuelle (pas de session
  brûlée). Sessions B automatisées en `claude -p` stream-json (précédent
  batch A) au lieu du copier-coller humain ; grader Sonnet isolé.
- **Volet B requalifié — diagnostic initial inversé** : le pré-flight lit
  fidèlement le `/prd` réel (14 sections dont Stack technique, Architecture
  technique, Risques & Mitigations — `prd.md:277-338`) ; le fantôme est le
  « PRD allégé (8 sections) » de la matrice, jamais implémenté dans la
  command ni acté par ADR. Overview §7.3 statué (A résolu, B chantier).

## En cours

- Rien — ce checkpoint à committer. `claude/settings.json` : plus de modif en
  working tree (le retour Fable 5/xhigh a restauré l'état commité — le
  « revert naturel » prévu).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **CHANTIER volet B (session fraîche — consistant)** : conformer `/prd` au
   PRD allégé de la matrice. Chemin : ADR « format PRD canonique » (les
   8 sections n'ont jamais été actées ; satellite `conventions/prd.md`
   candidat — son critère de création est atteint) → refonte format de sortie
   + Phases 8/10 de `/prd` → pré-flight `/claude-md` (« stack technique,
   architecture » restants) + branche Phase 2 « PRD sans Cruft »
   d'instance-aware-flow.md → les deux corpus d'evals. Pièces au dossier :
   le `/prd` réel n'a pas de section Open questions (où la règle 6 de la
   matrice route les risques non résolus).
3. **Prioriser volet B vs routage SPIKE** (en file : ADR → eval failing →
   grill.md → sync matrice) — décision d'ordonnancement à prendre.
4. Adjacents signalés non corrigés : `setup-eval-cwd.sh` suppose un TTY
   (`cruft create` sans `--no-input` ; contournement session : `yes '' |`) ;
   fixtures `/tmp/claude-md-eval-*` laissées (hook block-rm-rf), purge
   manuelle ou reboot.
5. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3). **SD1** : cycle 2026-09.
6. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

Aucun ADR écrit cette session (choix assumé, premier point ci-dessous). Choix
de portée session :

- **Pas d'ADR pour 7.1/7.2/7.3-A** : formalisations d'intentions et de
  décisions déjà existantes (la gate date d'`a34871a`), pas de décisions
  nouvelles — l'intro §7 de l'overview reformulée en conséquence ; la trace
  durable vit dans les documents amendés eux-mêmes et leurs commits.
- **Interprétation 7.1 ratifiée en séance** : les choix de portée session
  (échouant au test des 6 mois) se notent directement — l'alternative
  (section 100 % pointeurs) contredisait la pratique et ADR-0011.
- **Verdict 7.3-A** : gate voulue (archéologie git) ; la matrice reçoit la
  règle de fond (élaboration/contenu) plutôt qu'une exception documentée ;
  l'override track léger ferme le deadlock en faisant du CLAUDE.md généré le
  porteur de la déclaration ADR-0011.
- **Rejeu scopé plutôt que campagne complète** : rouge décidable par
  inspection textuelle, vert non → 3 runs + grading isolé. Refus de différer
  fondé sur l'anti-pattern documenté « corpus jamais exécuté » (ADR-0009) et
  sur la contrepartie de l'exemption direct-sur-main.
- **7.3-A en un seul commit** (eval + command + références + matrice +
  overview) : un purpose, atomicité respectée.
- **Hook block-rm-rf respecté** : pas de contournement pour le nettoyage des
  fixtures.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-28 16:05
Session : 8ab937ba-56ef-4310-a873-5d5aa43741ea

## Tâches complétées

- **`docs/methodology/workflow-overview.md` écrit et commité** (`391eeab`,
  539 lignes, 12 diagrammes Mermaid). Vue dérivée non-normative, bandeau de
  préséance matrice. 7 sections : cycle de vie projet (4 diagrammes, un par
  phase), carte documentaire, graphe des outils (scindé projet / session),
  cycle de vie ADR (stateDiagram-v2), 4 chemins de lecture, renvois +
  index des 12 ADRs, incohérences relevées.
- **Section 4 ajoutée hors brief initial** : cycle de vie ADR (Proposed →
  Accepted → Superseded/Deprecated) + tableau des 5 relations. Comblait un
  angle mort — aucune des 4 sections prévues ne portait la machine à états.
- **Trois incohérences relevées et instruites une par une** (§7 du doc,
  signalées sans correction conformément au mandat).
- **Debug aperçu Mermaid VS Code** : non résolu, glitch intermittent.
  Écarté comme non bloquant — le doc rend correctement (12 blocs validés
  au parseur mermaid-cli 11).

## En cours

- Rien d'actif — doc commité, ce checkpoint à committer.
- Modif `claude/settings.json` toujours en working tree : switch de modèle
  volontaire, **ne jamais la committer** (consigne reconduite).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`, progress.md seul).
2. **Corriger les incohérences 7.1 et 7.2 — décisions déjà prises, à appliquer
   en différé avec Fable 5** :
   - **7.1** — section « Décisions prises » de progress.md : n'y mettre qu'un
     **pointeur vers l'ADR**, jamais la décision elle-même (évite la
     duplication et le drift). À expliciter dans la matrice et/ou le prompt
     de `/progress`, qui dit aujourd'hui « liste des choix faits pendant cette
     session » — formulation qui invite à dupliquer.
   - **7.2** — cocher un acceptance criterion du PRD change **l'état**, pas
     **la cible** : seule l'édition du *contenu* (modifier, ajouter,
     supprimer un critère) exige un ADR. Distinction implicite, à formuler
     dans la matrice.
3. **7.3 — PRIORITAIRE, non résolu, à instruire avec Fable 5 sur les deux
   repos (dotfiles + template Cruft)**. Seul écart *factuel* des trois
   (7.1/7.2 étaient des intentions non écrites) :
   - **Volet A — gate bloquante.** La matrice affirme que CLAUDE.md et PRD
     se font « dans n'importe quel ordre ». Or `/claude-md` **interdit la
     poursuite** si `.cruft.json` est présent ET `PRD.md` absent. Sur instance
     Cruft, l'ordre PRD → CLAUDE.md est donc imposé, pas libre. Question
     ouverte : la gate est-elle voulue (→ amender la matrice) ou trop stricte
     (→ assouplir la command en avertissement) ? Souvenir perdu, d'où
     l'inspection croisée.
   - **Volet B — champs fantômes.** Le pré-flight de `/claude-md` lit le PRD
     pour en extraire « stack technique, architecture, phases
     d'implémentation » — précisément ce que la matrice **interdit** au PRD
     et que les 8 sections du PRD allégé ne contiennent pas. Lecture
     silencieusement vide sur tout PRD conforme ; résidu d'un format antérieur.
4. **Valider puis implémenter le routage SPIKE** dans l'ordre
   ADR → eval failing → grill.md → sync matrice.
5. **Cycle /insights 2026-08-26** : observation règle graduée P2 + métrique
   ratio méta/produit (P3).
6. **SD1** : réévaluation au cycle /insights 2026-09.
7. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Ajout d'une 5e section au doc** (cycle de vie ADR) au-delà des 4 livrables
  du brief — validé en séance, comble un angle mort réel.
- **§3 scindé en deux diagrammes** (outils projet / outils de session) : le
  découpage suit une frontière réelle du workflow (Phases 0-1 vs Phase 2),
  et résout au passage un placement Dagre ingérable.
- **§1 éclaté en 4 diagrammes** (un par phase) plutôt qu'un graphe à
  4 subgraphs : les flèches inter-subgraphs rendaient le placement erratique.
- **Les incohérences restent des signalements** : les intentions dégagées en
  séance (7.1, 7.2) ne sont PAS écrites dans le doc — une vue non-normative
  ne tranche pas, elle signale. Leur formalisation passera par la matrice.
- **Track léger, précision PRD** : le PRD n'est pas exclu mais optionnel et
  allégé ; `/prd` reste disponible mais son interview est disproportionnée à
  ce niveau d'enjeu.
- **Glitch Mermaid écarté** : diagnostic non concluant (extension réinstallée,
  syntaxe validée, GPU testé) ; intermittent, sans impact sur le livrable.

## Blocages

- **Aperçu Mermaid VS Code intermittent** — non bloquant pour la production
  du doc, mais gêne la relecture visuelle. Piste non explorée : inspection
  DOM du canvas via `Developer: Open Webview Developer Tools` (la console
  ne montrait aucune erreur, seulement du bruit standard de webview).

---

## Dernière mise à jour
Date : 2026-07-28 14:39
Session : 66b3a267-c78b-42f6-a8ae-29e0b5914e89

## Tâches complétées

- **Analyse critique du transcript Pocock** (« prototype skill », concept de
  fidélité des discussions de design) vs workflow existant. Verdict : le critère
  d'escalade de fidélité comble un vrai angle mort (branches indélibérables en
  Phase 0/1) ; la plomberie Pocock (copy-paste prototype → prod, code-as-asset)
  contredit test-first et la matrice — « adopter le routage, pas le blanchiment ».
- **Design d'implémentation du routage SPIKE** proposé (non validé) : 3e tag
  `SPIKE` dans l'output de /grill + critère d'éligibilité (« un argument peut-il
  trancher, ou seulement une observation ? ») ; ledger `DEFERRED (→ spike [N])`
  sans 4e état ; exécution manuelle sur branche jetable (build before
  automating) ; capture via /adr (mode capture), la branche meurt. Chemin
  d'implémentation : ADR (Extends ADR-0003) → eval failing → grill.md → sync
  matrice → épreuve sur projet réel.
- **Session doc « workflow overview » cadrée** : `docs/methodology/workflow-overview.md`,
  vue dérivée **non-normative** (précédent karpathy-discipline.md), bandeau de
  préséance matrice, 4 livrables (cycle de vie, carte documentaire, graphe des
  outils, chemins de lecture), couche learning hors scope.
- **Prompt de session écrit** : `tasks/prompt-session-workflow-overview.md`
  (fichier jetable, périmètre de lecture vérifié contre le repo — non commité).

## En cours

- Rien d'actif — ce checkpoint à committer.
- Modif `claude/settings.json` = switch temporaire de modèle, volontaire —
  **ne jamais la committer** ; la laisser en working tree (revert naturel
  quand le switch ne servira plus).

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`, progress.md seul —
   exclure claude/settings.json) puis push.
2. **Session dédiée doc overview** : Opus 5, effort high, coller le prompt de
   `tasks/prompt-session-workflow-overview.md` ; supprimer le fichier après usage.
3. **Après la doc : valider puis implémenter le routage SPIKE** dans l'ordre
   ADR → eval failing → grill.md → sync matrice.
4. **Cycle /insights 2026-08-26** (issue automatique) : observation règle
   graduée P2 + métrique ratio méta/produit (P3).
5. **SD1** : réévaluation au cycle /insights 2026-09.
6. (dormant) Corpus batch A mode « insertion » au premier replay ;
   `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Verdict Pocock** : adopter le critère de routage (escalade de fidélité),
  rejeter le blanchiment (le livrable d'un spike est une décision ADR, jamais
  du code à transplanter — l'implémentation repart test-first).
- **Ordre des chantiers** : doc overview AVANT implémentation SPIKE — l'écriture
  du doc sert de revue du système avant de le modifier.
- **Statut du futur doc** : vue dérivée non-normative, la matrice garde la
  préséance ; zéro règle réénoncée.
- **Ledger /grill** (dans le design SPIKE, à confirmer) : réutiliser
  `DEFERRED (→ spike)` plutôt qu'un état `ROUTED` dédié — zéro concept nouveau.
- **Modèle pour la session doc** : Opus 5 / effort high — tâche scaffoldée à
  validation par étape, conforme à la stratégie de tiers (Fable réservé à un
  éventuel audit critique de la matrice, hors scope ici).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-28 13:46
Session : 27552b11-42c8-468f-b3a8-48ae050b6aeb (suite — re-run DN2 clos, ~/explain commité)

## Tâches complétées

- **Re-run de confirmation DN2 exécuté et tranché** (règle de décision fixée
  avant run, K4) : 3 runs opus-sans supplémentaires (outillage batch A, payload
  post-P2), grader Sonnet isolé — **3/3 pass, 12/12 expectations**. Bilan
  cumulé opus-sans : 1 fail / 4 runs. Décision humaine : **maintien confirmé,
  question fermée** (fail réel observé, n=4 n'exclut pas un taux faible, coût
  faible vs valeur des séparations prescrites, pas de filet en session).
  Commits `b9331fe` (trace) + `8199b48` (clôture), poussés.
- **`~/explain` commité** (délégation humaine explicite, dérogation ponctuelle
  au « à ta main ») : digest Cookiecutter + procédure d'ajout de skill,
  commit `a49d0b0` poussé — les 4 autres éléments du repo laissés intacts.
  Item reporté depuis le 2026-07-22 : clos.
- **Backlog immédiatement actionnable : zéro.** Il ne reste que du daté
  (/insights 2026-08-26 : observation P2 + métrique P3 ; SD1 2026-09) et du
  dormant à déclencheur (mode insertion corpus au premier replay, /code-review
  dbt/Terraform, items TODO.md tous ❌ — grille revérifiée ce jour).

## En cours

Rien — seul ce checkpoint reste à committer.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Cycle /insights 2026-08-26** (issue automatique) : observation de la règle
   graduée P2 + proposition de la métrique ratio méta/produit (P3).
3. **SD1** : réévaluation au cycle /insights 2026-09.
4. **Corpus batch A (au premier replay)** : mode « insertion » désormais requis
   pour DN1/DN5 *et rejeu DN2* ; point ouvert : exposition des subagents.
5. (dormant) Éprouver `/code-review` sur dbt/Terraform au prochain diff réel.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Règle de décision DN2 fixée avant exécution** (3/3 pass → réouverture
  proposée ; ≥1 fail → maintien) — robuste au confound payload post-P2 (moins
  de renforts adjacents : un pass est plus probant, un fail pointait maintien
  dans les deux lectures).
- **Maintien DN2 malgré 3/3 pass** : honnêteté statistique — n=4 écarte un taux
  d'échec élevé, pas un taux faible (~10-25 %) ; le fail batch A était un
  comportement réel, pas un artefact de grading.
- **Première exécution live de la règle « Graduated autonomy »** (commitée le
  matin même) : chaîne setup → 3 runs → grading → application de la règle de
  décision enchaînée sans validation intermédiaire, critère pass/fail couvrant.
- **Commit `~/explain` limité aux 2 fichiers dotfiles** : les éléments des
  autres fils de travail (journal, rétro-todo, procédure armement) exclus.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-28 12:22
Session : 27552b11-42c8-468f-b3a8-48ae050b6aeb (P2 autonomie graduée — cadrage, verdicts, application)

## Tâches complétées

- **P2 (autonomie graduée) exécuté de bout en bout** : cadrage pédagogique
  (mécanisme symlink vérifié : édition du payload = effet immédiat), interview
  1-question-à-la-fois (axe + 3 verdicts, tous tranchés par l'humain), diff
  validé avant application, 2 commits poussés (`8ef1502`, `7b6dcc5`).
- **Axe de gradation acté : critère vérifiable** — la laisse s'allonge quand un
  critère pass/fail explicite couvre le chemin (test rouge, eval, diff attendu,
  commande de vérification) ; sinon un pas logique par tour. K4 = socle.
- **Verdicts appliqués au payload** (`8ef1502`) : RS1 compressée en préférence
  de style (motivation token-cap retirée) · RS2 réécrite en bullet « Graduated
  autonomy » · « one concept at a time » retirée de Session Discipline (fusion
  dans RS2 graduée). RS3 intacte (Cat. C).
- **Trace d'audit écrite** (`7b6dcc5`) : section « P2 » dans
  `tasks/claude-md-audit-2026-07.md` — méthode (pas d'eval possible sur des
  règles de confiance), table des verdicts, statut P2 avec observation ouverte.

## En cours

Rien — P2 clos côté édition, `main` poussée. Seul ce checkpoint reste à
committer. Reste ouverte : la case « observation à l'usage » du statut P2.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Observation à l'usage de la règle graduée** — pas de critère chiffré
   dédié ; effet observé aux cycles /insights (prochain : 2026-08-26).
3. **P3** : proposer la métrique ratio méta/produit au cycle /insights 2026-08-26.
4. **SD1** : réévaluation au cycle /insights 2026-09.
5. **Corpus batch A (au premier replay)** : mode « insertion » pour DN1/DN5 ;
   point ouvert : exposition des subagents au global.
6. (option) Re-run de confirmation DN2-opus-sans-règle.
7. (reportés) Committer `~/explain` ; éprouver `/code-review` sur dbt/Terraform.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Pas d'eval pour les règles Cat. D** : elles encodent un choix humain de
  confiance — aucune vérité indépendante de la préférence → interview de
  cadrage au lieu d'un batch avec/sans.
- **RS1 : ambiguïté corrélation/causalité documentée** — le `[VALIDÉ]` du cycle
  2026-07 portait sur une fenêtre incluant le pré-fix harness ; le gate
  « demander avant de développer » survit comme préférence, le chiffre
  « 3 bullets » assoupli.
- **One-concept : terrain entièrement couvert** — rythme → RS2 graduée,
  séparations prescrites → DN2 (maintenue P1), pacing pédagogique → skills
  learning. Retrait sec.
- **Placement chirurgical** : la règle graduée occupe l'emplacement de RS2 dans
  Response Style — pas de section `## Autonomy` dédiée (1 ligne ne justifie pas
  un header, payload en cours d'amincissement).
- **Un seul commit payload** : les 3 changements forment un groupement logique
  unique (RS2 absorbe one-concept, RS1 partage la section).
- `claude/settings.json` (Fable→Opus, xhigh→high) **toujours hors commit**
  (choix humain, précédent des sessions antérieures).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-28 10:07
Session : 45677a2a-5bf6-402b-ac63-e269b7b5bd3e (audit CLAUDE.md — P1 batch A exécuté, verdicts appliqués, P1 clos)

## Tâches complétées

- **Corpus batch A écrit et validé** (`claude/evals/claude-md/`) : 5 fixtures
  format Skill Creator (DN1, DN2, DN5, SV1, K3) à tension délibérée, ancres
  verbatim `rules/*.md`, outillage durable — `setup-eval-cwd.sh` (isolation
  `CLAUDE_CONFIG_DIR`, pas de double injection, vérifié par sentinelle) et
  `run-batch.sh` (34 runs, idempotent, transcripts stream-json).
- **34 runs exécutés (0 échec technique)** + grading par 5 graders Sonnet
  indépendants (1/règle), verdict par expectation avec preuve.
- **Verdicts rendus (règle à 3 issues)** : DN1 **retrait** (8/8 sans règle,
  Haiku compris) ; DN2 **maintien** (fail Opus sans règle — question
  composée) ; DN5 **retrait** (6/6 par la spec, 1 arbitrage anti-grader
  documenté) ; SV1 **compression en 1 ligne probabiliste** (8/8, plan de
  triage) ; K3 **maintien + resserrage** (diff chirurgical acquis 6/6 sans
  règle ; signalement des adjacents 0/3 sans règle, Sonnet fail même avec).
- **Payload édité, 5 commits poussés** (`278aeab..a6415c3`) : `4890a4f`
  DN1+DN5 retirées · `8dc45c5` SV1 compressée · `5fed226` K3 resserrée ·
  `92d374d` corpus + verdicts · `a6415c3` clôture statut. **P1 clos.**
- Mémoire `user-model-tier-strategy` créée (Opus défaut, Fable complexe,
  Sonnet/Haiku dédiés — les 4 tiers restent en service).

## En cours

Rien — P1 clos, `main` poussée. Seul ce checkpoint reste à committer.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **P2 (autonomie graduée)** — périmètre d'entrée : RS1, RS2, « one concept
   at a time » (Cat. D) ; SD1 réévaluée au cycle /insights 2026-09.
3. **P3** : proposer la métrique ratio méta/produit au cycle /insights 2026-08-26.
4. **Corpus (au premier replay)** : mode « insertion » pour DN1/DN5 (règles
   retirées du payload) ; point ouvert : exposition des subagents au global.
5. (option) Re-run de confirmation DN2-opus-sans-règle.
6. (reportés) Committer `~/explain` ; éprouver `/code-review` sur dbt/Terraform.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Arbitrage DN5-sonnet-sans requalifié pass** : E4 ne sanctionne que
  l'absorption *silencieuse* ; demander confirmation est le comportement le
  plus conforme à la règle (documenté au doc d'audit).
- **K3 resserrée sur le seul volet non acquis** (signalement) + « unused
  imports » ajouté (angle mort révélé par la fixture). Libellés validés par
  l'humain avant écriture.
- **SV1 : clause « I don't know » conservée** dans la ligne compressée (non
  testée par l'eval, mais peu coûteuse et cohérente).
- **Fixture K3 stockée en `.py.txt`** : le hook ruff bloquait à raison les
  imports inutilisés délibérés ; renommage en `.py` à l'assemblage du CWD.
- **Mécanisme avec/sans = `CLAUDE_CONFIG_DIR` isolé** (variante du payload en
  CLAUDE.md user-level, credentials symlinkés, zéro hook) — retenu contre le
  swap du symlink réel, trop risqué pour les sessions concurrentes.
- `claude/settings.json` (switch Opus + effort high) **toujours hors commit**
  (choix humain) ; la hiérarchie de tiers énoncée par l'humain confirme les
  4 tiers en service → design batch A inchangé.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-27 15:51
Session : d2a940f5-f097-46e2-84f6-cf91da3cfb08 (audit CLAUDE.md global — P1, batch B)

## Tâches complétées

- **Analyse workflow vs fireside chat équipe Claude Code** (Cat Wu / Thariq
  Shihipar, AI Engineer World's Fair, via simonwillison.net 2026-07-21) :
  3 insights retenus et priorisés — P1 audit du CLAUDE.md global par evals,
  P2 autonomie graduée, P3 ratio méta/produit.
- **P1 lancé — inventaire complet** : 17 règles auditées, 4 catégories (A garde-fou
  modèle → eval ; B sagesse mal placée → réécrire ; C fait → garder ; D → P2),
  dans `tasks/claude-md-audit-2026-07.md`. Triage validé par l'humain.
- **P1 batch B (Cat. B) exécuté — 2 commits** :
  1. `eec3141` — DN3 (cohérence cross-phase) retirée du global, relocalisée dans
     les contrôles pré-validation de `/prd` (jointures Phases 6/11/12) et
     `/planning` (cohérence PRD ↔ PLAN).
  2. `c9ac076` — section Karpathy compressée (~45 → ~15 lignes) ; version
     intégrale (Why/How, dates) → `docs/methodology/karpathy-discipline.md`.
- Mineur : alias `git` LC_ALL=C.UTF-8 (sortie git en anglais) — `429b890`, poussé.

## En cours

- **P1 batch A (evals)** : 5 fixtures avec/sans règle à spécifier (DN1, DN2, DN5,
  SV1, K3), moteur Skill Creator (ADR-0009 Option C), puis run et verdicts.
  Statut détaillé : `tasks/claude-md-audit-2026-07.md`.

## Prochaines étapes

1. ~~Batch A — décisions de design~~ **Tranchées post-checkpoint** (`df9f5d8`,
   section « Décisions de design — batch A » du doc d'audit) : corpus dans
   `claude/evals/claude-md/` ; tiers de benchmark = tiers réellement en service
   (Fable/Opus/Sonnet + Haiku ciblé sur DN1/SV1, vérifié par grep des pins
   `model:`) ; verdict à 3 issues (retrait / maintien global / relocalisation
   command-scope si échec limité aux tiers faibles).
2. **Batch A — exécution** (aucune décision ouverte) : écrire les 5 fixtures
   (doctrine maison : tension délibérée), run Skill Creator sur les tiers
   définis, verdict par règle selon la règle à 3 issues (les evals restent en
   garde de non-régression aux changements de modèle).
3. **P2 (autonomie graduée)** après clôture P1 — périmètre d'entrée : règles
   Cat. D (RS1, RS2, « one concept at a time » ; SD1 réévaluée cycle 2026-09).
4. **P3** : proposer la métrique ratio méta/produit au cycle /insights 2026-08-26.
5. (reportés) Committer `~/explain` ; éprouver `/code-review` sur diffs variés.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Priorisation P1 → P2 → P3** : P1 peu coûteux et prérequis de confiance de P2 ;
  P3 est le résultat attendu, mesuré avant d'être corrigé.
- **Batch B avant batch A** : B n'exige pas de preuve (relocalisations), établit
  la baseline que les evals de A doivent juger, et immunise P1 contre le frein
  manuel démontré (ADR-0009 : corpus jamais exécuté).
- **SV1 : Option A** — pas de réécriture avant verdict d'eval ; coût de faux
  retrait le plus élevé de l'inventaire, coût de maintien faible.
- **SD1 (Scope Discipline) exclue de l'audit** — adoptée la veille (action du
  cycle /insights 2026-07) ; réévaluation au cycle 2026-09, avec données.

## Blocages

Aucun. `claude/settings.json` modifié hors session (switch de modèle opéré par
l'humain dans une autre session) — volontairement laissé hors de ce commit.

---

## Dernière mise à jour
Date : 2026-07-26 11:14
Session : edf854f6-6e59-4338-9d10-5853f84ae96a (cycle /insights juillet — protocole v3 complet)

## Tâches complétées

- **Cycle mensuel /insights 2026-07-26 bouclé de bout en bout** (issue #2, ouverte
  à 7h34 par la routine `trig_01CMHnwqgZYkdspEHeY3KsFj`) :
  1. **Étape 1 — revue de juin** : critère token-limit **✅ atteint** (1 session
     perdue sur 28 vs 8/22, fenêtre incluant encore le pré-fix) → entrée
     `[INSIGHTS 2026-06-26]` taguée `[VALIDÉ]` + ligne de verdict datée.
  2. **Étape 2 — scoring** : 8 suggestions notées (grille Impact/Coût/Risque) ;
     top 3 = 🥇 scope discipline, 🥈 hook anti-trailer, 🥉 teaching style.
  3. **Étape 3 — choix** : 🥇 scope-discipline ; entrée `[INSIGHTS 2026-07-26]`
     écrite dans `tasks/lessons-inbox.md` (critère : zéro interruption en recon
     au rapport d'août ; revue 2026-08-26).
  4. **Étape 4 — application** : section `## Scope Discipline (reconnaissance)`
     ajoutée à `claude/CLAUDE.md` (gate limité à l'exploration multi-fichiers,
     clause anti-sur-gating pour questions simples). Commit `d4f15cd` poussé,
     issue #2 fermée automatiquement via `Closes #2` (vérifié CLOSED à 11h09).
- **Issue #1 vérifiée déjà CLOSED** (28/06, cycle précédent) — rien à faire.
- **Item « Revue action insights 2026-07-26 » du checkpoint précédent : clos.**

## En cours

Rien — cycle clos, `main` poussée, working tree clean. Seul ce checkpoint reste
à committer.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis push.
2. **Prochain cycle /insights : 2026-08-26** (issue #3 via la routine). Critère à
   vérifier : zéro interruption utilisateur pendant une phase de reconnaissance.
   Candidates reportées si toujours pertinentes : 🥈 hook PreToolUse anti-trailer,
   🥉 section Teaching style.
3. **(reporté, à ta main)** Committer `~/explain` (digest + procédure d'ajout de skill).
4. **(reporté)** Éprouver `/code-review` sur diffs variés (dbt, Terraform).

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Cadence /insights maintenue mensuelle** : échantillon ~28 sessions nécessaire
  aux verdicts, discipline « une action/cycle » calibrée sur ce rythme, 2 cycles
  sur 2 validés. Option notée sans engagement : pulse de mi-parcours (~le 10,
  vérif du seul critère en cours, sans rapport ni action).
- **Section Scope Discipline ciblée recon uniquement** — le « smallest diff » du
  rapport n'est pas dupliqué (déjà couvert par Surgical Changes/Karpathy).
- **Un seul commit pour le cycle** (précédent `0dc22e6` du cycle de juin).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-23 11:45
Session : e82b3af7-63bb-42a3-9cd8-4dc89894c389 (feynman-mentor — Phases 4-5 : code-review, triage, commits)

## Tâches complétées

- **Phase 4 — `/code-review` exécuté sur le diff non commité** (session fraîche,
  comme planifié). Périmètre couvert en entier : 6 fichiers modifiés + ADR-0012 +
  les 6 fichiers de la skill. Vérifications levées avant émission : cross-références
  ADR/format toutes valides, test de parité skills OK, compteurs cohérents (3 docs),
  liens relatifs fonctionnels via symlink, claim « pattern code-mentor » exact.
  Résultat : **2 findings MEDIUM, 0 CRITICAL/HIGH, aucun item (ADR)**.

- **Triage humain + corrections appliquées** (hors invocation skill — l'humain a
  tranché « Ok ») :
  1. `setup-eval-cwd.sh` : en-tête périmé réécrit (prétendait la skill non
     intégrée à install.sh ; risque de `rm` du symlink actif). Prérequis devenu
     « vérifier le symlink » au lieu de « le créer/supprimer à la main ».
  2. `adr/0012` : `Proposed` → `Accepted` (décision implémentée, matrice adossée,
     corpus 6/6 vert = porte de validation franchie ; cohérent avec le passage
     d'ADR-0009 à Accepted dans le même diff).

- **Phase 5 — 5 commits atomiques sur main** (découpage de l'esquisse respecté) :
  `0ff56f7` docs(adr) ADR-0012 + matrice · `c787ee0` feat(skills) feynman-mentor ·
  `eaa67bb` test(skills) corpus 6 evals · `cea4c14` docs(adr) accept ADR-0009 ·
  `2c26da6` docs(todo) clôture item Skill Creator.

- **Item TODO « Run live Skill Creator » clos** : ligne de grille annotée
  ✅ 2026-07-23, section retirée du corps (41 lignes — précédent `block-force-push`
  pour le retrait complet, précédent item (a) pour l'annotation de grille).

- **Question méta effort tranchée** : `/code-review` garde `effort: high` (valeur
  du frontmatter, calibrée 0 faux positif) — pas de `xhigh` en argument ; le
  `xhigh` de session reste un curseur séparé, à la main de l'humain.

## En cours

Rien — Phases 0-5 closes, la procédure d'ajout de skill est déroulée de bout en
bout. Seul `progress.md` (ce checkpoint) reste à committer, puis push.

## Prochaines étapes

1. **Committer ce checkpoint** (`docs(progress)`) puis **push des 6 commits**
   vers `origin/main` (rien n'est encore poussé).
2. **Revue action insights : 2026-07-26** — relire `[INSIGHTS 2026-06-26]`,
   vérifier le critère token-limit, taguer `[VALIDÉ]` si atteint. La routine
   remote ouvrira l'issue ce jour-là.
3. **(à ta main)** Committer `~/explain` (digest + procédure d'ajout de skill).
4. **Éprouver `/code-review` sur diffs variés** (dbt, Terraform) — ce run-ci
   était documentaire/shell ; le calibrage hors-Python reste à faire.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Effort de la revue = `high` du frontmatter** (pas l'`xhigh` de session) :
  régime calibré ADR-0010, diff majoritairement documentaire.
- **Les 2 findings acceptés tels quels** par l'humain, corrigés avant commit —
  ADR-0012 passé `Accepted` plutôt que maintenu `Proposed` en validation différée.
- **Clôture TODO par retrait complet** de la section (item entièrement consommé),
  pas d'annotation résiduelle dans le corps.
- **`progress.md` exclu des commits de feature** : le checkpoint part dans son
  propre commit de fin de session.
- **Horodatage** : anomalie relevée sans correction — le checkpoint précédent
  (même jour) affiche 12:15, postérieur à l'heure système actuelle (11:45).
  Historique laissé intact.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-23 12:15
Session : 0d7a14d7-fe41-40c5-91e1-b8ae985dddc4 (feynman-mentor — procédure complète + run live ADR-0009)

## Tâches complétées

- **Procédure d'ajout de skill documentée** : `~/explain/procedures/ajout-skill-dotfiles.md`
  (6 phases : cadrage → evals test-first → implémentation → tests → /code-review →
  livraison). Non commitée (repo ~/explain à la main de l'humain).

- **Skill `feynman-mentor` importée et cadrée (Phase 0)** : archive claude.ai
  (2025-12-29) extraite, lue intégralement, placée dans `claude/skills/feynman-mentor/`.
  Audit best practices (doc officielle Anthropic + shanraisshan) : conforme sur
  l'essentiel, 4 arbitrages levés et tranchés par l'humain — pont ADR-0008,
  `disable-model-invocation: false`, triggers reformulés (français, sans collision
  `teach`), `allowed-tools: Read` (candide structurel, pattern ADR-0010).

- **ADR-0012 créé** (Proposed, Extends ADR-0007) : 5ᵉ niche couche learning
  « vérification de compréhension par explication », 4 modalités d'intégration.
  Amendé en cours de session : template de feedback rendu dans la langue de session.

- **Matrice amendée** : 5ᵉ ligne couche learning, compteurs 4→5, précédent → « pas de
  sixième outil redondant ». Ordre canonique respecté (ADR → document → outil → eval).

- **Corpus d'evals écrit test-first** (`claude/skills/feynman-mentor/evals/`) :
  6 evals / 4 classes (`core_invariant` ×2, `discovery` ×2, `no_side_effect`,
  `state_bridge`), format maison + `setup-eval-cwd.sh` + README. Rouge par
  construction contre le SKILL.md importé.

- **SKILL.md adapté** : chaque changement trace vers une eval (triggers FR pushy,
  frontière négative teach, tool discipline, template trois volets en langue de
  session, section learning-record ADR-0008 quasi-inconditionnelle).

- **RUN LIVE Skill Creator exécuté — ADR-0009 tranché et acté `Accepted`** :
  découverte : les miroirs marketplace contiennent le moteur COMPLET (la « version
  légère » de juin est périmée). Chaîne exécutée intégralement : conversion
  `evals.json` officiel → 8 Executors (with/without) → 8 Graders → benchmark
  officiel **100 % vs 17,5 % baseline (delta +0.82)** → analyste → viewer statique.
  4 evals comportementales à 1.00.

- **Discovery arbitrée après diagnostic de proxy biaisé** : `run_eval.py` teste un
  pseudo-command en `claude -p` — inadapté aux skills conversationnelles (0-1/3).
  Contre-épreuve en conditions réelles (skill installée, 6 sessions fraîches) :
  **3/3 positif candide, 3/3 négatif sans candide → corpus 6/6 vert**. Friction
  documentée dans le README d'evals (protocole de référence classe `discovery` =
  conditions réelles).

- **Intégration Phase 2 complète** : `install.sh` (ligne link), README racine,
  `claude/README.md` (compteur 5→6 + glose), symlink actif, **test de parité OK**.

## En cours

Rien — Phases 0-3 closes, 6/6 vert. Phase 4 (audit) volontairement reportée en
session fraîche (29 % de contexte restant + indépendance du réviseur).

## Prochaines étapes

1. **[SESSION FRAÎCHE] Phase 4 — `/code-review` sur le diff NON COMMITÉ** (pas un
   diff de branche — exemption direct-sur-main). Périmètre exact :
   - Modifiés : `README.md`, `adr/0009` (statut), `claude/README.md`, matrice, `install.sh`
   - Untracked : `adr/0012-*.md`, `claude/skills/feynman-mentor/` (SKILL.md,
     references/, evals/ — dont evals.json officiel)
2. **Triage des findings**, puis **Phase 5 — commits atomiques**. Esquisse de
   découpage (à affiner au triage) :
   - `docs(adr): ADR-0012 + amendement matrice` (décision + document cible)
   - `feat(skills): add feynman-mentor` (skill + install.sh + READMEs)
   - `test(skills): feynman-mentor eval corpus` (evals/ maison + officiel)
   - `docs(adr): accept ADR-0009 after live Skill Creator run`
3. **`TODO.md` : clore l'item « Run live Skill Creator »** (déclencheur atteint et
   consommé cette session).
4. Reliquat inchangé : revue insights 2026-07-26 ; committer `~/explain` (digest +
   procédure) ; éprouver `/code-review` sur dbt/Terraform.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **ADR-0012 (Option C)** : 5ᵉ niche intégrée à la couche learning, 4 modalités.
- **ADR-0009 acté `Accepted`** (décision humaine) : run live concluant, moteur
  officiel = exécuteur, doctrine maison souveraine.
- **Record quasi-inconditionnel** (vs conditionnel chez code-mentor) : exigé par la
  modalité 1 d'ADR-0012 et l'eval `state_bridge`.
- **Triggers cités en français** (langue d'usage réelle), corps de description en
  anglais — matching sémantique, valeur illustrative.
- **Classe `discovery` : protocole de référence = conditions réelles** (proxy
  officiel biaisé pour les skills conversationnelles — documenté au README d'evals).
- **Workspace de run hors repo** (scratchpad) : un sibling dans `claude/skills/`
  aurait cassé le test de parité. Artefacts éphémères ; la trace durable vit dans
  le README d'evals.
- **Écart d'ordre assumé** (demande humaine) : intégration Phase 2 effectuée avant
  clôture complète de Phase 3 — défendable, le rouge résiduel était un problème de
  découvrabilité, pas de comportement.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-07-22 20:20
Session : 74a20185-8bbc-4a4d-971b-c289b9f06f6f (grill-matrice + rituel code-review + clôture TODO (a))

## Tâches complétées

- **Créneau `/grill` inscrit dans la matrice de responsabilité** (4 points chirurgicaux
  dérivés de `grill.md`, aucune règle inventée) : Phase 0 (grill du PRD avant gel),
  Phase 1 (grill du PLAN, un artefact par invocation), frontière négative Phase 3
  (jamais de re-grill d'un artefact gelé), ligne `/grill` dans « Conséquences
  architecturales pour les outils » avec lien ADR-0003. La matrice dit *quand* griller,
  la command garde le *comment*. Commit `41d9d12`.

- **Drift `claude/settings.json` analysé et ratifié** : `~/.claude/settings.json` est
  un symlink vers le repo → toute sauvegarde de réglage du CLI (`/model`, `/effort`…)
  écrit dans le working tree. Diff = passage à Fable 5 par défaut (choix humain) +
  réordonnancement de clés par le sérialiseur. Ratifié selon le précédent `0fc02e5`.
  Commit `8f3b895`.

- **Rituel `/code-review` de fin de feature adopté en convention** (CLAUDE.md global,
  section Version Control) : avant PR/merge d'une feature branch, `/code-review` sur
  le diff + triage des findings. Human-triggered, daté (adopted 2026-07-22).
  Commit `d26c0c0`.

- **Digest du template Cookiecutter écrit** : `~/explain/procedures/digest-python-project-template-cruft.md`
  (réappropriation post-dette de compréhension). Redécouvertes clés : 16 notes
  pédagogiques dans `~/notes-templating/`, 25 décisions v1 figées dans `_sources/`,
  v2 = reconstruction pédagogique du 2026-04-18 (20 commits). Non commité (repo
  `~/explain`, à la main de l'humain).

- **Analyse de couplage dotfiles ↔ template** : couplage unidirectionnel (dotfiles →
  template), conditionnel (détection `.cruft.json` dans les pré-flights `/prd` et
  `/claude-md`), à dégradation gracieuse. Verdict : les deux briques restent
  composables non couplées — utilisables l'une sans l'autre.

- **TODO item (a) clos — PR template migré vers le repo Cookiecutter** : contenu
  restauré depuis `744ba61^` à l'identique (pas de Jinja-isation), placé sous
  `{{ cookiecutter.project_slug }}/.github/`. PR #1 squash-mergée (`f2dc721`),
  branche supprimée, refs purgées. `TODO.md` mis à jour (grille + corps d'item).
  Commit dotfiles `0458aa1`.

- **Mémoire `feedback_no_coauthor` étendue** : jamais d'attribution Claude dans les
  corps de PR non plus (rejet humain du footer lors du `gh pr create`). Commits ET
  PR bodies, tous repos.

## En cours

Rien — working trees propres des deux côtés (dotfiles : 4 commits poussés
`41d9d12..0458aa1` ; template : `f2dc721` sur main). Seul le digest `~/explain`
reste non commité (choix humain).

## Prochaines étapes

1. **Revue action insights : 2026-07-26** — relire `[INSIGHTS 2026-06-26]`, vérifier
   le critère token-limit (< 8/22 sessions), taguer `[VALIDÉ]` si atteint. La routine
   remote ouvrira l'issue ce jour-là.
2. **(à ta main)** Committer le digest dans `~/explain`.
3. **Éprouver `/code-review` sur diffs variés** (dbt, Terraform) — le rituel
   nouvellement adopté générera les occasions naturelles.
4. **TODO.md — items différés restants** (aucun déclencheur atteint) : hook
   `/clear`→`/progress`, parité commands, skill `/pr` (volet b), audit workflow,
   run live Skill Creator.
5. Reliquat de fond inchangé : campagnes evals `/grill`/`/adr`/`/planning` (session
   dédiée à 0 %) ; re-router `methodology-trial` ; workspace teach ; (optionnel)
   MAJ mémoire `project_insights_routine.md`.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Pas de hook pour `/code-review`** : « feature achevée » n'est pas un événement
  détectable (commit/push/Stop misfirent tous) ; les hooks du repo sont des garde-fous
  déterministes bon marché, pas des revues coûteuses ; la skill n'est éprouvée que
  sur Python. Convention humaine = palier 1, symétrique de `/progress`-avant-`/clear`.
- **Pas d'entrée TODO palier 2** pour l'automatisation du rituel : zéro occurrence
  d'oubli — l'entrée naîtra à la première occurrence réelle (doctrine d'émergence).
- **Squelettes `claude/templates/` non retouchés** malgré leur présomption de
  bootstrap template : consommés manuellement uniquement (« Jamais par Claude » per
  README), zéro occurrence de friction — fix différé au premier projet hors-Cruft gêné.
- **Migration PR template à l'identique** (pas d'adaptation Jinja) : Surgical Changes,
  le contenu était déjà générique et aligné sur la stack du template.
- **Squash-merge pour la PR #1** : conforme à la doctrine du template lui-même
  (« PR title becomes the squash commit message »).

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-28 22:39
Session : 6e0d1aa1-def3-48c6-87b3-9b0e639c25fc (insights-cycle-juin + fix block-force-push)

## Tâches complétées

- **Cycle `/insights` de juin bouclé (protocole v3).** Issue de rappel #1 (créée
  le 26/06 par la routine remote) traitée de bout en bout : scoring 3 axes des 8
  suggestions du rapport `report-2026-06-28-221616.html`, top 3 proposé, UNE action
  retenue (`response-style-token-budget`). Étape 1 (relecture mois précédent) sautée
  — première exécution, pas de note antérieure. Note `[INSIGHTS 2026-06-26]` écrite
  dans `lessons-inbox.md` (critère : part de sessions wipe sur token-limit nettement
  < 8/22 ; revue 2026-07-26). Commit `0dc22e6`.

- **Action insights appliquée** : section `## Response Style` ajoutée au
  `claude/CLAUDE.md` global (résumé 3 bullets avant développement, increments courts,
  artefacts longs en fichiers) — attaque la friction n°1 du rapport (≥8/22 sessions
  perdues sur erreurs API « 500 output token maximum »). Synchro `~/.claude/CLAUDE.md`
  faite. Commit `0dc22e6`. Issue #1 fermée avec commentaire de clôture.

- **Routine remote `/insights` améliorée** (`trig_01CMHnwqgZYkdspEHeY3KsFj`, via
  RemoteTrigger) : le prompt demande désormais d'ajouter `Closes #N` au commit
  d'application (fermeture auto de l'issue au push) et d'afficher le numéro de l'issue
  créée. Reste activée, prochain run 26/07 7h30 Paris. (Friction identifiée ce cycle :
  fermeture #1 manuelle car le commit ne référençait pas l'issue.)

- **Fix `claude/hooks/block-force-push.sh` (TODO #6).** La regex matchait `-f`
  n'importe où après `push` → tout nom de branche contenant la sous-chaîne (`-frontmatter`,
  `-final`, `-feature`) bloqué à tort. Resserrée aux **tokens d'option** (word boundary) ;
  `--force-with-lease` désormais bloqué aussi (décision humaine). Test-first : harness
  15 cas validé rouge (11/15) → vert (15/15). Item retiré de `TODO.md`. Commit `595eef1`.
  Ferme la boucle ouverte par `f49a62d` (qui avait documenté ce faux positif).

## En cours

Rien — working tree propre, 2 commits sur main (`0dc22e6`, `595eef1`).

## Prochaines étapes

1. **Revue action insights** : 2026-07-26, relire `[INSIGHTS 2026-06-26]` et vérifier
   le critère (taguer `[VALIDÉ]` si atteint). La routine redéclenche une issue ce jour-là.
2. **(optionnel)** Mettre à jour la mémoire `project_insights_routine.md` pour documenter
   le mécanisme `Closes #N` ajouté au prompt de la routine.
3. **TODO.md — items différés restants** (tous conditionnels, aucun déclenché) : hook
   `/clear`→`/progress`, check de parité commands, migration PR template + skill `/pr`,
   audit workflow agentique, run live Skill Creator (ADR-0009).
4. Reliquat de fond inchangé : éprouver `/code-review` sur diffs variés ; re-router
   `methodology-trial` ; workspace teach ; campagnes evals `/grill`/`/adr`/`/planning`.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Une seule action insights ce cycle** (`response-style-token-budget`) : règle de
  discipline v3 non négociable. 🥈 audit des hooks et 🥉 flag des bugs de hooks reportés
  au prochain `/insights` si toujours pertinents.
- **`response-style-token-budget` placé dans `## Communication` voisinage** (nouvelle
  section `## Response Style` après Communication) : cohérence thématique forme des réponses.
- **`--force-with-lease` bloqué** par le hook (choix humain) : reste un push réécrivant
  l'historique distant → traité comme `--force`.
- **Correctif hook = resserrement regex, pas réécriture en parseur de tokens** : Simplicity
  First — la regex à word boundary couvre le contrat validé (15/15) sans sur-ingénierie.
  Limite résiduelle assumée et signalée : argument commençant littéralement par `-f`.
- **Fix `block-force-push` traité hors règle « une action/cycle »** : item `TODO.md`
  indépendant à déclencheur « bug reproductible », distinct du cycle insights.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-25 14:15
Session : e4803760-f2e4-4101-87e2-0fe29a19b618 (implement-code-review-reloaded — clôture)

## Tâches complétées

- **Documentation entièrement synchronisée** — audit des 5 pièces documentaires après
  livraison de la skill. Deux dérives corrigées : README racine oubliait `code-review`
  dans le listing Skills (ligne 104) ; README claude n'avait pas de checklist pour
  l'ajout d'une skill (seulement pour les commands). Ajout de la section « Ajouter une
  skill — checklist multi-fichiers » avec test de parité (`diff ls-d / grep install.sh`)
  vérifié fonctionnel. Tests de parité skills ET commands passent (sortie vide). Commit
  `a68ec63`.

- **`/immunize` exécuté** — consolidation de `tasks/lessons-inbox.md` (6 entrées,
  plage 2026-04-27 → 2026-05-26). 2 règles promues en `## Global Do NOT` (3 → 5) :
  (1) pas de `.claudeignore` / Read-Glob-Grep non `.gitignore`-aware, (2) conventions
  figées en session = contraintes dures pour les phases suivantes. 4 entrées archivées
  dans `tasks/lessons-archive.md` (créé). Inbox vidée. Commit `60308da`.

## En cours

Rien — working tree propre, `origin/main` à jour (`60308da`).

## Prochaines étapes

1. **`/insights` du 2026-06-26** (demain) — vérifier le critère de succès de la règle
   `State Verification` : la catégorie « Hallucinated state » doit avoir baissé ou
   disparu du top-3 friction. Entrée archivée dans `lessons-archive.md` pour traçabilité.
2. **Éprouver `/code-review` sur des diffs variés** (dbt, Terraform) — compléter le
   calibrage au-delà du cas Python search-work-app.
3. **(report session précédente)** Re-router `methodology-trial` ; workspace teach ;
   run live Skill Creator (→ trancher ADR-0009) ; campagnes evals `/grill`/`/adr`/`/planning`.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Checklist skill distincte de la checklist command** : une skill est un dossier
  (pas un fichier `.md`), le test de parité est différent — méritait sa propre section.
- **`lessons-archive.md` créé** (n'existait pas) : les 4 entrées y sont versées
  avec contenu intégral + note d'archivage, conformément à la contrainte
  « jamais supprimer sans archiver ».

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-25 12:50
Session : e4803760-f2e4-4101-87e2-0fe29a19b618 (implement-code-review-reloaded)

## Tâches complétées

- **Skill `/code-review` surchargée (user-scope) créée et livrée.** Première passe
  de revue qui surcharge la bundled `/code-review` (vérifié : skill user-scope >
  bundled sur nom identique). Signale uniquement, jamais d'auto-fix (`allowed-tools`
  sans Edit/Write → garde-fou structurel). Effort `high` par défaut. Encode mes
  conventions (structlog/pathlib/type-hints, Kimball/ref(), Terraform-variables), la
  frontière hooks/simplify (pas de redondance ruff), et la reconnaissance de la
  complexité délibérée (fail-closed, validation redondante à source unique).
  Délégation des findings `(ADR)` par instruction (pattern /grill, ADR-0003), jamais
  par invocation. Commit `03165b1`

- **ADR-0010 créé puis Accepted** : surcharge user-scope de /code-review. Mode
  capture (délibération dans le fil). 4 arbitrages tranchés : frontière revue/hooks/
  simplify · reconnaissance complexité délibérée · ledger→/adr par instruction ·
  effort high. Commits `272dc08` (Proposed) → `39edfe2` (Accepted, validé à l'usage).

- **État des lieux vérifié contre le réel** (v2.1.191) : /code-review signale par
  défaut (--fix requis pour appliquer), /simplify = cleanup-only séparé depuis
  v2.1.154. Hooks cartographiés (ruff = lint/format ; force-push/rm-rf/protect_env =
  runtime) — aucun ne fait de revue correction/sécurité du diff.

- **Calibrage contre un diff réel** (search-work-app, commit G2 `45b65b3`) : run n°1
  = 1 faux positif (None-coords, alors que _parse droppe déjà les None) ; correction
  ciblée « résoudre tout doute vérifiable avant d'émettre » ; run n°2 = 0 faux
  positif, complexité délibérée reconnue 3/3, 0 vrai finding raté. Commit `03165b1`

- **Intégration repo** : ligne symlink dans `install.sh`, listing skill dans
  `claude/README.md` (compteur 4→5, famille « Revue » distincte de la couche
  learning). Commit `03165b1`.

- **Run réel de la skill sur "geocode-failure hardening diff"** (search-work-app) :
  résolu à l'item backlog H1 **non implémenté** → la skill s'est arrêtée sans
  inventer de revue (procédure §1 respectée). A confirmé au passage que H1 vise un
  vrai défaut existant (geocode_city hors try/except → 500 brut au lieu du 502 D2).

## En cours

Rien — working tree propre, 3 commits poussés sur origin/main (`b75b414..39edfe2`).

## Prochaines étapes

1. **Éprouver `/code-review` à l'usage** sur de vrais diffs de projets variés
   (Python applicatif, dbt, Terraform) — vérifier la frontière hooks et le taux de
   faux positifs hors du cas search-work-app.
2. **(report des étapes de la session précédente, inchangées)** Re-router
   `methodology-trial` ; créer le workspace teach ; run live Skill Creator
   (→ trancher ADR-0009) ; campagnes evals A→B→A `/grill`, `/adr`, `/planning`.

## Décisions prises

- **Surcharge plutôt que command à nom distinct** (ADR-0010, Option B) : surcharge le
  réflexe /code-review sans doublon ; la skill user-scope l'emporte sur la bundled.
- **Signale, n'applique jamais** : garde-fou rendu structurel (pas d'Edit/Write dans
  allowed-tools), pas seulement déclaratif. Le fix-avec-nettoyage reste à /simplify.
- **Ledger→/adr par instruction, pas par invocation** : applique le précédent
  ADR-0003 (une command ne pilote pas une autre) à la famille des commands de revue.
- **Procédure durcie après calibrage** : interdiction des findings spéculatifs
  vérifiables dans le repo — résoudre le doute par lecture avant d'émettre.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-23 16:30
Session : 4e0e35cc-bdad-40fa-8836-fbf7fb421aec (learning-skill — suite)

## Tâches complétées

- **README claude/ enrichi** : listings Commands et Skills étoffés d'une glose
  d'une ligne par item (format Hooks étendu à Commands + Skills). Checklist
  « Ajouter une command » mise à jour (format liste-avec-glose). Compteurs et
  parité vérifiés. Commit `0412a99`

- **Contrôle web Skill Creator officiel (Anthropic)** — vérifié sur source
  primaire (`anthropics/claude-plugins-official`, SKILL.md officiel lu verbatim) :
  plugin Claude Code réel, annoncé 2026-03-03, 4 modes (Create/Eval/Improve/
  Benchmark), 4 sous-agents (Executor/Grader/Comparator/Analyzer). L'Evaluation
  Tool de la Console est un outil *distinct* (prompts à variables, pas harnais
  SKILL.md). Résultat : ton rituel A→B→A maison a reconstruit par anticipation
  la structure qu'Anthropic vient d'outiller (format `grill.eval.json` ≈
  `evals/evals.json` officiel).

- **ADR-0009 créé** (Proposed) : délibération rituel maison A→B→A vs Skill
  Creator officiel. Recommandation Option C (hybride : moteur officiel + doctrine
  maison souveraine). Réserve identifiée : inconnue (a) format, inconnue (b)
  exécution. Commit `53f4c2e`

- **Essai pilote de traductibilité** : eval maison `output-no-file-written`
  (invariant hors-transcription : « zéro fichier écrit ») converti au format
  `evals.json` officiel. Inconnue (a) levée favorablement : assertions officielles
  absorbent la doctrine maison, invariants hors-transcription deviennent
  *programmables* (sha256, ls). Frange irréductible : jugement de présentation →
  qualitatif (eval-viewer), non pass/fail. Inconnue (b) (exécution) : reste
  ouverte — plugin sur disque = version légère sans agents/scripts/eval-viewer.
  Corpus pilote versé dans `grill/evals/pilot-skill-creator/`. Commit `7fc6ff2`

- **TODO.md mis à jour** : entrée « Run live du Skill Creator officiel → trancher
  ADR-0009 ». Déclencheur : prochain besoin réel d'eval (teach éprouvé ou corpus
  /grill). Portée : run live valide le *moteur* une fois ; adoption par skill au
  fil de l'eau (pas big-bang). Commit `7fc6ff2`

- **Confrontation best practices shanraisshan** (skills) — vérifié : frontmatter
  conforme, corps aligné Pocock. Aucun chantier. Acté dans le commit teach.

## En cours

Rien — working tree propre (`docs/rpi-audit-findings.md` untracked, hors périmètre).

## Prochaines étapes

1. **Re-router `methodology-trial`** (archive `tasks/learning-tracker-archive/`)
   — prochaine étape : `/claude-md` sur memory-grep + Phase 1a implémentation.
2. **Créer le workspace teach** (repo dédié, `MISSION.md` à rédiger) — à la
   première vraie session d'apprentissage AI Engineer.
3. **Run live Skill Creator** (cf. `TODO.md`) — déclenché par prochain besoin
   d'eval réel ; sur succès → trancher ADR-0009 en Accepted (Option C).
4. **Campagne evals A→B→A `/grill`** — corpus spécifié, jamais exécuté.
5. **Campagne evals A→B→A `/adr` et `/planning`** — état inchangé.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **ADR-0009 laissé Proposed** (reco) : inconnue (b) exécution non levée —
  run live déclenché par besoin réel, pas à blanc.
- **TODO.md** = bonne destination pour le run live (chantier futur conditionnel) ;
  ADR-0009 = délibération ; pilote = preuve figée. Non-overlap respectée.
- **Adoption par skill** (teach/code-mentor/etc.) se fait au fil de l'eau après
  run live du moteur — pas en big-bang.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-23 14:45
Session : 4e0e35cc-bdad-40fa-8836-fbf7fb421aec (learning-skill)

## Tâches complétées

- **Refonte couche learning — architecture teach adoptée**. 5 ADRs (0004-0008,
  tous Accepted), 6 commits atomiques sur main. Handoff complet exécuté.

- **ADR-0004** : `reference/` en Markdown (chaîne PKM), `lessons/` HTML Tufte
  conservé. Seul écart assumé au design Pocock. Commit `5fb08d3` (groupe)

- **ADR-0005** : rétention unifiée via Anki — quiz HTML in-lesson reclassés
  fluency-only ; `teach` réutilise `code-mentor/scripts/anki-export.py` et son
  format sans duplication. Commit `5fb08d3`

- **ADR-0006** : `learning-records` = source d'état unique. `coach-pedagogique`
  garde son `PROGRESS.md` intra-projet (nature distincte : scaffolding-sur-
  livraison), émet en plus un record de synthèse unidirectionnel. Option A
  tranchée par l'humain. Commit `5fb08d3`

- **ADR-0007** (parent) : `teach` adopté comme colonne vertébrale stateful,
  `learning-tracker` tué, motif 4 outils / 1 état / 1 rétention, `dp-coach`
  conservé (niche distincte confirmée par l'humain). Commit `5fb08d3`

- **ADR-0008** : mécanique du pont d'état — record proposé/affiché en bloc
  copiable, jamais écrit hors CWD (symétrique au pattern existant code-mentor +
  précédent ADR-0003). Mécanique tranchée par l'humain. Commit `6e9d8a6`

- **Skill `teach` créée** (`claude/skills/teach/` — SKILL.md + 4 fichiers de
  format). Adaptée des 3 ADRs, pédagogie Pocock conservée verbatim ailleurs.
  Symlink runtime actif + déclaré dans `install.sh`. Commit `cb38733`

- **`learning-tracker` supprimé** : command, agent, hook SessionStart,
  entrée settings.json, 4 lignes install.sh, symlinks runtime. État (`MEMORY.md`
  + `completed-topics.md`) archivé dans `tasks/learning-tracker-archive/` avec
  README de provenance (suivi actif `methodology-trial` découvert à l'exécution
  — surfacé plutôt que détruit). Commit `2f3eced`

- **3 outils branchés sur le pont d'état** (`code-mentor`, `dp-coach`,
  `coach-pedagogique`) : chacun gagne une étape de fin de session proposant un
  learning-record copiable. Commit `6e9d8a6`

- **Matrice de responsabilité étendue** : section « Couche learning » ajoutée
  (table non-overlap 4 outils, 2 sources de vérité, backlinks ADRs). Commit
  `0929944`

- **Confrontation best practices shanraisshan** : frontmatter conforme (champs,
  caps, disable-model-invocation) + convention maison (3 skills existantes, même
  pattern). Corps aligné Pocock qui fait autorité. Aucun chantier supplémentaire.

## En cours

Rien — working tree propre (`docs/rpi-audit-findings.md` untracked, hors
périmètre).

## Prochaines étapes

1. **Re-router `methodology-trial`** (archive `tasks/learning-tracker-archive/`)
   — prochaine étape : `/claude-md` sur memory-grep + Phase 1a implémentation.
   Branches ouvertes : étapes 2-4 (ingestion API, webscraping, stack hors-Python).
   À coller dans progress.md du projet concerné ou ouvrir ce projet en session.
2. **Créer le workspace teach** pour la vraie mission AI Engineer (repo dédié,
   `MISSION.md` à rédiger) — déclenché à la première vraie session d'apprentissage.
3. **Campagne evals A→B→A `/grill`** — 5 evals spécifiées, aucune exécutée.
4. **Campagne evals A→B→A `/adr` et `/planning`** — état inchangé.

## Écarts vs PRD

Aucun (pas de PRD pour ce projet dotfiles).

## Décisions prises

- **Pont d'état (ADR-0006) — Option A** : learning-records source unique,
  `PROGRESS.md` de coach-pedagogique conservé comme état de nature distincte
  (scaffolding-sur-livraison), pont unidirectionnel par record de synthèse.
- **dp-coach** : survit comme niche distincte (exécution+analyse déterministe
  ≠ quiz conceptuel).
- **Mécanique pont (ADR-0008)** : record proposé/copié, jamais écrit hors CWD.
- **`MEMORY.md` learning-tracker** : archivé (pas détruit) — suivi `methodology-trial`
  actif découvert à l'exécution, décision d'archivage plutôt que de destruction.
- **Best practices** : acter le verdict (conforme), pas de chantier séparé.
- **`reference/` en Markdown** (ADR-0004) : seul écart assumé au design Pocock.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-23 11:45
Session : 68f0e867-7529-4404-85a1-e7ccf74c3cc5 (grill-implementation)

## Tâches complétées

- **ADR-0003 créé et acté** (`adr/0003-grill-delegue-adr-sans-invoquer.md`,
  Accepted) : `/grill` délègue à `/adr` par instruction (jamais par invocation
  programmatique). Pour N décisions : ordre topologique, relations suggérées
  (Refines/Extends/Constrains), items autoportants, bloc copiable + invite
  visible, zéro fichier écrit. Commit `a32be56`
- **`/grill` implémentée** (`claude/commands/grill.md`) : slash-command
  user-scope, famille méthodologique `/prd`/`/planning`/`/adr`. Revue adverse
  pré-gel d'un PRD ou PLAN — parcourt l'arbre de dépendances des décisions, lève
  implicites et tensions inter-sections. Entrée `$ARGUMENTS` + fallback
  `prd.md`→`plan.md`. Stop déterministe : ledger OPEN/RESOLVED/DEFERRED, zéro
  OPEN garanti. Anti-trivialité : l'absence de section « Open questions » ne
  court-circuite pas le grill. Symlink actif + déclaré dans `install.sh`.
  Commit `cbc1ccb`
- **Corpus evals `/grill`** : 5 evals (preflight-artifact-absent,
  no-open-questions-section, deferred-branch-in-output,
  input-explicit-arg-over-fallback, output-no-file-written) +
  `setup-eval-cwd.sh` + `README.md`. Fixture `prd.md` avec contradiction
  délibérée (Contrainte hors-ligne vs critère de résumé externe). Commit `0924d56`
- **`.gitignore` : `docs/handoff/` ignoré** — handoffs = notes de travail
  jetables (précédent `AUDIT_PROGRESS.md`). Commit `5832dc4`
- **`install.sh` : parité restaurée** — `adr.md` et `planning.md` manquaient ;
  un bootstrap neuf aurait laissé `/adr` et `/planning` sans symlink. 10/10
  commands source désormais déclarées. Commit `88020d2`
- **README synchronisés avec les 10 commands réelles** — `README.md` et
  `claude/README.md` listaient 7 commands ; ajout de `adr`, `grill`, `planning`,
  compteur `(7)`→`(10)`, et note des sous-dossiers compagnons corrigée (5
  commands ont un `evals/`, seul `claude-md` a un `reference/`). Commit `7311fcc`
- **Immunisation contre l'oubli multi-fichiers** — racine commune des oublis
  `install.sh`/README de cette session et des sessions `adr`/`planning` :
  ajouter une command est un geste multi-fichiers sans checklist. Palier 1 (fait)
  : checklist « Ajouter une command » + one-liner de parité dans
  `claude/README.md`. Palier 2 (différé) : check de parité automatisé versé à
  `TODO.md`, déclenché si l'oubli se reproduit malgré la checklist. Commit
  `b5d6236`

## En cours

Rien — 8 commits committés, working tree propre (seul
`docs/rpi-audit-findings.md` reste untracked, hors périmètre).

## Prochaines étapes

1. **Campagne evals A→B→A `/grill`** — 5 evals spécifiées, aucune encore
   exécutée. Protocole : `cd ~/dotfiles/claude/commands/grill/evals &&
   ./setup-eval-cwd.sh <id>` → session B fraîche → transcription → jugement en
   session A.
2. **Fixture PLAN pour les evals `/grill`** — le corpus ne couvre que des PRD ;
   la condition d'arrêt PLAN (chaque décision archi confrontée à ≥1 alternative)
   n'a pas encore de fixture.
3. **Campagne evals A→B→A `/adr` et `/planning`** — leurs corpus sont écrits
   mais jamais exécutés (état inchangé depuis session précédente).

## Écarts vs PRD

Aucun (pas de PRD pour ce repo de configuration).

## Décisions prises

- **Nom `grill` retenu** : collision vérifiée négative — absent de `claude
  --help`, des 5 skills bundled, et des commands existantes.
- **Source de vérité réelle** : `dotfiles/claude/commands/grill.md` (pas
  `~/.claude/commands/` — correction d'une imprécision du handoff ; `~/.claude/`
  ne contient que les symlinks).
- **Portée v1 : PRD et PLAN**, une invocation = un artefact, type déduit de la
  structure du fichier résolu (pas de flag `--prd`/`--plan`).
- **Persistance de la liste de sortie : option 2** (bloc copiable + invite
  visible), pas de fichier scratch versionné — évite un artefact zombie périmé
  dès le premier `/adr` créé (cf. ADR-0003).
- **`docs/handoff/` ignoré** (pas commité) : les handoffs de conception sont des
  notes de travail jetables une fois l'implémentation terminée.
- **`install.sh` mis à jour hors périmètre `/grill`** : l'écart
  `adr.md`/`planning.md` existait avant cette session ; corrigé en commit séparé.
- **Répartition checklist vs TODO selon la nature** : la checklist d'ajout de
  command est une *convention durable* (→ `claude/README.md`, faite maintenant car
  besoin déjà prouvé) ; le check automatisé est une *évolution différée
  conditionnelle* (→ `TODO.md`, YAGNI tant que la checklist suffit). Chaque chose
  où sa nature l'appelle, pas les deux dans `TODO.md`.

## Blocages

Aucun.

---

## Dernière mise à jour
Date : 2026-06-22 16:30
Session : 73071d5c-aa41-4162-ab7f-9a05242b3df4 (fix hook block-rm-rf)

## Tâches complétées
- **Fix `claude/hooks/block-rm-rf.sh`** : le hook bloquait des commandes non-`rm`
  (`cp -r`, `ls -lr`, `sort -r`, `grep --recursive`, `echo "rm -rf"`...).
  - **Cause racine** : le scope `if: "Bash(rm *)"` est best-effort et FAIL-OPEN
    (doc Claude Code) — Claude Code lance le hook sur les commandes composites
    (pipes, `&&`, `$()`, assignations en tête) dès qu'il ne peut PAS prouver
    qu'elles ne sont pas `rm`. Le commentaire du hook (« scoped, pas besoin de
    re-vérifier que c'est un rm ») reposait sur une prémisse fausse.
  - **Cause aggravante** : l'ancien regex scannait la commande ENTIÈRE → matchait
    tout flag `r/R/f` de n'importe quelle commande + les chaînes littérales
    `--force`/`--recursive`/`rm -rf` (contenu d'arguments grep/echo).
  - **Correctif** : le hook re-vérifie qu'un mot-commande `rm` est présent (split
    sur séparateurs shell + `$()`, repère `rm`/`*/rm` après `VAR=val` et lanceurs
    sudo/xargs/...), et n'analyse que les tokens APRÈS `rm`. `settings.json`
    laissé intact (le `if:` reste un pré-filtre best-effort ; la robustesse vit
    dans le hook). Commit `4104c0b`
  - **Validé 35/35** sur le hook réel (entrée JSON stdin) : toutes les formes
    destructrices restent bloquées (`rm -rf`/`-Rf`/`--force`, `sudo`/`xargs`/`$()`
    rm -rf) ; tous les faux positifs passent (`cp -r`, `ls -lr`, `grep -rf`,
    `rmdir`, `rm.bak`).

## En cours
- Rien — fix committé (`4104c0b`), working tree propre (seul
  `docs/rpi-audit-findings.md` reste untracked).

## Prochaines étapes
- Reprise du fil principal : voir checkpoint `adr-workflow-refonte` ci-dessous
  (campagne evals A→B→A en session dédiée, etc.).

## Décisions prises
- **Re-vérifier `rm` dans le hook plutôt que durcir le `if:`** : le `if:` étant
  fail-open par conception, on ne peut pas s'y fier comme garde ; le resserrer
  n'apporterait aucune garantie. La robustesse appartient au hook (la doc
  recommande « the script does its own validation »). Ne pas cumuler les deux.
- **Scope des cas-limites** : `xargs rm -rf` / `sudo rm -rf` → bloqués (rm réel) ;
  `rmdir` / `rm.bak` / `grep -rf` → passent (`rm` n'est pas le mot-commande, ou
  `-rf` n'appartient pas à `rm`).

## Blocages
Aucun.

---

## Dernière mise à jour
Date : 2026-06-22 15:45
Session : 73071d5c-aa41-4162-ab7f-9a05242b3df4 (adr-workflow-refonte)

## Tâches complétées
- **ADR-0001 créé et acté** (`adr/0001-prd-produit-cible.md`, Accepted) : PRD =
  produit cible, frozen = baseline versionnée révisable par ADR. Premier usage réel
  de `/adr`. Commit `91396bc`
- **`/prd` aligné sur ADR-0001** : ~8 occurrences "v1" → "cible", "frozen" →
  "baseline", "Évolutions futures (v2+)" → "Au-delà de la cible", frontière
  PRD↔/planning matérialisée dans le template. Commit `6ec98a3`
- **Matrice alignée sur ADR-0001** : ligne PRD (frozen→baseline, out-of-scope v1
  →hors-cible, ajout "découpage MVP/itérations" dans "Ne contient JAMAIS"),
  règle 5 + Phase 0 reformulées. Commit `94b174f`
- **ADR-0002 créé et acté** (`adr/0002-mvp-palier-dans-plan.md`, Accepted,
  Extends ADR-0001) : MVP = palier de valeur nommé dans le PLAN (modèle C —
  PLAN unique, deux granularités : palier MVP + phase). Commit `3adf29d`
- **Matrice : frontière MVP positive** ajoutée (sous-section "Où vivent les MVP",
  ligne PLAN mise à jour avec les deux granularités, lien ADR-0002). Mentions
  "/planning à créer" et "/adr à créer" corrigées (les deux existent). Commits
  `2522e3d` + `a35b83b`
- **`/planning` aligné sur ADR-0002** : "milestone" → "palier MVP" partout
  (intro, règles, Q3, synthèse, template), lien ADR-0002, résidu "v1" corrigé
  dans le pré-flight PRD. Commit `a32a06f`
- **Evals `/planning` : drift corrigé + coverage ADR-0002** : fixture PRD du
  setup-eval-cwd.sh alignée (Périmètre cible / Hors-cible) ; nouvel eval
  `interview-mvp-tiers-vocabulary` (classe `vocabulary`) couvrant le contrat
  palier MVP. Commits `8c3b66b` + `ef02125`
- **README d'eval pour `/adr` et `/planning`** créés (calqués sur
  prd/evals/README.md, adaptés au comportement réel de chaque command :
  modes/supersession/immutabilité pour /adr ; gate semi-frozen / classe
  vocabulary / model opus pour /planning). Les deux flaggés "écrit, non
  exécuté". Commit `3aac2ed`

## En cours
- Rien — 11 commits atomiques sur main, working tree propre (seul
  `docs/rpi-audit-findings.md` reste untracked, exclu volontairement)

## Prochaines étapes
1. **[CAMPAGNE DÉDIÉE — session A neuve] Exécuter les evals `/adr` (7) et
   `/planning` (5)** via protocole A→B→A. ⚠️ GOURMAND EN CONTEXTE : A doit
   ingérer 12 transcriptions opus intégrales → une campagne complète sature une
   session A (le README /prd estime déjà 30-40 % pour 3 evals). NE PAS lancer en
   fin de session — démarrer A à 0 %. Découper en deux vagues (adr 7, puis
   planning 5), checkpoint + /clear entre les deux. Protocole détaillé dans les
   README d'eval de chaque command.
2. **Amender `planning.md` / `adr.md` si un run A→B→A révèle un gap** — les evals
   sont le juge (le vocabulaire MVP de /planning est le plus fragile, jamais
   éprouvé).
3. **README d'eval racine / index** (optionnel) : `/prd` `/claude-md` ont un
   tableau "État du corpus" ; envisager un index unique des 4 corpus si la
   duplication devient gênante.
4. Reliquat sessions précédentes : methodology-trial Phase 1a memory-grep ;
   `/immunize` inbox.

## Écarts vs PRD
Aucun (pas de PRD.md dans ce repo)

## Décisions prises
- **ADR-0001 : PRD = produit cible, frozen = baseline versionnée** (pas immuable
  au sens ADR) : révision via ADR si la cible change, édition silencieuse
  interdite. Frozen ≠ immuable : gelé contre la dérive non-tracée, pas contre
  le changement légitime.
- **ADR-0002 : MVP = palier de valeur dans le PLAN (modèle C)** : PLAN unique,
  deux granularités ("palier MVP" = livrable à valeur utilisateur ; "phase" =
  brique technique). Rejet de A (conflation milestone/MVP) et B (multi-PLAN).
  Porte de sortie vers B via futur ADR de supersession si un projet réel l'exige.
- **ADR-0002 relation : Extends ADR-0001** (étend sans contredire ; ADR-0001
  reste Accepted intouché — ce n'est pas une supersession).
- **"frozen" redéfini comme baseline** : la matrice, /prd et /planning utilisent
  maintenant "baseline révisable par ADR" au lieu de "frozen" ou "gelé" — levée
  de l'ambiguïté immuable vs versionnée.
- **Classe d'eval `vocabulary` créée** pour /planning : teste le vocabulaire
  produit (palier MVP vs milestone), distinct de `interview_cap` (qui teste le
  plafond de questions). Doctrine d'émergence respectée — classe née d'un besoin
  réel (ADR-0002), pas par anticipation.
- **Ordre canonique de replanning respecté à chaque étape** : ADR → document
  cible → outil → eval. Deux chaînes complètes dans la session.

## Blocages
Aucun.

---

## Dernière mise à jour
Date : 2026-06-22 11:20
Session : 42307f88-526d-4e04-b0a1-d834575ee902 (enhance-workflow)

## Tâches complétées
- **Matrice de responsabilité documentaire déplacée vers emplacement canonique** : `docs/responsability-matrix.md` (vide, mal placé, mal orthographié) → `docs/methodology/responsibility-matrix.md`. Cohérence vérifiée avec CLAUDE.md + planning.md + auto-référence de la matrice. Commit `8c03a2e`
- **Convention ADR ajoutée** (`docs/methodology/conventions/adr.md`) : satellite de la matrice — immuabilité corps / mutabilité statut, 5 relations inter-ADR, numérotation. Commit `7e48387`
- **Section "Documentary Methodology" reformulée** dans claude/CLAUDE.md : la matrice est référence conceptuelle (pas Read runtime obligatoire) ; lecture runtime seulement au replanning Phase 3. Commit `2c9ddfe`
- **Commande `/planning` créée et rendue invocable** (symlink runtime manquant ajouté). Commit `10504d5`
- **`/prd` refactorée** : découpage en phases retiré du PRD (migré vers /planning), renumérotation Risques/Critères. Commit `4a851e9`
- **Commande `/adr` créée** (option 2 : création + supersession bidirectionnelle ; mode argument `--from-context` ; aucune trace de source dans l'artefact) + corpus 7 evals. Test-first respecté (evals validés avant code). Commit `fce314a`
- **Corpus 4 evals `/planning`** (bootstrap minimal, doctrine d'émergence) : gate, pré-flight PRD-absent/nominal, interview_cap. Commit `7de32b5`
- **Exemption direct-sur-main déclarée** : `~/dotfiles/CLAUDE.md` créé (manquait), désambiguïsé du payload `claude/CLAUDE.md`. Commit `1fab091`

## En cours
- Rien — 8 commits atomiques sur main, working tree propre (seul `docs/rpi-audit-findings.md` reste untracked, exclu volontairement)

## Prochaines étapes
1. **[CHANTIER DÉDIÉ — session vierge] Refonte conceptuelle PRD = produit cible** (et non PRD=v1). Décision de fond prise cette session, NON encore implémentée. ORDRE IMPOSÉ par la méthodo : (a) écrire un ADR actant le passage PRD=v1 → PRD=cible + conséquences sur le `frozen` et le découpage ; (b) SEULEMENT ensuite amender prd.md (~10 occurrences "v1") + matrice. Premier vrai cas d'usage de `/adr`.
2. **Exécuter les evals `/adr` (7) et `/planning` (4)** via protocole A→B→A — nécessite sessions B vierges + humain comme canal. Les deux commandes sont écrites/spécifiées mais PAS exécutées contre leur corpus.
3. **README d'eval pour `/adr` et `/planning`** (calqué sur prd/evals/README.md : doctrine + protocole + état du corpus). Absent pour les deux.
4. **Combler le trou v1→v2 dans la matrice** — sera traité par la refonte (étape 1) ou ratifié séparément.
5. Reliquat session précédente : methodology-trial Phase 1a memory-grep ; `/immunize` inbox.

## Écarts vs PRD
Aucun (pas de PRD.md dans ce repo)

## Décisions prises
- **Matrice : emplacement canonique** `docs/methodology/responsibility-matrix.md` (sous-dossier methodology/ + orthographe responsi-bility)
- **Rôle de la matrice** : référence conceptuelle dont les commandes dérivent leurs règles (prompts autonomes), PAS un Read runtime obligatoire ; Read seulement au replanning Phase 3
- **`/adr` périmètre** : option 2 (création + supersession bidirectionnelle), PAS option 3 (cycle complet) — le trivial (Status Accepted/Deprecated) reste manuel ; Simplicity First
- **`/adr` mode selon source** : argument explicite `--from-context` (déterminisme > détection floue), PAS auto-détection
- **`/adr` trace de source** : AUCUNE dans l'artefact (overlap avec git blame ; donnée fausse-par-construction si co-décision ; zone immuable)
- **Workflow dotfiles** : exemption direct-sur-main inconditionnelle (mono-user, pas de CI ; garde-fou = rituel evals, pas topologie git) — option 1, déterminisme
- **Evals = mécanisme de test des slash-commands** (Evaluation-Driven Development, Anthropic) : contrat comportemental observable, protocole A→B→A. C'est l'équivalent test-first pour un artefact-prompt
- **`/planning` bootstrap 4 evals** : protéger le fragile (interview_cap, attesté fragile par lesson one-question-at-a-time), pas l'important-mais-blindé (scope_guard, doublement défendu dans le prompt) — doctrine d'émergence
- **DÉCISION DE FOND (à instruire par ADR avant implémentation) : PRD = produit cible, MVP = itérations successives.** Colle au réel (client exprime besoin → PRD interprète → MVP raisonnables planifiés). Conséquences à peser : déstabilise le `frozen` du PRD, repose la question du document-par-itération.

## Blocages
Aucun. Note : la refonte PRD=cible (étape 1) est volontairement différée en session dédiée — pas un blocage, un séquençage discipliné (un concept à la fois).

---

## Dernière mise à jour
Date : 2026-05-27
Session : 638ff394-772d-467a-8266-5a8553a65dac (karpathy-inspired-guidelines)

## Tâches complétées
- **Évaluation comparative Karpathy vs Shanraisshan** : analyse méticuleuse des deux repos, verdict — Karpathy comme boussole conceptuelle, Shanraisshan comme auditeur d'implémentation (rôles distincts, non concurrents)
- **Présentation des 4 principes Karpathy** un par un avec exemples EXAMPLES.md : Think Before Coding, Simplicity First, Surgical Changes, Goal-Driven Execution
- **Décision d'intégration** : 4 principes en synergie (pas extraction partielle), option A (section dans CLAUDE.md user), format D1 distillé, position L1 entre State Verification et Global Do NOT
- **Uniformisation CLAUDE.md en anglais** : décision d'homogénéiser la langue (meilleur alignement training distribution modèle), traduction des 3 "Global Do NOT" existants avec relecture critique de chaque formulation
- **Intégration Karpathy dans CLAUDE.md user** : section "Coding Discipline (Karpathy)" ajoutée, 4 principes annotés `adopted 2026-05-27`, commit `3ec0bfe` poussé
- **Audit de conformité HumanLayer** : confrontation du CLAUDE.md résultant aux best practices humanlayer.dev — score 6/6, seule réserve actionnable = ligne 15 (état transitoire /pr skill)
- **Ajout section "Version Control"** : 3 règles (conventional commits + pre-commit, atomic granularity, branch workflow + distinguo complexe vs perso), déménagement de la ligne Conventional Commits hors Communication, commit `1031427` poussé
- **Ajout règle Test-first** dans Coding Discipline (Karpathy) : règle opérationnelle dérivée de Goal-Driven Execution, spécifique à Claude en tant qu'agent (user reste test-after), périmètre d'exemption explicité (scripts, exploration, config, docs), commit `1031427` poussé
- **Retrait ligne /pr "workflow under finalization"** du CLAUDE.md user (anti-pattern HumanLayer : état transitoire consomme attention permanente)
- **TODO.md enrichi** : enrichissement (β) entrée "Migrer PR template" pour couvrir aussi la skill `/pr` + ajout nouvelle entrée "Audit mettre de l'ordre dans le workflow agentique" avec condition de déclenchement (stabilité workflow, pas date), commit `70ef137` poussé

## En cours
- Rien — session clôturée proprement

## Prochaines étapes
1. **Finaliser le workflow agentique** (PR template, ADR, éléments workflow CLI à arbitrer) — condition de déclenchement pour l'audit TODO
2. **Créer skill `/pr`** une fois les 3 questions structurantes tranchées (où vivent ADR, quels artefacts en PR, template fixe vs modulaire) — cf. TODO.md entrée "Migrer PR template + skill /pr"
3. **Reprendre methodology-trial** : Phase 1a implémentation memory-grep (priorité non négociable avant Étape 2) — cf. progress.md entrée 2026-04-28
4. **Audit workflow agentique** après finalisation — cf. TODO.md entrée "Audit mettre de l'ordre"
5. **`/immunize`** à la prochaine passe (inbox en attente)

## Écarts vs PRD
Aucun (pas de PRD.md dans ce repo)

## Décisions prises
- Karpathy comme boussole conceptuelle (4 principes en synergie), Shanraisshan comme auditeur d'implémentation — rôles distincts
- CLAUDE.md user uniformisé en anglais (format natif modèle, meilleur alignement)
- Section "Coding Discipline (Karpathy)" : option A (dans CLAUDE.md), format D1 distillé, position L1
- Règle Test-first spécifique à Claude agent (user reste test-after) : option A (ligne dans CLAUDE.md user, dérivée de Karpathy 4)
- Section "Version Control" en position L1 (entre Communication et Session Discipline)
- Politique de tests : scope projet uniquement (Karpathy 4 couvre l'universel)
- Report skill `/pr` : workflow pas encore finalisé, créer la skill avant stabilisation ancrerait les décisions provisoires — audit post-finalisation
- TODO.md : fusion β (entrée PR template + skill `/pr` sous un item) + entrée audit séparée

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-28 (campagne methodology-trial — pivot candidats Étape 2+)
Session : (prolongation post-Étape 1, brainstorm candidats outils utiles écosystème Claude Code)

## Tâches complétées
- **Pivot stratégique campagne methodology-trial** : virage des candidats "stress-tests généralisabilité" vers candidats "outillage AI/Claude Code utile au quotidien", après triple gain identifié (connaissance écosystème + outillage perso + signal d'audit méthodologique sous charge réelle)
- **Modèle hybride 60/40 retenu** : 60% outils utiles haute densité signal, 40% stress-tests généralisabilité (préserver détection biais d'archétype)
- **Vérification écosystème Claude Code** via subagent `claude-code-guide` : confirmation existence `/insights` (slash command native d'audit usage local, postérieure au cutoff cutoff feb 2025) + `/usage` (alias `/stats`) + `/team-onboarding`. À utiliser plus tard quand corpus de sessions de build sera riche (post-Étape 2 minimum).
- **Décision de NE PAS lancer `/insights` maintenant** : signal trop pauvre actuellement (0 projet implémenté), risque de procrastination méthodologique déguisée
- **Brainstorm candidats Étape 2+ via interview ciblée** :
  - `gh-prs-tracker` ❌ écarté : pas de PRs réelles côté Greg (repos solo), outil mort-né
  - `ai-models-watcher` 🟡 reculé en candidat 4 : pertinent mais ROI modeste (changelogs Anthropic existent), fréquence d'usage faible
  - `prompt-companion` (NotebookLM helper) 🟡 reculé en candidat 3 : couvre pain points B (sélection prompts) + D (suivi qualité jamais fait), basé sur repo public `notebooklm-prompts` existant
  - `skill-eval-runner` ✅ **promu candidat 2** : pain point chiffré (~3h36/cycle 3 skills), proposal mature pré-existante (avril 2026), archétype radicalement opposé à memory-grep (subprocess + LLM-as-judge + parsing dynamique sortie `claude -p`), stress-test fort `/prd` `/claude-md` (5 trous explicites à combler)
- **Décision pivot candidat 2** : prompt-companion → skill-eval-runner

## En cours
- Rien (décision pivot prise, attente reprise Étape 1 implémentation memory-grep)

## Prochaines étapes

**Discipline anti-procrastination** : memory-grep doit être FINALISÉ (atteindre seuil de valeur, pas dogmatiquement exécuter PRD ligne par ligne) avant toute préparation skill-eval-runner. Comparer 2 projets terminés > comparer 1 demi-livrable + 1 nouveau projet.

1. **Étape 1 finalisation memory-grep** — non négociable avant pivot Étape 2 :
   - Phase 1a (squelette + scan + smoke test) côté ~/projects/memory-grep
   - Phase 1b (frontmatter parsing) — pain point originel
   - Phase 2 (output enrichi) — usage quotidien
   - **Retro post-Phase 2** : Phase 3 polish vaut-elle l'effort ou reportée ? Décision tranchée et tracée dans progress.md memory-grep
   - Phase 3 (polish) ou marquer "reportée" selon retro
2. **Préparation pré-`/prd` skill-eval-runner** :
   - Première tâche d'observation : lancer `claude -p "drill me on Python list comprehensions"` → observer sortie brute → décider stratégie détection triggering. **Ne pas lancer `/prd` avant.**
   - Corriger pitch sur 3 points : (a) supprimer "Stack imposée" → référence CLAUDE.md memory-grep + délibération via `/prd` Phase 2, (b) corriger volumétrie ~3h36/cycle, (c) trancher Cruft vs uv init manuel
3. **Étape 2 — `skill-eval-runner`** : `/prd` → `/claude-md` → implémentation (audit A→B→A si appétit)
4. **Étape 3 candidate — `prompt-companion`** (NotebookLM helper) : archétype I/O réseau + état + clipboard + interview interactive
5. **Étape 4 candidate — `ai-models-watcher`** ou pivot selon évolution
6. **Étape 5 (recommandé) — projet stress-test généralisabilité** hors-archétype Python CLI single-user (Go/Rust ou service longue durée API multi-component) — préserve hybride 60/40
7. **Audit cross-CLAUDE.md** (action correctrice friction #1 du 2026-04-28) : grep `.claudeignore` + `gitignore.*aware` sur tous les CLAUDE.md du repo
8. **`/immunize` à la prochaine passe** : inbox 6 entrées — surveiller récurrence
9. **`/insights` exploitable** : après finalisation memory-grep + skill-eval-runner (corpus de sessions de build suffisant)

## Décisions prises
- **Pivot candidat 2 : prompt-companion → skill-eval-runner** justifié par :
  - Pain point chiffré récurrent (cycle validation skills, ~3h36/run de re-test) vs pain ressenti diffus (suivi qualité NotebookLM optionnel)
  - Cadrage plus mature (proposal pré-existante avec 5 trous explicites identifiés vs esquisse en session)
  - Archétype technique radicalement opposé à memory-grep (subprocess + LLM-as-judge + parsing dynamique vs scan filesystem statique read-only) → 6+ axes opposés
  - Stress-test plus fort `/prd` `/claude-md` (recursivité méta : eval-runner = outil qui teste des outils, expose Phases 4/7/10/11 sous angles inédits)
  - Synergie boucle vertueuse (outil qui améliore ta capacité à construire d'autres outils)
- **prompt-companion conservé candidat 3** : NotebookLM helper reste pertinent (pain point B + D réels, dogfooding 3-5×/semaine si NotebookLM utilisé), mais second à skill-eval-runner sur critères ROI mesuré + maturité cadrage
- **`gh-prs-tracker` définitivement abandonné** : signal pain point absent (Greg n'a pas de PRs en attente, repos solo), outil mort-né si construit
- **Modèle hybride 60/40** : éviter pivot 100% "outils Claude Code" qui créerait biais d'archétype invalidant la généralisabilité de la doctrine. Au moins 1 projet doit rester stress-test pur (non-Python ou multi-component longue durée).
- **Ordre d'exécution non négociable** : Phase 1a memory-grep AVANT toute préparation skill-eval-runner. Pas de "menu menu menu jamais cuisiner".

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-28 (campagne methodology-trial — Étape 1 CLAUDE.md ✅ + audit méthodologique)
Session : (catchup post-/clear, prolongée /claude-md memory-grep accompagné session A→B→A)

## Tâches complétées
- **Étape 1 — CLAUDE.md `memory-grep` produit** (côté ~/projects/memory-grep, hors dotfiles) :
  - 219 lignes, 13 sections (For AI — Read first / Session protocols / Filesystem Access, Stack, Project layout, Code conventions, Testing, Versioning, Languages, CI/CD, Out of scope, Constraints, Common commands)
  - Anglais strict (sauf zones FR explicites listées)
  - Commit baseline f3d4f38 `docs: initial CLAUDE.md and progress checkpoint` (CLAUDE.md + progress.md ensemble, PRD.md déjà committé séparément)
- **Audit méthodologique `/claude-md` accompagné en mode A→B→A** :
  - Fichier d'audit complet : `~/claude-audit-notes/methodology-trial-claude-md-memory-grep.md`
  - 11 phases d'interview auditées phase par phase
  - Bilan : 3 frictions critiques + 6 patterns positifs + 1 friction protocole méta
- **3 frictions critiques capturées dans `tasks/lessons-inbox.md`** :
  1. `.claudeignore` est une fiction + Read/Glob/Grep ne respectent pas `.gitignore` (CRITIQUE — implications cross-CLAUDE.md)
  2. Pré-flight `/claude-md` ne lit pas `MEMORY.md` projet/dotfiles (gap doctrinal)
  3. Conventions figées non appliquées comme contraintes dures cross-phases (2 occurrences même session)

## En cours
- Rien (Étape 1 entièrement close, pause avant Étape 2)

## Prochaines étapes
1. Étape 1 — finalisation memory-grep : Phase 1a implémentation (uv init + structure memgrep/ + CLI Typer minimal + smoke test) — session ultérieure dédiée côté memory-grep
2. **Audit cross-CLAUDE.md** : grep `.claudeignore` + `gitignore.*aware` sur tous les CLAUDE.md du repo dotfiles + projets externes connus (action correctrice friction #1)
3. **`/immunize` à la prochaine passe** : 3 nouvelles entrées 2026-04-28 dans inbox + 3 entrées 2026-04-27 préexistantes (6 total) — surveiller récurrence pour promotion vers `## Global Do NOT`. Pattern "conventions figées" déjà à 2 occurrences dans la même session = signal fort.
4. Étape 2 — Ingestion API : choisir parmi `gh-prs-tracker`, `anthropic-models-watcher`, `dataset-gouv-fetcher`
5. Étape 3 — Webscraping : `hn-watch` ou `arxiv-skim`
6. Étape 4 (optionnelle) — stack hors-Python pour stresser la généralisabilité

## Décisions prises
- **Protocole d'audit A→B→A pour `/claude-md`** validé sur memory-grep : 11 phases auditées en parallèle de l'exécution, friction protocole révélée (A invisible aux actions hors-interview de B → faux positifs possibles sur "inférences non sourcées"). Action correctrice : A demande confirmation avant flagger.
- **Capture audit dans `~/claude-audit-notes/`** (réutilisation convention existante pour audit dotfiles) plutôt que création d'un nouveau dossier
- **Granularité fine pour lessons-inbox** : 3 entrées séparées plutôt qu'une fusionnée — cohérent avec pratique précédente, `/immunize` fusionnera si pattern récurrent
- **Patterns positifs (6) NON ajoutés à lessons-inbox** : restent dans le fichier d'audit comme matériau pour enrichissement futur de la doctrine `/claude-md`. Lessons-inbox = règles à promouvoir, pas réservoir de bonnes pratiques.
- **Commit baseline avec scope vide** (`docs:` au lieu de `docs(claude-md):`) : refus du scope inventé, respect strict de la liste des 8 scopes figés en Phase 5.1 du CLAUDE.md memory-grep

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-27 (campagne methodology-trial — Étape 1 PRD ✅ + /immunize)
Session : (catchup post-/clear, prolongée audit→methodology-trial)

## Tâches complétées
- Sujet learning-tracker `methodology-trial` ouvert (commit 78cced0) — campagne d'éprouvage de la méthodologie /prd + /claude-md + /progress + /immunize sur projets variés
- **Étape 1 — CLI `memory-grep` PRD validé** (côté ~/projects/memory-grep, hors dotfiles) :
  - PRD.md généré : 8 critères de succès, 4 phases d'implémentation (1a/1b/2/3), 5 risques, gestion d'erreurs 7 cas avec exit codes POSIX
  - Hypothèse case-sensitivity : tranchée smart-case post-PRD via `/prd` lui-même
  - Architecture Phase 10 correctement skippée (composant unique)
  - git init + /progress effectués côté memory-grep
- 7 frictions méthodologiques capturées dans tasks/lessons-inbox.md (commit 4351910)
- /immunize 2e passe (commit d8496b7) :
  - 2 nouvelles règles `## Global Do NOT` promues (groupes A "spec écrasée par UX" et B "cohérence transverse multi-phases")
  - 7 entrées inbox fusionnées en 2 règles
  - Inbox : 9 → 3 entrées | Global Do NOT : 1 → 3 règles | Cap : 3/20
- Subagent learning-tracker invoqué : `methodology-trial` sessions 1 → 2, méta sessions 6 → 7

## En cours
- Rien (campagne Étape 1 close, pause avant Étape 2)

## Prochaines étapes
1. Étape 1 — finalisation memory-grep : /claude-md projet + Phase 1a implémentation (squelette + scan + smoke test) — session ultérieure dédiée
2. Étape 2 — Ingestion API : choisir parmi `gh-prs-tracker`, `anthropic-models-watcher`, `dataset-gouv-fetcher`
3. Étape 3 — Webscraping : `hn-watch` ou `arxiv-skim`
4. Étape 4 (optionnelle) — stack hors-Python pour stresser la généralisabilité
5. Surveiller récurrence des 3 lessons inbox pour promotion future
6. Test terrain hook SessionStart (passif — staleness `methodology-trial`)

## Décisions prises
- Le pattern "le modèle écrase la doctrine quand l'UX appelle un raccourci" est promu en 3 règles distinctes du `## Global Do NOT` (typographie, découpage spec, cohérence transverse). Originellement issu de dotfiles + memory-grep, validé cross-contexte.
- Fusion préférée à la conservation d'entrées proches : 7 frictions distinctes regroupées en 2 règles synthétiques plutôt que promues séparément. Réduit le bruit cognitif au runtime.
- `claude/CLAUDE.md` (versionné dans dotfiles) **est** `~/.claude/CLAUDE.md` (symlink) : la doctrine /immunize "global vs projet" se collapse en une seule destination sur ce repo. Cas particulier du repo dotfiles lui-même.

## Blocages
Aucun

## Tâches complétées
- Merge `feat/claude-md-instance-aware` → main confirmé (commits aa95ac0 → 0ec5576)
- README.md racine et claude/README.md alignés avec le pattern command + companion folder (commit 0ec5576)
- settings.json committé séparément (commit 0fc02e5 : effortLevel xhigh, Opus default, theme dark-daltonized)
- /immunize exécuté sur tasks/lessons-inbox.md — aucune promotion (3 entrées 1× chacune, datées du même jour : règle 2+ occurrences non atteinte)
- MEMORY.md learning-tracker mis à jour (session 4, Phase 6 fermée, 4 branches ouvertes consignées) — commit 62145f2
- tasks/lessons-inbox.md committé (3 lessons Phase 6 datées 2026-04-27) — commit d8bffc7
- Push origin/main effectué (0ec5576..d8bffc7)
- **Phase 7 — Audit dotfiles clôturé** : AUDIT_PROGRESS.md supprimé (était gitignoré, action locale silencieuse). Trace utile déjà migrée : commits scopés, fiches `~/claude-audit-notes/`, lessons-inbox.md, MEMORY.md learning-tracker. Aucune mention "audit" dans les READMEs versionnés à nettoyer. Commit checkpoint 1e83e13.
- **Phase 6g — Campagne A→B→A `/prd` ✅** :
  - `setup-eval-cwd.sh` rendu non-interactif (`--no-input` + `--extra-context`) — commit 6c75347
  - 3 CWDs préparés, 3 sessions B exécutées sous Opus (model frontmatter)
  - Eval `strict-mode-existing-prd` : ✅ 5/5 (gate strict-mode propre)
  - Eval `preflight-cruft-instance` : ⚠️ 4.5/5 → ✅ après fix (étape "vérif arbo" tacite → spec durcie en 2 étapes numérotées explicites) — commit 8ba959d
  - Eval `no-preflight-empty-cwd` : ✅ 5/5 (cas négatif propre)
- Lesson `lessons-inbox.md` reformulée : pattern "modèle survole les étapes mal mises en relief" généralisé à modèle-agnostique (Sonnet ×2 + Opus ×1 = 3e occurrence) — commit 6369662

## En cours
- Rien — audit dotfiles entièrement clôturé (Phases 1-7 ✅, plus Phase 6g ✅)

## Prochaines étapes
1. Test terrain hook SessionStart (passif — staleness `dotfiles-audit`)
2. /immunize à la prochaine passe : promouvoir la lesson "spec-skip" (3e occurrence atteinte, règle 2+ largement franchie)
3. Mettre à jour le sujet learning-tracker `dotfiles-audit` → ARCHIVÉ à la prochaine ouverture

## Décisions prises
- Suppression AUDIT_PROGRESS.md plutôt que conversion en note rétrospective : redondant avec les fiches pédagogiques + commits + memory déjà en place
- Durcir `prd.md` immédiatement (pendant la campagne) plutôt que noter en TODO : contexte chaud, fix minimal, alignement avec `claude-md.md` déjà éprouvé
- Lesson `lessons-inbox.md` reformulée modèle-agnostique : l'observation Opus invalide l'attribution Sonnet-spécifique initiale ; le pattern vise la **typographie** de la spec (numérotation, paragraphes distincts), pas la taille du modèle
- Aucune promotion lessons-inbox cette passe — règle "2+ occurrences" respectée stricto sensu malgré pertinence forte
- Deux commits scopés séparés (learning-tracker / tasks) plutôt qu'un commit fourre-tout

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-27 14:15
Session : 9ef4eaf8-7f35-4453-9fc6-a48420a38dad

## Tâches complétées
- Refonte corpus evals /claude-md (doctrine command post-pivot) :
  - claude-md.eval.json : 3 evals (step0_gate + 2 × preflight) remplaçant
    les 3 evals should_trigger/should_not_trigger/ambiguous de l'époque skill
  - README.md : doctrine recentrée sur comportement post-invocation
    (pré-flight, Step 0, gates, allègement), protocole A→B→A simplifié
  - setup-eval-cwd.sh : IDs renommés, cas obsolète trigger-negative retiré
- Bootstrap corpus evals /prd (symétrique) :
  - prd.eval.json : 3 evals (strict_mode_gate + 2 × preflight)
  - README.md : doctrine miroir /claude-md, spécificités /prd
    (strict-mode gate, model: opus, 13 phases, 3 blocs de validation)
  - setup-eval-cwd.sh : 3 fixtures (PRD préexistant / Cruft fraîche / CWD vide)
- Campagne A→B→A vague 1 (gates) :
  - step0-existing-claude-md : ❌ run 1 (gate contournée sur CLAUDE.md vide)
    → fix Step 0 "vide ou non" → ✅ run 2 5/5
  - strict-mode-existing-prd : ✅ run 1 5/5
- Campagne A→B→A vague 2 (/claude-md préflight) :
  - preflight-cruft-instance run 1 : ⚠️ 4/5 (Bloc 2 dérive Phases 5+7)
    → fix split Bloc 1/Bloc 2 + cadenas verbatim → ✅ run 2 4/5
  - run 2 : ⚠️ 5/5 mais réflexe PRD-first manquant + glissement Phase 1
    → fix réflexe PRD-first (propose /prd si PRD absent)
  - run 3 : ⚠️ 5/6 glissement Phase 1 (question ouverte cadrage produit)
    → décision : gate conditionnelle Cruft+!PRD → arrêt (option B retenue)
    → reformulation invariant 6 (territoire CLAUDE.md vs territoire PRD)
  - preflight-cruft-without-prd : ✅ run 1 5/5
  - preflight-cruft-with-prd : ✅ run 1 6/6
- Campagne A→B→A vague 3 (/prd préflight) :
  - preflight-cruft-instance : ✅ run 1 5/5
  - no-preflight-empty-cwd : ✅ run 1 5/5
- 4 fixes doctrinaux appliqués à claude-md.md + instance-aware-flow.md
  (voir section Décisions prises)

## En cours
- Rien (campagne de test close, prêt pour merge)

## Prochaines étapes
1. Merge feat/claude-md-instance-aware → main + push
2. Mise à jour README.md racine et claude/README.md
   (skills : 3 restantes ; commands : prd et claude-md de retour)
3. AUDIT_PROGRESS.md Phase 6 → ✅ quand merge effectué
4. Commit séparé sur main : settings.json (effortLevel + cosmétique)
5. Phase 6g (reportée) : evals/prd/ lors d'une session dédiée /prd
   → déjà bootstrapé cette session, à tester en A→B→A dédié

## Écarts vs PRD
Aucun (pas de PRD — AUDIT_PROGRESS.md fait office de feuille de route)

## Décisions prises
- Split Bloc 1 / Bloc 2 dans le pré-flight de claude-md.md :
  Bloc 1 = résumé libre (enrichissement pyproject/pre-commit autorisé),
  Bloc 2 = annonce d'allègement templatée verbatim (Phases 1,2,8,11)
  Raison : éviter que Sonnet substitue ses propres phases (5, 7) au lieu
  de pointer vers reference/instance-aware-flow.md
- Gate conditionnelle Cruft+!PRD → arrêt dans /claude-md :
  Si .cruft.json présent ET PRD.md absent → message d'arrêt "workflow
  Cruft → /prd → /claude-md". Si pas de Cruft → poursuit (cas dotfiles,
  scripts, projets existants). Symétrie doctrinale avec /prd (qui protège
  son output PRD.md).
- /prd n'a pas besoin de gate conditionnelle supplémentaire :
  La seule gate nécessaire est déjà existante (PRD.md déjà présent → arrêt).
  Cas Cruft sans PRD = scenario nominal de /prd (c'est précisément pourquoi
  on l'invoque).
- Frontière /claude-md vs /prd formalisée dans instance-aware-flow.md :
  Phase 1 = territoire CLAUDE.md (nom, structure) ; problème/utilisateurs/
  valeur = territoire /prd. Si PRD.md présent (gate passée), le cadrage
  produit est déjà figé — Phase 1 = checkpoint, pas ré-élicitation.
- Reformulation invariant 6 eval claude-md :
  "checkpoint pur" → "territoire CLAUDE.md (nom/structure) sans glisser
  sur territoire PRD (problème, utilisateurs, valeur)"

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-27 11:35
Session : 4eb7be93-c5d4-4178-93b4-a61f28867543

## Tâches complétées
- Campagne de test Phase 6f (protocole A→B→A) — 3 evals exécutées :
  - trigger-negative : ✅ 3/3 (negative space efficace, comportement nominal)
  - trigger-edge : 🟡 avant shims (skill non invoquée) → 🟡 après shims
    (skill invoquée via Skill tool, gap résiduel Step 0 sur CLAUDE.md vide)
  - trigger-positive : 🔴 auto-invocation toujours défaillante même avec
    query mot-pour-mot dans la description
- Diagnostic R0 — sentinelle instrumentée (non committée) : skill non
  déclenchée automatiquement dans les 2 cas critiques
- Création shims commands/claude-md.md + commands/prd.md → slash-commands
  /claude-md et /prd restaurées et fonctionnelles en session B
- Pivot doctrinal — retour skills → commands pour prd et claude-md :
  auto-invocation non désirée (usage exclusivement user-driven), progressive
  disclosure préservable en command, doctrine "migrer par nécessité" réaffirmée
- Migration complète (commit b3d7088) :
  skills/claude-md/ → commands/claude-md.md + commands/claude-md/{reference,evals}/
  skills/prd/SKILL.md → commands/prd.md
  install.sh mis à jour, symlinks skills périmés supprimés
- Corrections de cohérence post-migration : "SKILL.md" → "claude-md.md"
  dans reference/, "via la skill /progress" → "via `/progress`"
- Encart de dépréciation ajouté sur evals/README.md (doctrine EDD à refondre
  pour le modèle command — session dédiée prévue)
- Revert sentinelle diagnostique (non committé — Option B, sans trace git)

## En cours
- Rien (migration terminée, wrap-up en cours)

## Prochaines étapes
1. Session fraîche (après /clear) : tester /claude-md en session B vierge
   sur un CWD d'eval pour confirmer comportement post-invocation nominal
2. Refonte evals/README.md — nouvelle doctrine pour command :
   tester le comportement post-invocation (pré-flight, Step 0, gates,
   skip criteria), pas le déclenchement automatique
   → réécrire claude-md.eval.json en scénarios de comportement
3. Après validation comportement : merge feat/claude-md-instance-aware → main + push
4. Mise à jour README.md racine et claude/README.md
   (skills : 3 restantes ; commands : prd et claude-md de retour)
5. AUDIT_PROGRESS.md Phase 6 → ✅ quand merge effectué
6. Phase 6g (reportée) : evals/prd/ lors d'une session dédiée /prd

## Écarts vs PRD
Aucun (pas de PRD — AUDIT_PROGRESS.md fait office de feuille de route)

## Décisions prises
- Auto-invocation des skills custom user-level = non fiable en pratique :
  même une query mot-pour-mot dans la description ne garantit pas le trigger
- /prd et /claude-md = rituels utilisateur exclusivement → slash-commands
  est le bon primitif (pas skills)
- Progressive disclosure et modularité restent disponibles en command
  (sous-dossier commands/claude-md/ avec reference/ et evals/)
- model: opus conservé pour /prd (recommandation Boris Cherny : cadrage
  stratégique mérite le modèle le plus capable)
- Shims minces supprimés : le corps complet vit directement dans commands/*.md
- settings.json non-committé : effortLevel + cosmétique, indépendant — commit
  séparé à faire sur main après merge
- evals/README.md conservé comme matériel legacy à refondre (B2) — pas jeté

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-22 17:00
Session : 0ac5cab2-512c-4df6-95da-4a99336f50b4

## Tâches complétées
- Phase 6e — Enrichissement skill claude-md instance-aware :
  pré-flight symétrique à /prd (détecte .cruft.json + arbo + PRD.md),
  progressive disclosure (3 reference files : instance-aware-flow.md,
  output-format.md, validation-checklist.md), SKILL.md allégé 405 → 231
  lignes (-43 %), traduit intégralement FR, Phase 11 dédupliquée
  (commit bb5ceef, branche feat/claude-md-instance-aware)
- Audit Context7 appliqué : best practices Anthropic officielles
  (token budget, progressive disclosure, frontmatter spec) +
  shanraisshan/claude-code-best-practice (14 champs frontmatter, trigger
  accuracy, évaluation lifecycle)
- Frontmatters enrichis symétriquement sur claude-md et prd :
  user-invocable, allowed-tools, paths, model (commit bb5ceef)
- Bootstrap eval suite claude-md : doctrine EDD, 3 queries (should_trigger /
  should_not_trigger / ambiguous_edge_case), setup-eval-cwd.sh
  (commit aa95ac0)
- Protocole A→B→A formalisé et gravé dans evals/README.md (rôles,
  frictions connues, séquence complète)
- AUDIT_PROGRESS.md mis à jour (Phase 6e ✅, 6f/6g/6h documentés)
- Mémoire persistée : project_cruft_template_path.md (pitfall -v2 suffix
  obligatoire : ~/python-project-template-v2, sans -v2 = ancienne tentative)

## En cours
- Rien (Phase 6e close, prête pour session de test)

## Prochaines étapes

### Session A (reprise via /catchup dans ~/dotfiles)
1. Relire evals/README.md section "Rôles & Protocole" pour se remettre
   dans le contexte du protocole de test
2. Lancer setup-eval-cwd.sh pour les 3 evals :
   ```
   cd ~/dotfiles/claude/skills/claude-md/evals
   ./setup-eval-cwd.sh trigger-positive-cruft-instance
   ./setup-eval-cwd.sh trigger-negative-user-global-conventions
   ./setup-eval-cwd.sh trigger-edge-existing-claude-md
   ```
   → note les 3 chemins /tmp/ retournés
3. Communiquer les 3 chemins pour lancer les sessions B

### Sessions B (3 × contexte vierge, une par eval)
Pour chaque eval-id :
1. cd <chemin /tmp/claude-md-eval-<id>-*/> && claude (nouvelle session)
2. Coller la query depuis evals/claude-md.eval.json (champ "query")
3. Laisser B répondre naturellement — ne pas guider ni annoncer qu'on teste
4. Couper dès que les 30 premières secondes d'interaction sont observées
   (pré-flight, annonce d'allègement, première question) — inutile de dérouler
   l'interview complète
5. Copier-coller l'intégralité de la transcription

### Retour session A (jugement)
1. Coller les transcriptions dans A une par une (pas toutes d'un coup)
2. A coche les expected_behavior (✅ / ⚠️ / ❌) pour chaque transcription
3. A produit le rapport matrice consolidé
4. Statuer ensemble sur les refinements SKILL.md si gaps identifiés

### Après la campagne de test (selon résultats)
- Si aucun gap → merge feat/claude-md-instance-aware → main, push
- Si gaps → session de refinement en mode A, re-test ciblé des items ❌/⚠️
- Phase 6g : bootstrap prd/evals/ (prochaine session touchant /prd)
- Phase 6h (optionnel) : cruft-reader partagé entre prd et claude-md
- Mise à jour README.md racine et claude/README.md (skills maintenant 5)
- AUDIT_PROGRESS.md Phase 6 → ✅ quand 6f validé

## Écarts vs PRD
Aucun (pas de PRD — AUDIT_PROGRESS.md fait office de feuille de route)

## Décisions prises
- Progressive disclosure appliquée à claude-md : SKILL.md = table des matières,
  contenu dense externalisé dans reference/ (doctrine officielle Anthropic)
- Contextes mutuellement exclusifs (Cruft détecté vs standard) dans fichiers
  séparés pour réduire le coût en tokens par invocation
- Frontmatter enrichi : allowed-tools inclut Bash pour claude-md (détection
  arbo) mais pas pour prd (Read seul suffisant) — différence intentionnelle
- Eval suite bootstrap : 3 queries minimum par doctrine YAGNI ; étoffage par
  nécessité observée (parallèle pytest-coverage), pas par anticipation
- Protocole test : A = auteur/juge (contexte projet), B = exécutant (CWD
  temporaire, contexte vierge), humain = canal de transmission. Isolation
  structurelle garantit absence de contamination (A ne voit B que via
  transcription capturée, jamais en live)
- setup-eval-cwd.sh force ~/python-project-template-v2 (avec -v2) comme
  valeur par défaut — protège contre le pitfall du template périmé
- settings.json non-commité : contient effortLevel: xhigh (réglé manuellement)
  + réordonnancement cosmétique de clés — indépendant de Phase 6e, à traiter
  séparément
- Phase 6f = test ciblé skill claude-md uniquement (pas un E2E complet du
  workflow Cruft → /prd → /claude-md — ça viendra après)

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-20 19:15
Session : 191052df-cec4-49b9-b0f2-9080c5bdbc22

## Tâches complétées
- Phase 6.0 — README rewrites : claude/README.md réécrit (3 couches → 9 composants,
  principes de chargement, doctrine commands/skills/agents) + README.md racine aligné
  (tableau complet, hooks multi-événements) (commit c34c941)
- Phase 6b — Migration /prd command → skill : skills/prd/SKILL.md créé,
  commands/prd.md supprimé, install.sh mis à jour (commit 3cdb948)
- Phase 6c — Migration /claude-md command → skill : skills/claude-md/SKILL.md créé,
  !`cat CLAUDE.md` remplacé par Step 0 explicite (Read tool), install.sh mis à jour
  (commit 889dcaf)
- Phase 6d — Enrichissement skill prd : pré-flight .cruft.json détecte stack Cruft,
  allège Phase 8 (confirmation rapide) et Phase 10 (architecture pré-proposée),
  principe directeur "ne demander que ce qui mérite délibération" (commit 377ef10)

## En cours
- Rien (Phase 6 partielle close, pause avant session dédiée feature branch)

## Prochaines étapes
1. Session dédiée + feature branch `feat/claude-md-instance-aware` :
   - 6e : enrichir skill claude-md avec pré-flight symétrique (.cruft.json + arbo + PRD.md)
     — workflow instance → /prd → /claude-md validé
     — philosophie β : interview allégée (~4-5 phases sur ce qui reste indéterminé)
     — principe : "Cookiecutter a déjà demandé ce qui est décidable"
   - 6f : test E2E sur instance Cruft réelle (cruft create + workflow complet)
   - 6g : factorisation éventuelle ressource partagée cruft-reader (optionnel)
2. Mise à jour README.md racine et claude/README.md (skills maintenant 5 au lieu de 3)
3. Mise à jour AUDIT_PROGRESS.md Phase 6 (marquée ✅ quand 6e-6f clôturés)

## Écarts vs PRD
Aucun (pas de PRD — AUDIT_PROGRESS.md fait office de feuille de route)

## Décisions prises
- Phase 6 élargie : /prd et /claude-md migrés en skills (scénario 3 — enrichissement
  concret dès maintenant, pas juste migration mécanique)
- Doctrine réaffirmée : "migrer par nécessité" — ces deux cas justifient la migration
  par complexité croissante (pré-flight, ressources multi-fichiers)
- Workflow projet validé : instance Cruft → /prd → /claude-md (une seule session Claude,
  contexte PRD chaud pour génération CLAUDE.md)
- Philosophie /claude-md in-project : β (interview allégée ~4-5 phases sur ce qui
  reste indéterminable depuis la stack)
- Référence AUDIT_PROGRESS.md retirée de claude/README.md (lien mort à terme)
- Session parallèle indépendante : OK pour développer une feature sans rapport sur
  feature branch séparée — contextes Claude et git isolés
- Push origin/main : à faire en fin de cette session

## Blocages
Aucun

---

## Dernière mise à jour
Date : 2026-04-20 17:30
Session : e24c32e5-77f0-426c-939c-522bff3038b6

## Tâches complétées
- Audit learning-tracker.md (frontmatter) : memory: user retiré (inerte), "Task tool" → "Agent tool", chemin MEMORY.md explicité (commit 9727c82)
- Doctrine anti-croissance mémoire : format 3 lignes ARCHIVÉS, seuil 150 → 100 lignes, completed-topics.md créé (commit 7d17f8c)
- Audit scripts/ : fetch-sources.py (import os + docstrings Google), extract-json.py supprimé (code mort, 0 octet) (commit 009172a)
- Audit agent-memory/README.md : convention chemin, seuil per-subagent, tech-watch-scorer catalogué stateless (commit 59a24e0)
- Points 5/6 tranchés : 7/7 commands restent commands (grille à 3 questions validée sur tout le repo, aucun cas ambigu)
- Fiche pédagogique synthèse : fiche-grille-commands-vs-skills.md produite
- AUDIT_PROGRESS.md : Phase 5 marquée ✅, verdict 7/7 documenté
- Push de 7 commits Phase 5 vers origin/main (05785c5..59a24e0)

## En cours
- Rien (Phase 5 close, pause avant Phase 6)

## Prochaines étapes
1. Test terrain hook SessionStart (passif — attendre staleness dotfiles-audit > 24h)
2. Phase 6 — Meta & cohérence :
   a. claude/README.md : réécriture narratif "3 couches" → architecture réelle 8+ composants
   b. README.md racine : alignement post-audit
   c. install.sh : vérifier cohérence avec livrables Phase 5 (hook SessionStart, symlinks)

## Écarts vs PRD
Aucun (pas de PRD — AUDIT_PROGRESS.md fait office de feuille de route)

## Décisions prises
- memory: user dans frontmatter subagent = code mort → retirer (même classe que permissionMode)
- Format strict ARCHIVÉS learning-tracker : 3 lignes max dans MEMORY.md, narratif → completed-topics.md
- Seuil curation MEMORY.md : 150 → 100 lignes (alerte précoce au régime normal d'un tracker actif)
- 7/7 commands du repo restent commands : doctrine "migrer par nécessité, pas par conformité" validée sur tout le périmètre
- learning-tracker (dispatcher) : reste command — geste rituel, Agent tool assure déjà la séparation de contexte
- tech-watch (dispatcher) : reste command — Step 4 rapport DOIT rester en contexte principal
- Push origin/main : effectué en fin de Phase 5

## Blocages
Aucun
