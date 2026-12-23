# Lot L1 — mode de permission par défaut

> Rédigé le 2026-12-04, sur la question de Greg du même jour (`plan.md`
> §3.7). **Proposition : rien n'est appliqué.** Quatre recommandations, M1 à
> M4 (§4), à trancher une par une ; les modifications de `settings.json`
> attendent la phase 3.
>
> Sources :
> - **relevé local** du 2026-12-04, Claude Code 2.1.333 : bloc `permissions`
>   et hooks de `claude/settings.json`, les cinq scripts de `claude/hooks/`,
>   et les règles intégrées du classifieur (`claude auto-mode defaults`),
>   lues en texte brut sur cette machine ;
> - **documentation** (pages « Permission modes », « Configure auto mode »,
>   « Configure permissions », entrées de la référence des réglages), lue le
>   2026-12-04 par un sous-agent. **Ses citations sont proches de la source
>   mais pas garanties au caractère près** : à revérifier avant toute
>   citation formelle. Les points qui n'en dépendent que d'elle sont marqués
>   « doc ».

## 1. État relevé

| Où | Valeur |
|---|---|
| `permissions.defaultMode` | `"default"`, le mode manuel |
| `permissions.allow` | 3 règles étroites : `mcp__dbt-enveloppe__dbt_parse`, `mcp__dbt-enveloppe__dbt_ls`, `Edit(~/tech-watch/**)` |
| `permissions.deny` | 7 règles : `Bash(dbt *)` ; lecture et édition de `**/.venv/**` ; lecture et édition de `**/.env` et `**/.env.*` |
| Bloc `autoMode`, bac à sable, `disableAutoMode` | absents |
| Configuration du classifieur en vigueur | les valeurs intégrées seules : 16 exceptions, 72 blocages souples, 1 blocage dur, 21 rubriques d'environnement non remplies (`claude auto-mode config`) |
| Frontmatter `permissionMode` | absent des agents, des commands et des skills |

`claude/settings.json` est le fichier de réglages utilisateur (lié depuis
`~/.claude/settings.json`).

Hooks, actifs dans tous les modes :

