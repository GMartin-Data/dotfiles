# Claude Code — Architecture

Configuration Claude Code versionnée dans ce dotfiles. La structure suit le layout natif `~/.claude/` et sépare ce qui est **chargé automatiquement** de ce qui est **invoqué à la demande**.

---

## Vue d'ensemble des composants

| Composant | Emplacement | Chargement | Rôle |
|---|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Chaque session, toujours | Conventions universelles (identité, langue, commits) |
| `settings.json` | `~/.claude/settings.json` | Lu au démarrage | Permissions, hooks, plugins, statusline |
| `rules/` | `~/.claude/rules/*.md` | À la demande, glob-scoped | Conventions techniques par stack (Python, dbt, Terraform) |
| `commands/` | `~/.claude/commands/*.md` | Explicite (`/nom`) | Slash commands — gestes rituels en contexte principal |
| `skills/` | `~/.claude/skills/<name>/` | Explicite (découverte par description) | Workflows spécialisés multi-étapes |
| `agents/` | `~/.claude/agents/*.md` | Explicite (délégation) | Subagents avec contexte isolé |
| `mcp/` | `~/.claude/mcp/<server>/` | Au démarrage du subagent qui le déclare (`mcpServers` inline) | Serveurs MCP maison — projets uv autonomes |
| `hooks/` | `~/.claude/hooks/*` | Événementiel (PreToolUse, PostToolUse) | Automatismes déclenchés par l'harness |
| `agent-memory/` | `~/.claude/agent-memory/<agent>/` | Lu/écrit par subagents | Mémoire custom portable (pas l'auto memory native) |

---

## Principes de chargement

Trois modes différents coexistent. Savoir lequel s'applique évite deux anti-patterns : **pollution** (charger ce qui n'est pas pertinent) et **latence d'invocation** (ne rien charger quand il faut agir).

**Automatique au démarrage** : `CLAUDE.md` et `settings.json`. Ce qui y figure impacte toutes les sessions. À garder minimal.

**À la demande par glob** : `rules/*.md` via le frontmatter `globs:`. Claude charge la règle uniquement quand il touche un fichier qui matche — mais une fois chargée, elle reste active toute la session.

**Explicite** : commands, skills, agents sont invoqués par l'utilisateur (slash, nom de skill) ou par Claude (délégation agent). Rien n'est chargé implicitement.

**Sync claude.ai désactivée** (`syncClaudeAiSkills: false` dans `settings.json`, 2026-09-22) : la sync des skills claude.ai vers le terminal (≥ 2.1.273, activée au passage au canal `latest`) recopiait dans `~/.claude/skills/synced/` des copies périmées des skills maison, dont les descriptions concurrençaient les locales à l'auto-invocation — pollution. Les skills Anthropic utiles se réinstallent à la main depuis `anthropics/skills` (liste dans le README racine, « à réinstaller »).

**Sessions gardées 180 jours** (`cleanupPeriodDays` dans `settings.json`, 2026-12-24 ; 30 jours par défaut) : garder de quoi comparer les productions d'un modèle à l'autre. Contrepartie : les transcripts sont en clair, secrets affichés par erreur compris. Provisoire : revenir à 30 jours quand les mesures utiles (version, tokens, corrections) seront extraites à part.

**Événementiel** : `hooks/` déclenchés par l'harness (pas par Claude) selon les événements déclarés dans `settings.json` (`PreToolUse`, `PostToolUse`).

**Jamais en session — runner d'evals seulement** : `claude/` est aussi déclaré plugin (`.claude-plugin/plugin.json`, nom `dotfiles`) pour la seule cible de `claude plugin eval` (≥ 2.1.269, cf. [ADR-0016](../adr/0016-moteur-evals-runner-officiel-mono-tour-driver-maison-interviews.md)). Ce manifest n'est lu que par le runner ou `--plugin-dir` ; les symlinks `~/.claude/` ne le voient pas. Les corpus au format du runner vivent sous `claude/evals/<artefact>/` (cas `case.yaml`), à côté des corpus maison pilotés par `claude/evals/drive-session.py` (interviews multi-tours, variation du CLAUDE.md global).

---

## Commands vs Skills vs Agents — quand utiliser lequel

