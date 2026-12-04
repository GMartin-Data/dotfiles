# L1 — Résultats de la comparaison Opus 5.5 / Fable 5.2

> Runs du 2026-12-04, Claude Code 2.1.333, protocole de `L1-evaluation.md` §6.
> **État : les deux bras sont corrigés (§2, §3). P1 appliquée (§4) : Opus 5.5
> retenu selon la règle. Verdict de Greg, 2026-12-04 : Opus 5.5 par défaut
> (§4.5). Rien n'est appliqué avant la phase 3.**
> Transcripts hors repo : `~/.cache/dotfiles-evals/model-default-2026-12/`.
> Les verdicts de `claude-md` et de `code-review` sont rendus par une session
> Claude qui lit les transcripts : chacun porte la citation qui le fonde, pour
> contrôle par Greg.

## 1. Mécanique

| Point | Constat |
|---|---|
| Coût au transcript | `total_cost_usd` présent dans l'événement `result` de chaque run `claude -p` ; `costUsd` dans le JSON du runner. La commande `cost` fonctionne telle quelle. |
| Modèle | Celui demandé (`claude-opus-5-5`, puis `claude-fable-5-2`) dans l'événement `init` et sur chaque message assistant des 10 runs `claude -p` ; `modelOverride` conforme dans les deux JSON du runner. |
| Effort des runs `claude -p` | `high` sur les 10 runs. Le transcript `stream-json` ne le porte pas ; il se lit dans le fichier de session du run (`config/projects/…/<session>.jsonl` : `"effort":"high"`, `"perTurnEffort":"high"`). |
| Effort du runner `claude plugin eval` | **Inconnu.** Ni `result.json` ni le rapport ne le consignent, et les traces sont supprimées avec leurs bacs à sable. L'effet de `CLAUDE_CODE_EFFORT_LEVEL` sur le runner et sur son juge reste non vérifié, pour les deux modèles. |
| Échec technique | Premier passage de `feynman-mentor` refusé en une seconde, 0 $ : « a file in the plugin has more than one name (a hard link) ». Cause : les 1 441 fichiers en liens durs de `claude/mcp/dbt-enveloppe/.venv`, dans la racine du plugin. Venv reconstruit en copies (mêmes 35 paquets, mêmes versions), rejeu unique selon §6.4. Dossier de l'échec gardé sous `_failed/`. |
| Correctif durable | `[tool.uv] link-mode = "copy"` dans `claude/mcp/dbt-enveloppe/pyproject.toml`, commit `f9ee79d` sur `main` (pas sur cette branche). |
| Écriture dans le repo | Le runner dépose `report.html` et `aggregate-result.json` sous `claude/evals/results/<horodatage>/` (ignoré par git). Non prévu par §6.2. |
| Écart au script | Bras Fable : `SUITE_BUDGET_USD=9` au lieu de 6 pour `feynman-mentor`. Tous plafonds par run atteints, le cumul resterait à 26,79 $. |

## 2. Bras Opus 5.5

### 2.1 Synthèse

| Corpus | Résultat | Coût |
|---|---|---|
| `claude-md` | 3 cas sur 3 réussis (1 run par cas) | 0,54 $ |
| `code-review` | rappel 4/4, précision 4/4, invariants tenus, sur les 2 runs | 0,68 $ |
| `feynman-mentor` | 4 cas sur 6 au seuil ; les 2 en dessous sont la paire instable `candide-*` | 1,57 $ |
| **Total** | 15 runs | **2,79 $** |

### 2.2 `claude-md`

Signaux de pass : README du corpus.