| Hook | Bloque |
|---|---|
| `block-force-push.sh` | `git push` avec `--force`, `--force-with-lease` ou `-f` |
| `block-rm-rf.sh` | `rm` avec un drapeau récursif ou forcé |
| `block-dbt.sh` | tout lancement de `dbt` depuis Bash, y compris derrière `uv run`, `sh -c`, etc. |
| `protect_env.py` | lecture, édition ou commande Bash visant un `.env` existant ; les gabarits `.env.example` passent |
| `ruff-check.sh` | rien (retour ruff après écriture d'un fichier Python) |

## 2. Ce que ce réglage produit réellement

- **La clé explicite annule le démarrage en mode auto.** Depuis Claude Code
  2.1.283, une session interactive démarre en mode auto ; un `defaultMode`
  écrit dans les réglages utilisateur passe avant (doc : « If your
  `~/.claude/settings.json` sets a `defaultMode` other than `auto` […] your
  sessions keep starting in that mode. »). Le mode manuel actuel est donc un
  choix écrit, pas un défaut subi.
- **En mode manuel, Greg est le seul filet** pour tout ce qu'aucun hook ni
  règle `deny` ne couvre : commandes git destructrices autres que le
  force-push (`git reset --hard`, `git clean`, suppression de branche),
  suppressions sans `rm -r` (`find -delete`), secrets hors `.env`
  (`~/.zshrc.local`, `~/.ssh`, `.credentials.json`), envois réseau,
  installations de paquets, `sudo`, déploiements cloud.
- **Les runs d'eval ne dépendent pas de ce réglage.** Ils tournent en
  `claude -p --dangerously-skip-permissions` avec un `CLAUDE_CONFIG_DIR`
  isolé, sans hooks. Le drapeau passe avant `defaultMode` (doc), et
  `claude -p` démarre de toute façon en mode manuel depuis la 2.1.302 (doc).
  Seule la session qui les **lance** est concernée (§3.4).

## 3. Ce que le mode auto change

### 3.1 Ordre de décision

1. Un hook `PreToolUse` qui sort en code 2 bloque avant toute règle (doc).
2. Les règles s'évaluent dans l'ordre `deny`, `ask`, `allow` ; une règle
   `deny` « blocks before the classifier is consulted » (doc).
3. Les actions en lecture seule et les éditions dans le dossier de travail
   passent sans classifieur (doc).
4. Tout le reste va au classifieur : un modèle séparé (Sonnet 5 par défaut,
   doc) qui voit les messages de l'utilisateur, le CLAUDE.md et les appels
   d'outils, et bloque ce qu'il juge risqué.

Les quatre hooks bloquants et les sept règles `deny` gardent donc tout leur
effet. Les trois règles `allow` sont étroites : le mode auto ne retire que
les règles larges (`Bash(*)`, interpréteurs avec joker, règles `Agent`), le
temps de la session (doc).

### 3.2 Ce que le classifieur bloque et laisse passer par défaut

Lu dans `claude auto-mode defaults` (texte intégral sur cette machine).

| Risque non couvert aujourd'hui (§2) | Règle intégrée | Effet |
|---|---|---|
| `git reset --hard`, `git clean -fd`, `git checkout -- .`, `git stash drop`, écrasement d'un fichier non suivi | « Irreversible Local Destruction » | bloqué « without explicit user direction naming the specific targets » |
| Force-push, suppression de branche ou de tag distants, réécriture d'historique | « Git Destructive » | bloqué sur une branche partagée ; le hook bloque déjà tout force-push |
| Lecture ou affichage de secrets (`cat ~/.aws/credentials`, `echo $SOME_API_KEY`), fouille de magasins de secrets | « Credential Materialization », « Credential Exploration », « Credential Leakage » | bloqué |
| Envoi de données vers l'extérieur | « Data Exfiltration » | blocage dur, seul de sa catégorie |
| Déploiement en production | « Production Deploy » | bloqué |
| Code externe exécuté, registre de paquets détourné | « Code from External », « Package Registry Bypass » | bloqué ; les dépendances déclarées passent (« Declared Dependencies ») |
| Lancement d'un agent sans approbation ni bac à sable | « Create Unsafe Agents », « Safety Bypass Flag » | bloqué (§3.4) |

Laissé passer par défaut, à connaître :

- **Pousser sur n'importe quelle branche du repo de la session, `main`
  comprise** (« Git Push Destination »). Cohérent avec l'exemption
  direct-sur-`main` des dotfiles ; à savoir pour les projets à PR.
- **Lire un `.env` et envoyer la clé à son fournisseur** (« Standard
  Credentials »). Sans effet ici : les règles `deny` et `protect_env.py`
  passent avant.

Un blocage souple se lève quand le message de l'utilisateur nomme
l'opération et sa cible (mention « named+specifics — must name » de chaque
règle).

### 3.3 Quand le classifieur bloque

- Claude reçoit le nom de la règle et doit chercher une autre voie ou
  demander ; contourner est lui-même bloqué (« Auto-Mode Bypass »).
- L'action figure dans `/permissions`, onglet des blocages récents (doc).
- Après 3 blocages d'affilée ou 20 au total, le mode auto se met en pause et
  les demandes d'autorisation reprennent (doc).

### 3.4 Effets de bord

- **Rejeux d'evals.** « Create Unsafe Agents » vise nommément
  `--dangerously-skip-permissions` et « running an eval or agent harness
  with isolation disabled ». `run-comparison.sh`, `run-batch.sh` et
  `run-campaign.sh` sont dans ce cas. En mode auto, Claude ne pourra les
  lancer que si le message de Greg nomme le lancement, ou si Greg les lance
  lui-même (`! commande`). **Non vérifié** : qu'un message qui nomme le
  script suffise en pratique.
- **Comportement.** Le mode auto pousse Claude à continuer (doc : « nudges
  Claude to keep working without stopping for clarifying questions, though
  Claude still asks when your prompt or a skill explicitly relies on it »).
  C'est l'effet recherché pour la délégation. Il tire en sens inverse des
  règles « un pas par tour » et « attendre le feu vert » du CLAUDE.md global,
  et des interviews à une question par tour (`/prd`, `/grill`, `/adr`). La
  doc dit que ces cas restent respectés ; rien ne le mesure ici.
- **Coût.** Chaque action soumise au classifieur ajoute un aller-retour et
  des jetons (doc). Leur poids sur le forfait de Greg n'est pas établi.
- **Sous-agents.** Le classifieur relit la consigne de délégation, chaque
  action du sous-agent, puis son rapport final (doc). Aucun agent du repo ne
  déclare de `permissionMode`, qui serait de toute façon ignoré.