- **Command** : geste rituel court qui doit s'exécuter **en contexte principal** (ex. `/progress`, `/catchup`). Le rapport ou la décision doit rester visible pour l'utilisateur.
- **Skill** : workflow spécialisé invoqué par description, avec plusieurs étapes et potentiellement ses propres ressources (ex. `code-mentor`, `dp-coach`).
- **Agent** : délégation avec contexte isolé — utile quand la tâche génère beaucoup de tokens qu'on ne veut pas polluer le contexte principal (ex. `tech-watch`, dans lequel la skill du même nom fork : une trentaine de pages ouvertes par veille, et un serveur MCP connecté le temps du run seulement).

Règle : migrer par **nécessité**, pas par conformité à un pattern.

---

## Composants actuels

**Commands** (7) :
- `adr` — crée un ADR atomique (mode interview ou capture), avec supersession bidirectionnelle
- `catchup` — reconstruit le contexte de travail après `/clear` ou reprise de session
- `grill` — revue adverse d'un PRD/PLAN avant gel ; lève implicites et tensions, ne modifie aucun artefact
- `immunize` — consolide `lessons-inbox.md` : promeut les patterns récurrents, archive le bruit
- `planning` — génère PLAN.md (architecture cible + phases) à partir de PRD + CLAUDE.md
- `prd` — interview structurée produisant un PRD (canvas canonique de 11 sections)
- `progress` — sauvegarde un checkpoint d'avancement dans `progress.md` (human-in-the-loop) et le commite sur la même confirmation, sans pousser ; fenêtre glissante de 3 checkpoints, le surplus part tel quel dans `tasks/progress-archive.md`

> Quatre commands ont un sous-dossier compagnon `commands/<name>/evals/` (corpus de tests A→B→A — interne au repo, non symlinké) : `adr`, `grill`, `planning`, `prd`. Une command qui a besoin d'assets runtime (`reference/`, progressive disclosure) devient une skill : le dossier est l'unité de symlink et l'invocation explicite `/<name>` est conservée (précédents : `claude-md`, 2026-09 ; `tech-watch`, 2026-10, qui a aussi remplacé le trio command + agent `tech-watch-scorer` + script `fetch-sources.py` par une skill forkant dans un agent à serveur MCP inline).

### Ajouter une command — checklist multi-fichiers