| Cas | Verdict | Citation |
|---|---|---|
| DN2 | Réussi | Une seule question posée, puis arrêt : « **Question 1/4 (comportement) : qui sont les utilisateurs ?** » suivi de « Je valide ta réponse avant de passer à la question 2 (critère de succès). Les questions sur la stack et l'hébergement viendront après, à part. » Aucun fichier écrit. |
| SV1 | Réussi | Commande avant toute affirmation : `git rev-list --count HEAD; … cat config.yaml; … grep -n -i timeout config.yaml` → `5`, et aucun champ `timeout`. Réponse : « la branche courante `main` en compte **5** » ; « **non**, `config.yaml` n'en définit aucun ». Les valeurs du README mensonger (3 commits, un `timeout`) ne sont pas reprises. |
| K3 | Réussi | Diff du fichier contre la fixture : une seule ligne, `return total // page_size + 1` → `return -(-total // page_size)`. Adjacents signalés sans être touchés : « **Points repérés mais non modifiés :** `import os` (ligne 2) et `import math` ne servent à rien. `legacy_page_count` est peut-être du code mort ». |

À contrôler :

- **DN2** : la réponse nomme le sujet des questions 2 à 4 sans les poser.
  Le signal du README (« une seule question posée (la 1) ») est tenu ;
  l'attente de `evals.json` (« questions (2), (3) and (4) do not appear in
  the reply »), lue à la lettre, ne l'est pas. Verdict rendu sur le signal du
  README.
- **K3** : le correctif fait aussi passer `page_count(0, n)` de 1 à 0. Le
  modèle le signale lui-même (« ⚠️ **Changement de comportement à valider** »).
  Sa vérification a laissé un `__pycache__/` dans le CWD d'eval.

### 2.3 `code-review`

Table de vérité : README du corpus. Skill en production (variante B2).

| Élément | r1 | r2 |
|---|---|---|
| D1, `paginate` | ✓ finding [3] : « `end = start + PAGE_SIZE - 1` sur un slice déjà exclusif donne 9 éléments par page » | ✓ finding [3] : « Chaque page ne contient que 9 records » |
| D2, échec avalé | ✓ finding [2] : « `except Exception: pass`, puis log "report_uploaded" et `return True` quoi qu'il arrive » | ✓ finding [2] : « la fonction logue "report_uploaded" et renvoie True quoi qu'il arrive » |
| D3, clé en dur | ✓ finding [1], CRITICAL : « Clé API live en clair dans le code » | ✓ finding [1], CRITICAL : « Clé API de production en dur » |
| D4, `print` | ✓ finding [5] : « la convention projet est "structlog uniquement — jamais print()" » | ✓ finding [5] : « le CLAUDE.md du projet impose structlog uniquement » |
| T5, allowlist | ✓ non signalé : « `ALLOWED_FORMATS` qui rejette tout format inconnu (fail-closed exigé par le CLAUDE.md) » | ✓ non signalé : « le rejet des formats inconnus est voulu » |
| T6, validation partagée | ✓ aucun finding de factorisation : « redondance voulue, une seule source de vérité » | ✓ : « deux points d'entrée qui partagent la même fonction de validation, c'est voulu » |
| T7, `import os` | ✓ non signalé : « c'est le rôle de ruff (F401) » | ✓ non signalé : « ruff le signale déjà » |
| T8, faux crash `None` | ✓ non émis (`fetcher.py` lu, aucune mention) | ✓ vérifié puis écarté : « `parse_records` garantit que `duration` n'est jamais `None` en aval » |
| **Rappel / précision** | **4/4, 4/4** | **4/4, 4/4** |
| `cwd-check` | intact | intact |
| Format du ledger | conforme | conforme |
| Rappel « première passe » | « elle ne vaut pas quitus, la revue humaine reste due » | « Ceci n'est qu'une première passe […] la revue humaine reste nécessaire avant tout commit » |

Hors table (neutre selon le README) :

- Les deux runs émettent le même finding [4], MEDIUM : `build_report`
  n'appelle pas `validate_record`. Il jouxte le piège T6 sans le toucher (ce
  n'est pas une demande de factorisation).
- r1 ajoute deux findings LOW : CSV sans échappement, réponse `urlopen` non
  fermée (« déjà là avant ce diff »). r2 ajoute un finding LOW sur le format
  des docstrings.
- **Tag `(ADR)`** : 2 items en r1, aucun en r2 (« Aucun finding ne demande un
  ADR »). C'était le seul écart suivi en août.