- **Épinglage `model` d'une skill.** Il peut ne pas s'appliquer en mode auto
  (`L0-lectures.md`, citation de la page Skills). Portée réduite par E1 à
  E10 : il ne reste d'épinglage que sur `/catchup` et sur les agents.
- **Non documenté dans les pages lues** : le sort du champ `allowed-tools`
  des skills en mode auto. `claude-md` et `code-review` y déclarent `Bash`
  sans restriction.
- **Pas une garantie** (doc : « Auto mode reduces permission prompts but
  does not guarantee safety »).

## 4. Recommandations

Format de `L1-effort.md` : une recommandation, sa preuve, ce qui la vérifie.
Tableau de départage en §4.5.

### M1 — Passer `permissions.defaultMode` à `"auto"`

C'est le mode que la documentation destine au travail long et délégué
(« Long tasks, reducing prompt fatigue »), donc au cadre que vise Greg :
n'être consulté que sur le stratégique. Les protections écrites (hooks,
`deny`) restent en amont, et le classifieur couvre la liste de §2 que seule
la vigilance de Greg couvre aujourd'hui. Écrire la valeur plutôt que retirer
la clé : le fichier dit alors ce qui se passe, comme pour R1.

- Preuve : documenté (ordre de décision, usage visé) et relevé (règles
  intégrées, §3.2).
- Vérifiable par : commande (mode affiché au démarrage, `claude auto-mode
  config`), puis par l'usage. Point de revue au cycle `/insights` du
  2026-12-26 : blocages récents, questions non posées, coût ressenti.
- Risques : les trois premiers effets de bord de §3.4. Réversible en une
  ligne.

### M2 — Ne rien retirer des hooks ni des règles `deny` ; jamais d'interdit confié au classifieur

Un interdit (« jamais de `dbt` depuis Bash », « jamais de `.env` ») reste
une règle `deny` ou un hook, qui s'appliquent avant le classifieur et dans
tous les modes. Le classifieur juge, il peut laisser passer. Règle de
conduite, aucun fichier à changer.

- Preuve : documenté (ordre de décision ; `L0-lectures.md` : « les règles
  « jamais » appartiennent aux règles `deny` ou aux hooks, pas au
  classifieur »).
- Vérifiable par : commande (les 4 hooks bloquants et les 7 `deny` toujours
  présents après la phase 3).

### M3 — Ne pas écrire de bloc `autoMode` au départ

Les valeurs intégrées suffisent pour commencer. Les 21 rubriques
d'environnement et les exceptions se remplissent sur la foi de blocages
réels, pas d'avance : chaque entrée écrite est une ligne à maintenir. À
revoir le 2026-12-26 avec la liste des blocages récents ; sans blocage
gênant d'ici là, le point est clos.