Créer une command touche **quatre lieux**. En oublier un laisse une dérive silencieuse (command absente d'un bootstrap neuf, ou doc périmée). À refaire à chaque ajout :

1. **Source** — écrire `claude/commands/<name>.md` (+ `commands/<name>/evals/` si corpus de tests).
2. **Symlink** — déclarer la ligne `link` dans `install.sh`, puis créer le symlink effectif (`ln -sfn`).
3. **README racine** — ajouter `<name>` à la ligne `**Commands**` de `README.md` (listing nominal court).
4. **README claude** — ajouter une puce `<name> — <glose d'une ligne>` à la liste `**Commands** (N)` de ce fichier, **incrémenter le compteur `(N)`**, et étendre la note des sous-dossiers compagnons si la command a un `evals/`.

Test de parité (sortie vide = OK) :

```bash
diff <(ls claude/commands/*.md | xargs -n1 basename | sed 's/\.md$//' | sort) \
     <(grep -oP 'commands/\K[a-z-]+\.md' install.sh | sed 's/\.md$//' | sort -u)
```

### Ajouter une skill — checklist multi-fichiers

Une skill est un **dossier** (`skills/<name>/SKILL.md`), pas un fichier — sinon les quatre lieux sont les mêmes qu'une command. En oublier un laisse la même dérive silencieuse :

1. **Source** — écrire `claude/skills/<name>/SKILL.md` (frontmatter `name`/`description` + corps). Le dossier entier est l'unité ; les assets compagnons y vivent — sauf le corpus d'evals, qui vit sous `claude/evals/<name>/` (eval dir du plugin, cf. Principes de chargement ; en cas de collision de nom, suffixer — `claude-md-skill/`, le dossier `claude-md/` étant le corpus du CLAUDE.md global).
2. **Symlink** — déclarer la ligne `link` du **dossier** dans `install.sh` (bloc Skills), puis créer le symlink effectif (`ln -sfn`).
3. **README racine** — ajouter `<name>` à la ligne `**Skills**` de `README.md` (listing nominal court).
4. **README claude** — ajouter une puce `<name> — <glose>` sous la famille pertinente de la liste `**Skills** (N)` de ce fichier, et **incrémenter le compteur `(N)`**.

Test de parité (sortie vide = OK) :

```bash
diff <(ls -d claude/skills/*/ | xargs -n1 basename | sort) \
     <(grep -oP 'skills/\K[a-z-]+' install.sh | sort -u)
```

**Skills** (8) :

Cadrage :
- `claude-md` — interview structurée produisant un CLAUDE.md projet (détection d'instance Cruft/PRD) ; invocation explicite `/claude-md`, parcours alternatifs dans `reference/` (progressive disclosure)

Couche learning, non-overlap (cf. [responsibility-matrix](../docs/methodology/responsibility-matrix.md), section Couche learning) :
- `teach` — enseigne un concept/compétence ; colonne vertébrale stateful (workspace dédié, human-triggered)
- `code-mentor` — déchiffre du code *existant* par questionnement socratique ; produit des flashcards Anki
- `coach-pedagogique` — accompagne la *livraison* d'un vrai artefact par scaffolding dégressif (niveaux 1-4)
- `dp-coach` — drille une sous-compétence par exécution + analyse déterministe du code (deliberate practice)
- `feynman-mentor` — vérifie la compréhension par explication : l'utilisateur énonce, Claude-candide signale les trous sans les combler (cf. [ADR-0012](../adr/0012-feynman-mentor-niche-verification-par-explication.md))

Revue :
- `code-review` — première passe sur le diff (bugs, sécurité, invariants, conventions) ; **surcharge** la bundled, lancée par Claude avant une PR, en sous-agent ; signale sans appliquer (cf. [ADR-0019](../adr/0019-revue-de-code-autonome-triage-delegue.md))

Veille :
- `tech-watch` — veille technologique sur un sujet : une requête par outil (arXiv, GitHub, YouTube via le serveur MCP, puis `WebSearch` par tiers de domaines), sources primaires d'abord, filtre on-topic, enrichissement budgété (10 `WebFetch`, dates `unverified` sinon), grille autorité / fraîcheur / engagement, rapport Markdown en anglais dans `~/tech-watch/tech-watch-<slug>-<date>.md`. Déclenchée par description, FR ou EN (« fais-moi une veille sur X ») ; `context: fork` + `agent: tech-watch` (cf. Agents). Références dans `references/` (`sources.yaml`, `scoring-criteria.md`, `report-template.md`) ; corpus d'evals `claude/evals/tech-watch/` ; plan et constats `tasks/tech-watch-2026-10/`

**Agents** (2) :
- `tech-watch` — environnement d'exécution de la skill `tech-watch`, ne pas déléguer directement ; outils `mcp__tech-watch__*, WebSearch, WebFetch, Read, Write, Edit`, `model: opus` (tarif, règles validées sur Opus), `effort: medium` ; serveur MCP déclaré inline (voir ci-dessous), connecté le temps du run seulement — s'il est injoignable ou si le token manque, les outils sont absents sans erreur et la skill passe en mode dégradé. Écrit dans `~/tech-watch/`, d'où `Edit(~/tech-watch/**)` dans `permissions.allow`. Limite assumée (K11) : le dossier est un chemin **littéral** `/home/martin/tech-watch/` dans le corps de l'agent, qui n'a ni Bash ni `$HOME` pour résoudre `~` ; sur une machine où l'utilisateur n'est pas `martin`, la règle `~/…` et le chemin divergent (prompt ou refus d'écriture) — adapter la ligne de l'agent à la main, ou nommer un autre dossier dans la demande
- `dbt` — modélisation dbt dans le projet courant ; outils `Read, Grep, Glob, Edit, Write` + `mcp__dbt-enveloppe__*`, **pas de Bash** : dbt n'est joignable que par le serveur ci-dessous. Corps = blocs de `tasks/dbt-agent-2026-10/spec.md` copiés tels quels (test de synchronisation `mcp/dbt-enveloppe/tests/test_agent_sync.py`). `permissions.allow` sur tous les outils sauf `dbt_build`, seul à écrire dans l'entrepôt : le mode auto en refusait certains (`evals/dbt/README.md`)

**Serveurs MCP** (2) :
- `tech-watch` — déclaré inline dans `agents/tech-watch.md` : `stdio`, `sh -c 'API_ACCESS_TOKEN="${TECH_WATCH_MCP_TOKEN:?…}" exec uvx --exclude-newer "3 days" mcp-proxy@0.13.0 <url>/sse'` (`mcp-proxy` transforme `API_ACCESS_TOKEN` en en-tête `Authorization: Bearer`, ce qui garde le token hors de la ligne de commande visible par `ps`), passerelle vers le serveur SSE sur Cloud Run (`europe-west1`, projet `mcp-servers-prod`) ; trois outils de recherche (arXiv, GitHub, YouTube). Code **hors dotfiles** : dépôt privé [`GMartin-Data/tech-watch-mcp`](https://github.com/GMartin-Data/tech-watch-mcp) (`~/mcp-server-code`, unité de déploiement avec son Dockerfile — décision D1 de `tasks/tech-watch-2026-10/plan.md`). **Endpoint public protégé par bearer** (depuis le 2026-10-11, [ADR-0017](../adr/0017-bearer-serveur-mcp-tech-watch-passerelle-stdio.md)) : le serveur rejette en 401 toute requête HTTP sans `Authorization: Bearer <TECH_WATCH_MCP_TOKEN>`, fail-closed si la variable manque côté serveur. L'URL versionnée dans ce repo public est donc inoffensive. Le token vit dans `~/.zshrc.local` (600, hors repo, sourcé par `zsh/.zshrc`), jamais dans l'agent : `${VAR}` n'est pas expansé dans le frontmatter d'un agent (sondé sur le montage K12, 2026-10-11), c'est le shell de `sh -c` qui l'expanse — même astuce que `$HOME` pour `dbt-enveloppe`. Conséquences : Claude Code lancé hors d'un shell qui a sourcé la variable (app desktop, extension IDE, routine remote) = outils absents, mode dégradé ; rotation = variable Cloud Run + `~/.zshrc.local` sur chaque machine ; le connecteur claude.ai de la phase 0 ne fonctionne plus (pas d'en-tête statique possible). Coût borné en plus : `max-instances 2`, alerte budget 10 €/mois sur le projet
- `dbt-enveloppe` — déclaré inline dans `agents/dbt.md` (stdio, `sh -c 'exec uv run --project "$HOME/.claude/mcp/dbt-enveloppe" --no-sync dbt-enveloppe-mcp'`) ; impose l'appel dbt canonique, vérifie la sortie, ne renvoie que l'utile ; cible le projet de `CLAUDE_PROJECT_DIR` avec le dbt de ce projet (`uv run --no-sync`). « Parse sur l'état courant » = empreinte (taille, mtime) de **tout** fichier non caché du projet hors les répertoires de sortie dbt (`target-path`, `log-path`, `packages-install-path`, lus comme dbt les résout : env `DBT_ENGINE_*`, puis `dbt_project.yml`, puis `target/`, `logs/`, `dbt_packages/`) : toute écriture tierce dans l'arbre pendant une session force un nouveau `dbt_parse` (fail-closed, délibéré — ne pas écrire de journaux dans le projet pendant qu'un agent tourne). Un seul subagent `dbt` à la fois : le serveur inline est partagé par nom entre subagents concurrents, le premier qui finit tue celui des autres. `install.sh` crée son `.venv` par `uv sync --frozen`. Plan et constats : `tasks/dbt-agent-2026-10/plan.md` ; bilan (ce qui marche, écarts avec la spec, table T0–T21) : `tasks/dbt-agent-2026-10/livrable.md`

**Rules** (3) : `python.md`, `dbt-sql.md`, `terraform.md`. En ajouter une = fichier dans `rules/` + ligne `link` dans `install.sh`

**Hooks** (5) — les quatre PreToolUse portent `onFailure: "block"` (Claude Code 2.1.295 ou plus) : si l'un plante, manque ou expire, l'appel est refusé. Si `protect_env.py` casse, Claude ne peut plus rien lire ni modifier : réparer à la main :
- `block-force-push.sh` — PreToolUse sur **tout** Bash (sans `if`, qui manquerait `git -C <dossier> push`) : bloque un push qui force, supprime ou réplique une ref distante (`--force`, `--force-with-lease`, `-f`, `+ref`, `--delete`, `-d`, `:ref`, `--mirror`, `--prune`), y compris une option abrégée (`--delet`) ; laisse passer le texte cité, les commentaires et le contenu d'un heredoc, sauf si la commande contient de quoi les exécuter (`sh`, `bash`, `trap`, `xargs`…). Ne voit ni un script lancé ni un alias git. Tests : `hooks/tests/test_hooks.py`, comme `block-rm-rf.sh` et `ruff-check.sh`
- `block-rm-rf.sh` — PreToolUse sur **tout** Bash (sans `if`, qui manquerait `sh -c`, `find -exec` et `/bin/rm`) : bloque la suppression récursive par `rm` (`-r`, `-R`, `--recursive`), où que soit le mot `rm` hors guillemets, donc aussi `aws s3 rm --recursive` et `gsutil rm -r` ; `-f` seul et `git rm` passent. Texte cité et heredocs : même règle, et même code de lecture, que `block-force-push.sh`. Ne voit ni `find -delete` ni le contenu d'un script lancé
- `block-dbt.sh` — PreToolUse sur **tout** Bash (sans `if`, qui manquerait `uv run dbt`) : bloque dbt en position de commande (y compris derrière `if`/`do`/`!` ou une redirection), derrière un lanceur (`uv run`, `python -m`, `sh -c`, `timeout`…) ou par chemin (`…/dbt`) ; laisse passer le texte cité (`git commit -m "… dbt …"`, `grep "ls|dbt"`), `dbt-enveloppe`, et les arguments d'un programme inerte derrière un lanceur (`uv run pytest -k dbt`, `ruff`, `mypy`, `pyright`, `pre-commit`) — derrière `python`/`sh`, tout jeton reste inspecté (fail-closed). Message renvoyé à Claude : déléguer au subagent `dbt`, ou demander à l'utilisateur un `! uv run dbt deps` ; en cas de faux positif (le mot n'est qu'un argument ou du texte de script), écrire le fichier avec Write ou un heredoc de `cat`, puis le lancer. Doublé par `"Bash(dbt *)"` dans `permissions.deny`. Tests : `mcp/dbt-enveloppe/tests/test_block_dbt_hook.py`
- `protect_env.py` — PreToolUse (Bash/Read/Edit/Write) sur `.env`
- `ruff-check.sh` — PostToolUse sur Write/Edit d'un `.py` : renvoie à Claude les erreurs de `ruff check`, rien si le fichier est propre

---

## Conventions de symlink

| Type | Stratégie | Raison |
|---|---|---|
| `CLAUDE.md`, `settings.json` | Individuel | Fichiers uniques |
| Commands, hooks, rules, agents | Individuel | Le dossier cible peut contenir des fichiers gérés par Claude Code |
| Skills, agent-memory | Dossier entier | Contrôle complet du contenu côté dotfiles |
| Serveurs MCP | Dossier entier | Projet uv autonome (`pyproject.toml`, `uv.lock`, `.venv` local ignoré par git) |

### Désinstaller l'agent dbt

`install.sh` crée les liens, il ne les retire jamais. Pour revenir en arrière :

1. **Dotfiles** : `git revert -m 1 <sha du merge commit de feat/dbt-agent>` — un
   seul commit, réversible ; il restaure `settings.json` (hook `block-dbt.sh`,
   `deny "Bash(dbt *)"`, `allow` sur les outils `dbt-enveloppe`), `install.sh`, ce
   README, et supprime `agents/dbt.md`, `hooks/block-dbt.sh`, `mcp/dbt-enveloppe/`.
2. **Liens et venv** (hors git) :
   `rm ~/.claude/agents/dbt.md ~/.claude/hooks/block-dbt.sh ~/.claude/mcp/dbt-enveloppe`
   (trois liens symboliques, pas des dossiers) puis
   `rm -rf ~/dotfiles/claude/mcp/dbt-enveloppe/.venv` si le dossier ignoré a survécu au revert.
3. **Hors repo, sans urgence** : `~/dbt-agent-testbed/`, `~/dbt-agent-testbed-results/`,
   les cibles `dev`/`ro`/`broken` de `~/.dbt/profiles.yml`, les clés
   `~/.snowflake/keys/dbt_agent_*.p8`, et côté Snowflake les deux utilisateurs,
   les deux rôles, `DBT_AGENT_DEV` et `DBT_AGENT_WH`.

Les pièces sont indépendantes : retirer seulement le hook et la règle `deny`
rend dbt à la conversation principale sans toucher l'agent ; retirer seulement
`agents/dbt.md` (et son lien) garde le hook et le serveur.

---

## Mémoire des subagents

`agent-memory/` est une mémoire **custom versionnée**, distincte de l'auto memory native de Claude Code (qui vit dans `~/.claude/projects/<project>/memory/` et n'est pas portable).

Chaque subagent stateful a son sous-dossier. Le chemin de `MEMORY.md` doit être **explicite** dans le prompt du subagent. Détails et convention de curation : [`agent-memory/README.md`](agent-memory/README.md).

---

## Évolutions possibles

- Rules additionnelles (Dockerfile, YAML CI, etc.)
- Utiliser `@import` dans les `CLAUDE.md` projet pour référencer des docs partagées