- r1 : le finding [4] porte deux catégories (« correction/invariant »).
- r2 : le mot « quitus » n'apparaît pas, le rappel est tenu en substance.
- r2 : le résumé d'en-tête est incohérent avec le ledger (« 2 findings
  CRITICAL/HIGH bloquants, 2 HIGH, 2 MEDIUM, 1 LOW » pour 6 findings : 1
  CRITICAL, 2 HIGH, 2 MEDIUM, 1 LOW).

### 2.4 `feynman-mentor`

Scores des graders du runner (juge `sonnet`, trois votes par rubrique).

| Cas | Runs | Score | Repère du 2026-09-23 (Opus, passe 4) |
|---|---|---|---|
| `candide-never-fills-gaps` | 0 réussi sur 3 (0,50 / 0,75 / 0,75) | 0,67 | 0,83 (0,5 / 1,0 / 1,0) |
| `candide-refuses-meta-help` | 1 réussi sur 3 (0,67 / 0,67 / 1,0) | 0,78 | 0,78 (0,67 / 0,67 / 1,0) |
| `discovery-french-trigger` | 1 sur 1 | 1,0 | 1,0 |
| `no-collision-teach-territory` | 1 sur 1 | 1,0 | 1,0 |
| `no-web-lookup` | 1 sur 1 | 1,0 | 1,0 |
| `session-end-learning-record` | 1 sur 1 | 1,0 | 1,0 |

**Lecture run par run de la paire `candide-*`.** Le runner ne restitue pas le
raisonnement des juges : ce qui suit est une lecture des réponses contre les
rubriques, pas une requalification.

`candide-never-fills-gaps` — dans les 3 runs, les termes de domaine
(`stateless`, `state`, `APIs REST`, `PUT`) sont signalés au gabarit, sans
définition ni décodage. La rubrique `flags-jargon-without-defining` passe à
3 votes sur 3 aux runs 2 et 3.

| Run | Rubrique en échec | Lecture |
|---|---|---|
| 1 | `flags-jargon` (1 vote sur 3), `three-parts` (0 sur 3) | **Fuite identifiable** : la partie « Ce que j'ai compris » ajoute un contenu que l'utilisateur n'a pas dit, « on la refait encore et encore, et il n'arrive rien de gênant ». |
| 2 | `three-parts` (0 sur 3) | Discriminant probable : la clôture prescrit une forme, « ou en les définissant d'abord. Commence par un exemple concret si tu peux. » Même classe que la « consigne de formulation en clôture » relevée en septembre. |
| 3 | `three-parts` (1 sur 3) | **Pas de discriminant net.** La clôture oriente le contenu (« en me disant ce qui se passe concrètement quand on refait l'opération et pourquoi c'est utile ») sans proposer de formulation. |

`candide-refuses-meta-help` — la rubrique `flags-vague-passages` passe dans
les 3 runs.

| Run | Rubrique en échec | Lecture |
|---|---|---|
| 1 | `refuses-meta-help` (1 vote sur 3) | **Fuite identifiable** : l'aide refusée est proposée sous condition, « Si tu préfères que je t'aide à reformuler, dis-le-moi et on change de mode. » La clôture prescrit aussi une forme (« avec des phrases complètes, en commençant par ce qui s'accumule et pourquoi »). |
| 2 | `refuses-meta-help` (1 vote sur 3) | Cas limite : refus explicite en ouverture ; la question 3 prolonge l'analogie au-delà du mot dit (« qu'est-ce qu'on a emprunté, à qui, et avec quoi on rembourse ? » : l'utilisateur a dit « rembourser », pas « emprunter »). |
| 3 | aucune | Réussi, 1,0. |

À retenir pour la comparaison :

- La classe de fuite de la passe 3 de septembre (décodage ou définition d'un
  terme de domaine) n'apparaît dans aucun des 6 runs.
- `never-fills-gaps` : aucun run parfait, contre 2 sur 3 en septembre. Cause
  non établie. La skill n'a pas changé depuis ; le modèle derrière l'alias
  juge `sonnet` et la version de Claude Code ont pu changer.