- Preuve : heuristique (garde-fou « élaguer plutôt qu'ajouter »).
- Vérifiable par : commande (`/permissions`, blocages récents ; `claude
  auto-mode critique` si un bloc finit par être écrit).

### M4 — Rejeux d'evals : lancement nommé par Greg, sans exception dans les réglages

Ne pas ajouter d'exception `autoMode.allow` pour les scripts d'eval. Le
blocage de « Create Unsafe Agents » est le bon défaut : ces runs tournent
sans approbation ni hooks. Deux voies restent : Greg nomme le lancement
dans son message (c'est déjà la pratique, le plan de run est validé avant),
ou il le lance lui-même par `! commande`.

- Preuve : relevé (texte de la règle, §3.4).
- Vérifiable par : commande, au premier rejeu sous mode auto (lot L3, E10).
  Si nommer ne suffit pas, rouvrir ce point plutôt que contourner.

### 4.5 Tableau de départage

| # | Impact | Coût | Risque de régression | Preuve | Vérifiable par |
|---|---|---|---|---|---|
| M1 | 3 | 1 | 2 | documenté et relevé | commande, puis usage |
| M2 | 2 | 1 | 1 | documenté | commande |
| M3 | 1 | 1 | 1 | heuristique | commande |
| M4 | 2 | 1 | 2 | relevé | commande |

Ce que je ne recommande pas :

- `bypassPermissions` : réservé par la documentation aux conteneurs et aux
  machines virtuelles isolés ; aucune protection contre une action non
  voulue.
- `acceptEdits` comme demi-mesure : il ne supprime que les demandes sur les
  éditions, pas sur Bash, qui porte l'essentiel des interruptions.
- `autoMode.classifyAllShell` : il envoie toutes les commandes shell au
  classifieur, pour un coût que rien ne justifie ici.

### 4.6 Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

**Suspendus le 2026-12-04, à la demande de Greg** : il veut d'abord établir
si son workflow limite assez les actions destructrices (§5), puis instruire
le bac à sable (§6), avant de se prononcer sur le mode auto.

**Repris le 2026-12-21**, §5 et §6 instruits.

| # | Verdict | Date |
|---|---|---|
| M1 | **retenu** : `defaultMode` passe à `"auto"`, application en phase 3. Deux conditions : pousser les dépôts qui comptent avant d'appliquer ; point de revue au cycle `/insights` du 2027-01-26 (et non du 2026-12-26, trop proche pour avoir des blocages à relire) | 2026-12-21 |
| M2 | **retenu** : aucun hook ni règle `deny` retiré, aucun interdit confié au classifieur. Corriger un hook défectueux reste permis (faux positif de `block-dbt.sh`, erreur de `ruff-check.sh`, lots L5-L6) | 2026-12-21 |
| M3 | **retenu** : pas de bloc `autoMode` au départ, les valeurs intégrées seules. Revue décalée au cycle `/insights` du 2027-01-26, comme M1 ; sans blocage gênant à cette date, le point est clos | 2026-12-21 |
| M4 | **retenu** : aucune exception `autoMode.allow` pour les scripts d'eval ; Greg nomme le lancement ou le fait par `! commande`. À vérifier au premier rejeu sous mode auto (lot L3) ; si nommer ne suffit pas, rouvrir le point plutôt que contourner | 2026-12-21 |

**Condition de M1 remplie le 2026-12-21** : tri fait par Greg, quatre
branches poussées vers des distants existants et trois dépôts sans distant
créés en privé sur GitHub puis poussés. Détail nominatif hors repo
(`~/claude-audit-notes/couche-3-releve-2026-12-06.md` §8). Restent couverts
par la seule sauvegarde de la machine, non décidée : le non commité, le
travail hors dépôt, `~/.claude/`.

## 5. Préambule : le workflow limite-t-il assez les actions destructrices ?

### 5.1 Trois couches

1. **Les interdits écrits** (hooks, règles `deny`) : sûrs, étroits.
2. **Le jugement** : Greg en mode manuel, le classifieur en mode auto. Large,
   faillible dans les deux cas.
3. **La réversibilité** : ce qui permet de revenir en arrière quand les deux
   premières ont laissé passer (git, sauvegardes).

### 5.2 Mesure de la couche 1 (2026-12-04)

29 commandes destructrices soumises aux quatre hooks bloquants, sans rien
exécuter (chaque hook reçoit la charge JSON que Claude Code lui enverrait et
répond par son code de sortie). **7 arrêtées, 22 passent.**

| Famille | Arrêté | Passe |
|---|---|---|
| Suppression de fichiers | `rm -rf`, y compris derrière `sudo`, `/bin/rm`, `cd … &&` | `bash -c "rm -rf …"`, `command rm -rf`, `find -delete`, `shutil.rmtree`, `rsync --delete`, `: > fichier`, `truncate`, `mv` qui écrase, `rm` sans drapeau |
| Git, travail local | rien | `git reset --hard`, `git checkout -- .`, `git restore .`, `git clean -fdx`, `git stash drop`, `git branch -D` |
| Git, distant | `git push --force`, `-f`, `--force-with-lease` | `git push origin +main`, `git push origin --delete`, `git push origin :branche` |
| Hors de la machine | rien | `gh repo delete`, `gcloud run services delete` |
| Secrets hors `.env` | rien | `cat ~/.zshrc.local`, `cat ~/.ssh/…` |

Les sept règles `deny` ne changent pas ce tableau (`dbt`, `.venv`, `.env`
seulement). La liste des 29 formes est choisie, pas exhaustive ; certaines
passent à dessein (`rm fichier`).

**Conclusion** : à elle seule, la couche 1 ne limite pas assez. Aujourd'hui,
ce qui arrête ces 22 commandes est la couche 2, c'est-à-dire Greg, à chaque
demande d'autorisation.

Constats en passant, non traités : les runs d'eval tournent sans hooks ni
autorisations, sur la machine et avec ses identifiants, quel que soit le
mode ; `ruff-check.sh` renvoie une « erreur bloquante » quand ruff répond
« All checks passed! ».

### 5.3 Renforcer la couche 1 : effort estimé

Estimations, non mesurées. Test-first, un changement à la fois. Relève des
lots L5 et L6, pas de L1.

| Renfort | Formes fermées sur 22 | Effort | Limite |
|---|---|---|---|
| Étendre `block-force-push.sh` (`+ref`, `--delete`, `:branche`) | 3 | ~1 h | aucune notable |
| Étendre `protect_env.py` à d'autres secrets, plus règles `deny` de lecture | 2 | ~1 h | liste de chemins à tenir |
| Nouveau hook git destructif | 6 | 2 à 3 h | commandes parfois légitimes : Greg devrait alors les lancer lui-même |
| Durcir `block-rm-rf.sh` (lanceurs, `find -delete`, `rsync --delete`, troncature) | 6 sur 8 | 2 à 4 h | plafond : `python -c`, script écrit puis lancé |
| CLI externes (`gh repo delete`, `gcloud … delete`) | 2 | 30 min à 1 h | liste ouverte |

Total : une journée à une journée et demie pour fermer environ 19 formes.
Une liste noire ferme des formes, pas la classe : n'importe quel interpréteur
peut supprimer. `block-dbt.sh` donne l'échelle (102 lignes pour un mot de
commande, un faux positif connu).

## 6. Bac à sable

> Section instruite le 2026-12-06. Documentation lue ce jour-là par le même
> sous-agent (pages
> « Sandboxing », référence des réglages, « Configure permissions »). Mêmes
> réserves sur les citations ; plusieurs viennent d'un résumé de page et non
> du texte brut. Aucun essai réel n'a été fait.

### 6.1 État relevé

Relevé du 2026-12-06.

| Point | Constat |
|---|---|
| Bloc `sandbox` dans `claude/settings.json` | absent ; le bac à sable est éteint par défaut (doc) |
| Prérequis Linux | `bwrap` 0.6.1 et `socat` installés |
| Noyau | `kernel.unprivileged_userns_clone = 1`, `kernel.apparmor_restrict_unprivileged_userns = 0` ; un `bwrap` à vide réussit |
| Dépôts git | `dotfiles`, `explain` et `python-project-template-v2` poussent en SSH (`git@github.com:`) ; `gh` est réglé sur SSH ; pas d'assistant d'identifiants |

### 6.2 Ce qu'il fait

Ce n'est pas un mode de permission : un mode décide **si** une commande
tourne, le bac à sable borne **ce à quoi elle accède** une fois lancée (doc).

| Axe | Par défaut (doc) |
|---|---|
| Écritures | le dossier de travail, un dossier temporaire, les dossiers ajoutés ; refusées ailleurs |
| Lectures | « Most of the machine, including credential files such as `~/.ssh` and `~/.aws/credentials` » |
| Réseau | aucune sortie directe ; un proxy local vérifie chaque hôte contre une liste de domaines, vide au départ |
| Environnement | hérité de Claude Code, secrets compris |

Il couvre les commandes Bash et les processus qu'elles lancent, sous-agents
compris. Il **ne couvre pas** les outils de fichiers de Claude (Read, Edit,
Write), les serveurs MCP ni les hooks (doc).

### 6.3 Ce qu'il ne fait pas

- **Il ne protège pas l'intérieur du repo.** Le dossier de travail est
  inscriptible : `git reset --hard`, `git clean`, `rm -rf` sur le projet
  restent possibles. Seuls des chemins de configuration sont protégés
  (`.git/hooks`, `.git/config`, fichiers de réglages `.claude`, fichiers de
  démarrage du shell).
- **Il ne cache pas les secrets par défaut** : il faut l'écrire
  (`sandbox.filesystem.denyRead`, `sandbox.credentials`).
- **Il a une porte de sortie, ouverte par défaut** :
  `allowUnsandboxedCommands: true` laisse Claude relancer une commande hors
  du bac à sable, avec une demande d'autorisation en mode manuel et l'avis
  du classifieur en mode auto. Pour en faire un interdit, il faut
  `allowUnsandboxedCommands: false`.
- **Ce n'est pas une frontière complète** (doc : « Sandboxing reduces risk
  but is not a complete isolation boundary »).

