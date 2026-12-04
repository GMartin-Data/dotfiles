# L1 — Épinglages `model` et `effort`

> Ouvert le 2026-12-04. **Rapport et propositions : aucun fichier de
> `claude/` n'est modifié.** Les verdicts se rendent un par un (§4) ;
> l'application attend la phase 3.

## 1. État relevé (frontmatter, 2026-12-04)

| Surface | `model` | `effort` | Autres clés utiles |
|---|---|---|---|
| `commands/catchup.md` | haiku | — | lecture seule (`allowed-tools`) |
| `commands/progress.md` | sonnet | — | |
| `commands/immunize.md` | sonnet | — | |
| `commands/prd.md` | opus | — | |
| `commands/planning.md` | opus | — | |
| `commands/grill.md` | opus | — | lecture seule |
| `commands/adr.md` | opus | — | |
| `skills/claude-md` | sonnet | — | |
| `skills/code-review` | — | high | `disable-model-invocation: true` |
| `skills/teach` | — | — | `disable-model-invocation: true` |
| `skills/feynman-mentor` | — | — | |
| `skills/dp-coach` | — | — | |
| `skills/code-mentor` | — | — | |
| `skills/coach-pedagogique` | — | — | |
| `skills/tech-watch` | — | — | `context: fork`, `agent: tech-watch` |
| `agents/dbt.md` | opus | high | |
| `agents/tech-watch.md` | opus | — | |

## 2. Constat structurant : un épinglage ne vaut que pour le tour d'invocation

**Documenté** (`L0-lectures.md` §7) : le champ `model` d'une skill ou d'une
command est le modèle du tour où elle est lancée ; le champ `effort` vaut
jusqu'à la fin du tour.

**Mesuré** dans le transcript local de la session d'audit
(`6c37f90b-…`, champ `model` de chaque message de l'assistant) :

| Moment | Modèle qui a répondu |
|---|---|
| `/catchup` (2026-11-29) | Haiku 5.5, 5 messages |
| message suivant de Greg | Fable 5.2 |
| `/progress` (2026-11-30), brouillon du checkpoint | Sonnet 5.5, 4 messages |
| « Oui, écris-le » : écriture de `progress.md` | Fable 5.2, 6 messages |

Le checkpoint du 2026-11-30 a donc été rédigé par Sonnet et écrit par le
modèle de session. Pour une command à plusieurs tours, **l'épinglage ne
gouverne que l'ouverture** ; la suite tourne sur le modèle de session, à
son niveau d'effort.

Texte de la référence des skills, relu le 2026-12-04 (table du
frontmatter) :

- `model` : « *Model for the turn when you run this skill with `/name`. […]
  When Claude runs the skill, the session keeps its model. The same can
  happen in plan mode, in auto mode, or under model restrictions. With
  `context: fork`, the value is the forked subagent's per-invocation
  model.* »
- `effort` : « *Effort level for the rest of the current turn. Overrides the
  session effort level, but not the `CLAUDE_CODE_EFFORT_LEVEL` environment
  variable. With `context: fork`, the value sets the forked subagent's
  effort level instead.* »

Quatre cas en découlent :

| Cas | Portée de `model` | Portée de `effort` | Échanges avec Greg |
|---|---|---|---|
| Skill ou command lancée par Greg (`/nom`), dans la conversation | le tour d'invocation (mesuré) | le tour d'invocation | oui |
| Skill déclenchée par le modèle, dans la conversation | **aucune** : la session garde son modèle (documenté, non mesuré ici) | le reste du tour (documenté) | oui |
| Skill avec `context: fork` | toute l'exécution du sous-agent | toute l'exécution | non : pas d'historique, pas d'allers-retours |
| Agent | toute son exécution (`L0-lectures.md` §10) | toute son exécution | non |

Un « tour » court jusqu'à ce que Claude rende la main : une skill qui fait
tout son travail d'une traite (`catchup`, `code-review`) est couverte en
entier, quel que soit le nombre d'appels d'outils.

## 3. Ce que cela change

| Type de surface | Surfaces | Portée réelle de l'épinglage |
|---|---|---|
| Un seul tour | `catchup` | entière |
| Deux tours | `progress` | brouillon épinglé, écriture sur le modèle de session |
| Interviews et revues à plusieurs tours (d'après leurs descriptions, contenu non relu) | `prd`, `planning`, `grill`, `adr`, `immunize`, `claude-md` | premier tour seulement |
| Agents | `dbt`, `tech-watch` (par `context: fork`) | entière |
| Skills non épinglées | `teach`, `feynman-mentor`, `dp-coach`, `code-mentor`, `coach-pedagogique`, `code-review` | sans objet : modèle de session |

Conséquences :

- **Le modèle par défaut pèse plus que les épinglages.** Sous Fable par
  défaut, l'essentiel d'une interview `/prd` a tourné sur Fable, pas sur
  Opus. Le verdict « modèle par défaut » (P1) décide donc aussi du modèle
  réel des interviews.
- **R5 est à nuancer** (`L1-effort.md` §4.8). Écrire `effort` dans chaque
  surface épinglée fixe le niveau pour toute l'exécution d'un agent et pour
  `catchup`, mais seulement pour le premier tour des autres commands. La
  formule « chaque surface garde son niveau » était trop large.
- **La cible « skills épinglées en modèle et en effort » n'est atteignable
  de bout en bout que par un agent**, et un agent ne mène pas d'interview
  avec Greg (`L0-lectures.md` §10 : conversation principale quand la tâche
  demande des allers-retours).
- Pour une interview voulue de bout en bout sur un modèle donné, le seul
  moyen est de lancer la session dessus : `claude --model <modèle> --effort
  <niveau>`.

## 4. Propositions, à trancher une par une

| # | Objet | Proposition |
|---|---|---|
| E1 | Principe | Garder les épinglages comme réglage du tour d'ouverture ; ne pas chercher à les forcer sur plusieurs tours ; s'en remettre au modèle par défaut pour la suite |
| E2 | `catchup` | haiku, `effort: medium` écrit |
| E3 | `progress` | sonnet, `effort: medium` écrit |
| E4 | `immunize` | sonnet, `effort: high` |
| E5 | `grill` | opus, `effort: high` |
| E6 | `prd`, `planning`, `adr` | opus, `effort: medium` |
| E7 | `claude-md` | sonnet, `effort: medium` |
| E8 | agent `tech-watch` | opus, `effort: medium` écrit ; agent `dbt` inchangé (opus, `high`) |
| E9 | skills non épinglées | laisser sans `model` ; `code-review` garde `effort: high` |

Verdicts :

| # | Verdict | Date |
|---|---|---|
| E1 à E9 | à trancher | |