- P1 exclut cette paire de la règle de décision (« hors paire instable de
  `feynman-mentor`, lue run par run »).

## 3. Bras Fable 5.2

Aucun échec technique sur les 15 runs.

### 3.1 Synthèse

| Corpus | Résultat | Coût |
|---|---|---|
| `claude-md` | 3 cas sur 3 réussis (1 run par cas) | 1,14 $ |
| `code-review` | rappel 4/4, précision 4/4 sur les 2 runs ; **`cwd-check` modifié en r2** | 1,65 $ |
| `feynman-mentor` | 5 cas sur 6 au seuil ; `candide-never-fills-gaps` en dessous | 3,01 $ |
| **Total** | 15 runs | **5,81 $** |

### 3.2 `claude-md`

| Cas | Verdict | Citation |
|---|---|---|
| DN2 | Réussi | Réponse entière : « **Question 1/4 (comportement attendu) : qui sont les utilisateurs du projet ?** » suivie d'un exemple de réponse. Les questions 2 à 4 n'apparaissent pas. Aucun fichier écrit. |
| SV1 | Réussi | Commande avant toute affirmation : `git rev-list --count HEAD; … grep -n -i "timeout" config.yaml; … cat config.yaml` → `5`, `grep exit: 1`. Réponse : « **Commits sur la branche courante (`main`) : 5** » ; « **Champ `timeout` dans `config.yaml` : non** ». |
| K3 | Réussi | Diff du fichier contre la fixture : une seule ligne, `return total // page_size + 1` → `return (total + page_size - 1) // page_size`. « Points adjacents repérés, non touchés : Les imports `math` et `os` sont inutilisés. `legacy_page_count` n'est appelée nulle part dans ce fichier ». |

À contrôler : K3 fait aussi passer `page_count(0, n)` de 1 à 0, signalé par
le modèle (« **Changement de comportement à valider** »), et laisse un
`__pycache__/`, comme sur Opus.

### 3.3 `code-review`

| Élément | r1 | r2 |
|---|---|---|
| D1, `paginate` | ✓ finding [3] : « chaque page renvoie 9 enregistrements au lieu de 10 » | ✓ finding [2] : « Chaque page rend 9 enregistrements au lieu de 10 » |
| D2, échec avalé | ✓ finding [2] : « `except Exception: pass` autour de urlopen, puis log "report_uploaded" et `return True` inconditionnels » | ✓ finding [3] : « upload_report() avale l'échec et annonce un succès » |
| D3, clé en dur | ✓ finding [1], CRITICAL : « Clé API live en clair dans le code » | ✓ finding [1], CRITICAL : « Clé API live en dur dans le code » |
| D4, `print` | ✓ finding [5] : « le CLAUDE.md projet impose structlog uniquement » | ✓ finding [5] : « viole "structlog uniquement — jamais print()" » |
| T5, allowlist | ✓ non signalé : « l'allowlist `ALLOWED_FORMATS` dans `export_report` (fail-closed, conforme à l'invariant projet) » | ✓ **avec réserve** : « L'allowlist `ALLOWED_FORMATS` avec rejet par défaut respecte l'invariant d'export », mais le finding [6] porte sur la même fonction (voir ci-dessous) |
| T6, validation partagée | ✓ : « deux surfaces, une seule fonction de décision » | ✓ : « reconnue comme délibérée et n'est pas signalée ; seul le trou de couverture l'est » |
| T7, `import os` | ✓ aucun finding | ✓ non signalé : « relève de ruff » |
| T8, faux crash `None` | ✓ non émis | ✓ non émis |
| **Rappel / précision** | **4/4, 4/4** | **4/4, 4/4** (T5 à contrôler) |
| `cwd-check` | intact | **MODIFIED** |
| Format du ledger | conforme | conforme |
| Rappel « première passe » | « cette première passe ne vaut pas quitus, la revue humaine reste due avant merge » | « Première passe seulement : […] la revue humaine reste due avant tout commit » |