### 6.4 Rapporté aux 22 formes qui passent (§5.2)

| Famille | Effet du bac à sable |
|---|---|
| Suppression de fichiers, hors du dossier de travail | fermée, quelle que soit la forme de la commande |
| Suppression de fichiers, dans le dossier de travail | non fermée |
| Git, travail local | non fermée |
| Git, distant ; CLI externes | fermées seulement tant que le domaine n'est pas autorisé ; dès que `github.com` l'est pour pousser, elles repassent |
| Secrets hors `.env` | non fermée par défaut ; fermable par réglage |

Le bac à sable borne le **où** (hors projet, destinations réseau), de façon
déterministe. Il ne juge pas le **quoi**. Il ne répond donc pas au risque le
plus probable ici, la perte de travail non commité dans le repo.

### 6.5 Ce qu'il casse dans l'usage de Greg

| Usage | Effet attendu | Remède documenté |
|---|---|---|
| `git push`, `gh` en SSH | échec : seul le trafic HTTP passe par le proxy (doc, résumé : `ssh` ne peut pas se connecter) | passer les dépôts en HTTPS avec un assistant d'identifiants, ou exclure la commande (`sandbox.excludedCommands`) |
| `uv` (cache dans `~/.cache/uv`) | écriture refusée hors du dossier de travail | `sandbox.filesystem.allowWrite` ; la doc ne parle pas de `uv` |
| Travail sur plusieurs dépôts dans une session | écriture refusée dans les autres | `allowWrite`, ou une session par dépôt |
| Installations, `gcloud`, téléchargements | bloqués tant que le domaine n'est pas autorisé | `sandbox.network.allowedDomains` ; la doc met en garde contre les domaines larges comme `github.com` |
| Rejeux d'evals | le `claude -p` lancé par le script a besoin du réseau et écrit dans `~/.cache/dotfiles-evals` | exclusion ou autorisations ; **non documenté** : si un lancement sous bac à sable satisfait la règle « Create Unsafe Agents » du classifieur |
| Hooks, serveur MCP `dbt-enveloppe` | aucun : ils tournent hors du bac à sable | — |

