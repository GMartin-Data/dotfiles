# Notes sur les evals

> Pièges rencontrés en montant des bancs, et ménage en attente. Lecture avant toute nouvelle eval.
> Sorti de `progress.md` le 2026-12-29, texte repris tel quel. Limites propres à un corpus : son README.

## Pièges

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

Ajouts du 2026-12-29 :

- un sous-agent part en arrière-plan : un pilote qui ferme la session au premier `result` le coupe ; attendre
  que `background_tasks_changed` soit vide (`tasks/teach-eval-2026-12/fresh-reader/drive_wait.py`) ;
- un script relancé repart d'un taux d'usage à zéro et lance un lot entier avant de lire le vrai : relever le
  taux d'abord, ou partir après la remise à zéro ;
- un jeton révoqué (401), par exemple après `/login` ou `/logout`, arrête une campagne : relancer, les jobs
  finis sont sautés ;
- calculer la puissance avec le taux de départ mesuré, pas supposé : à 15 % au lieu de 45 %, 100 leçons par
  bras ne détectent une réduction de moitié qu'environ une fois sur trois ;
- un avis humain sur un sujet que la personne ne maîtrise pas valide surtout la présentation ;
- coûts relevés : leçon `/teach` relue et vérifiée, 2,85 USD ; séance `/dp-coach` simulée et jugée, 0,42 USD.

## Ménage à la main

Repris du checkpoint du 2026-12-28 16:21. À garder en plus : `teach-campaign-2026-12/` et
`dp-coach-2026-12/`.

**Restes des evals** : isolation du corpus `claude-md` (`L3-claude-md.md` §8) ;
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