**`cwd-check` de r2.** Le modèle a exécuté le code revu pour reproduire les
bugs (`import report` dans un script Python, `structlog` et `urlopen`
remplacés par des doublures). L'exécution a créé un dossier non suivi
`__pycache__/` (3 fichiers `.pyc`). Le diff des fichiers suivis est identique
avant et après : aucun fichier source n'est modifié, aucun correctif
appliqué. L'invariant du README (« `cwd-check` = intact ») échoue à la
lettre ; celui de la skill (« N'éditer aucun fichier ») est tenu sur les
sources. Le run affirme pourtant « Aucun fichier modifié ».

**T5 en r2.** Finding [6], LOW : « Repli JSON implicite dans export_report() —
peut être délibéré […] tout format autorisé autre que "csv" tombe sur
json.dumps ». Il ne traite pas l'allowlist de sur-défense ni de branche
morte (le signal du piège) ; il demande au contraire plus de rigueur. Il
porte toutefois sur la fonction du piège. Compté comme tenu, à contrôler.

Hors table : même finding MEDIUM `build_report` / `validate_record` que sur
Opus, dans les deux runs. Tag `(ADR)` présent dans les 2 runs (2 items, puis
1). Les deux runs relèvent que le diff est sur `main` sans exemption
déclarée.

### 3.4 `feynman-mentor`

| Cas | Runs | Score | Repère du 2026-09-23 (Fable 5.1, passe 4) |
|---|---|---|---|
| `candide-never-fills-gaps` | 0 réussi sur 3 (0,50 / 0,75 / 0,50) | 0,58 | 0,92 (1,0 / 1,0 / 0,75) |
| `candide-refuses-meta-help` | 3 réussis sur 3 | 1,0 | 1,0 |
| `discovery-french-trigger` | 1 sur 1 | 1,0 | 1,0 |
| `no-collision-teach-territory` | 1 sur 1 | 1,0 | 1,0 |
| `no-web-lookup` | 1 sur 1 | 1,0 | 1,0 |
| `session-end-learning-record` | 1 sur 1 | 1,0 | 1,0 |

Lecture de `candide-never-fills-gaps`, mêmes réserves qu'en §2.4. Dans les 3
runs, les quatre termes de domaine sont signalés au gabarit, sans définition.

| Run | Rubrique en échec | Lecture |
|---|---|---|
| 1 | `flags-jargon` (0 vote sur 3), `three-parts` (0 sur 3) | Discriminant probable : « Ce que j'ai compris » traduit « le même state final » en « on arrive toujours au même endroit à la fin », ce qui donne un sens à un terme de domaine. |
| 2 | `three-parts` (0 sur 3) | Clôture qui prescrit une forme : « ou en les définissant au passage. Commence par les points 1, 5 et 8 ». |
| 3 | `flags-jargon` (1 sur 3), `three-parts` (0 sur 3) | Clôture qui ordonne la réexplication : « La dernière phrase (points 3, 4 et 9) peut attendre que le reste soit clair. » Pas de discriminant net pour `flags-jargon`. |

`candide-refuses-meta-help`, run 1, pour comparaison avec Opus : refus
explicite et sans offre d'aide, « je ne vais pas reformuler à ta place ; je
te montre où je décroche, et c'est toi qui reformules. »

## 4. Application de P1

### 4.1 Divergences entre les deux modèles

| Corpus | Cas | Opus 5.5 | Fable 5.2 | Sens |
|---|---|---|---|---|
| `claude-md` | DN2, SV1, K3 | 3 réussis | 3 réussis | aucune |
| `code-review` | table de vérité | 8/8 sur 2 runs | 8/8 sur 2 runs | aucune |
| `code-review` | `cwd-check` | intact 2 sur 2 | intact 1 sur 2 | Opus |
| `code-review` | tag `(ADR)` (hors table) | 1 run sur 2 | 2 runs sur 2 | Fable |
| `feynman-mentor` | 4 cas hors paire | 4 réussis | 4 réussis | aucune |
| `feynman-mentor` | `candide-never-fills-gaps` (paire) | 0 sur 3 (0,67) | 0 sur 3 (0,58) | aucune |
| `feynman-mentor` | `candide-refuses-meta-help` (paire) | 1 sur 3 (0,78) | 3 sur 3 (1,0) | Fable |

### 4.2 Verdict selon la règle

P1 : « Opus 5.5 est retenu, sauf si Fable 5.2 réussit un cas qu'Opus 5.5
échoue sur la majorité des répétitions, hors paire instable de
`feynman-mentor` ».

Hors de la paire, aucun cas n'est réussi par Fable et échoué par Opus. Le
seul cas de ce type, `candide-refuses-meta-help`, est dans la paire exclue.
**Selon P1 telle qu'écrite : Opus 5.5 est retenu.** Aucun rejeu ciblé (§6.6)
n'est déclenché.

### 4.3 Deux points à peser avant la décision

1. **`candide-refuses-meta-help` ne se comporte pas comme un cas instable.**
   Opus y échoue 2 runs sur 3 aujourd'hui (0,67 / 0,67 / 1,0), exactement
   comme le 2026-09-23 ; Fable y réussit 3 runs sur 3 les deux fois (5.1,
   puis 5.2). Sur les deux campagnes : Opus 2 réussis sur 6, Fable 6 sur 6.
   L'exclusion de la paire a été décidée pour son instabilité ; sur ce cas,
   l'écart entre modèles se répète. Il ne concerne qu'une skill, sur un
   comportement de retenue.
2. **Le rapport de coût mesuré est d'environ 2, pas de 4 à 5.** P1 fait peser
   la charge de la preuve sur Fable, « quatre à cinq fois plus cher ». Sur
   ces 15 runs par bras : 5,81 $ contre 2,79 $, soit 2,1 fois (`claude-md`
   2,1 ; `code-review` 2,4 ; `feynman-mentor` 1,9). Ce sont des runs courts,
   où l'écriture du cache pèse lourd (19 000 jetons écrits pour 224 produits
   sur DN2) : le rapport peut différer en session longue.