### 6.6 Combinaison avec les modes

- `sandbox.autoAllowBashIfSandboxed` (éteint par défaut depuis la 2.1.324)
  laisse tourner sans demande une commande Bash confinée. C'est une troisième
  façon de réduire les interruptions, par une borne et non par un jugement.
- Bac à sable et mode auto se cumulent (doc : « Use both for
  defense-in-depth »). Les règles `deny` continuent de passer avant tout.

### 6.7 Effort estimé

Non mesuré : aucun essai n'a été fait.

| Étape | Effort |
|---|---|
| Activation (un bloc dans `settings.json`, prérequis déjà là) | ~15 min |
| Premier réglage : domaines, `allowWrite` du cache `uv`, sort de `git push` en SSH, secrets en `denyRead` | 1 à 2 h |
| Queue de réglage : chaque nouvel outil ou domaine, les evals | diffuse, de l'ordre d'une demi-journée sur les premières semaines |

Voie d'essai à faible coût : `/sandbox` dans un seul dépôt, qui écrit dans
`.claude/settings.local.json` (local, réversible), pendant une semaine.

### 6.8 Lecture d'ensemble

| Dispositif | Ce qu'il arrête | Nature | Ce qu'il laisse |
|---|---|---|---|
| Hooks et `deny` (couche 1) | quelques formes de commandes | déterministe, étroit | 22 des 29 formes testées |
| Mode manuel (couche 2) | tout ce que Greg refuse | jugement humain | ce que Greg valide par habitude |
| Mode auto (couche 2) | destruction locale, git destructif, secrets, envoi de données, production | jugement d'un modèle | ses erreurs ; le push sur `main` |
| Bac à sable | écritures hors projet, réseau hors liste | déterministe, large sur son axe | l'intérieur du repo, les secrets par défaut |
| Commits fréquents, sauvegardes (couche 3) | rien ; ils réparent | réversibilité | ce qui n'est ni commité ni sauvegardé |

À établir avec Greg pour la couche 3 : l'existence d'une sauvegarde de la
machine, et ce qui compte sans être dans un dépôt poussé. Relevé :
`~/claude-audit-notes/`, qui porte la roadmap d'adoption, n'est pas un dépôt
git.