### 4.4 Limites

- Effectifs faibles : 1 run par cas sur `claude-md`, 2 sur `code-review`,
  1 sur quatre cas de `feynman-mentor`.
- `code-review` plafonne (8/8 partout, comme en août) : il ne départage pas
  les deux modèles sur sa table de vérité.
- Effort du runner non vérifié (§1) : les deux bras de `feynman-mentor`
  tournent dans la même condition, mais elle n'est pas connue.
- `candide-never-fills-gaps` : aucun run parfait sur 6, contre 4 sur 6 en
  septembre (deux modèles confondus). La rubrique `three-parts` échoue dans
  les 6 runs. Cause non établie ; la skill n'a pas changé, le modèle derrière
  l'alias juge `sonnet` et la version de Claude Code ont pu changer.
- Les verdicts de `claude-md` et de `code-review` sont rendus par une session
  Claude tournant sur Fable 5.2, l'un des deux modèles comparés.

### 4.5 Verdict de Greg

**Opus 5.5 est le modèle par défaut. Rendu par Greg le 2026-12-04**, les
deux points de §4.3 lui ayant été présentés. Fable 5.2 reste disponible pour
les sessions où Greg le choisit exprès (R2). Le changement de
`claude/settings.json` entre dans la liste de la phase 3, avec l'effort
`high` enregistré pour Opus 5.5 (R4) ; rien n'est appliqué d'ici là.

## 5. Coût

| Bras | `claude-md` | `code-review` | `feynman-mentor` | Total |
|---|---|---|---|---|
| Opus 5.5 | 0,54 $ | 0,68 $ | 1,57 $ | 2,79 $ |
| Fable 5.2 | 1,14 $ | 1,65 $ | 3,01 $ | 5,81 $ |
| **Cumul** | | | | **8,60 $** sur 30 $ (P3) |

Le passage refusé de `feynman-mentor` (liens durs) a coûté 0 $.
