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

## 3 bis. Tenir un modèle sur toute une interview : trois moyens

Question de Greg (2026-12-04) : un sous-agent orchestré par l'agent
principal peut-il mener les interviews, pour que l'épinglage tienne ? But
énoncé : la meilleure adéquation entre tâche et modèle, notamment pour la
facturation.

Référence des sous-agents, relue le 2026-12-04 :

- **Un sous-agent ne peut pas questionner Greg directement.** « *The first
  filter removes these tools, even when listed in the `tools` field: […]
  `AskUserQuestion`* ». Sa seule sortie vers Greg est son compte rendu, que
  l'agent principal relaie.
- **Un sous-agent se reprend avec tout son historique.** « *Resumed
  subagents retain their full conversation history* » ; reprise par
  `SendMessage` ; le paramètre d'effort « *stays in effect when the subagent
  is resumed* », et l'alias de modèle est gardé.
- **Une session entière peut tourner comme un agent.** « *Pass `--agent
  <name>` to start a session where the main thread itself takes on that
  subagent's tool restrictions and model* » ; le champ `initialPrompt` est
  soumis comme premier tour, commands et skills comprises.

| Moyen | Épinglage tenu | Dialogue avec Greg | Coût de mise en place |
|---|---|---|---|
| **A. Session lancée sur le modèle voulu** : `claude --model opus --effort high`, puis `/prd` | toute la session | direct | nul |
| **B. Session lancée comme agent** : `claude --agent <nom>` | toute la session (modèle documenté ; effort à vérifier par `/effort status`) | direct | un fichier d'agent par profil |
| **C. Sous-agent relayé** : le sous-agent rend sa question, l'agent principal la transmet, puis le reprend avec la réponse | toute l'interview | indirect, par relais | réécriture des commands en agents, nouvelles evals |

Limites de C, non mesurées ici :

- chaque échange passe par deux modèles, et le relais peut reformuler la
  question ou la réponse ;
- le cache de prompt d'un sous-agent dure cinq minutes
  (`L0-lectures.md` §5) : une interview avec des temps de réflexion le perd
  à chaque tour ;
- la doc range les tâches à allers-retours dans la conversation principale
  (`L0-lectures.md` §10) ;
- les interviews actuelles sont écrites et évaluées comme commands de la
  conversation principale.

Remarque sur la facturation, à vérifier par `/usage` : une interview échange
peu de texte ; le volume, donc le coût, est dans le travail autonome
(agents, skills en `context: fork`), là où l'épinglage tient déjà de bout en
bout.

## 3 ter. Ce qu'un épinglage coûte en cache

Page « How Claude Code uses prompt caching », lue le 2026-12-04 :

- « *When a skill or command's `model` value applies and differs from the
  session's current model, that turn is a model switch. The next request
  reads the entire conversation history with no cache hits. The session
  model resumes on your next prompt.* » Confirme la mesure de §2, et ajoute
  un coût : la command épinglée relit tout l'historique au plein tarif
  d'entrée de son modèle.
- « *With `context: fork`, the value goes to a subagent with its own cache
  instead.* » Un agent ou une skill en fork ne relit pas l'historique.
- Changer l'effort ne coûte pas le cache sur les quatre modèles en service
  (`L1-effort.md` §5).
- Durée du cache : une heure pour la conversation principale sur
  abonnement, dans l'usage inclus ; cinq minutes sur crédits d'usage, clé
  d'API ou fournisseur cloud, et pour tout le reste.

Conséquence par command :

| Command | Historique au moment de l'appel | Coût de l'épinglage en cache |
|---|---|---|
| `catchup` (haiku) | presque vide, juste après `/clear` | négligeable |
| `progress` (sonnet) | toute la session, souvent longue | **relecture complète sans cache**, sur Sonnet |
| `prd`, `planning`, `grill`, `adr` (opus), `immunize`, `claude-md` (sonnet) | variable ; faible si lancées en début de session | faible en début de session, élevé en cours de session |

Un épinglage sur un modèle moins cher peut donc coûter **plus** que de
laisser la command sur le modèle de session, dès que l'historique est long.

**Chiffré le 2026-12-04** à la demande de Greg. Note détaillée hors repo :
`~/claude-audit-notes/progress-pin-cost-2026-12.md`. Montants en équivalent
tarif API (tarifs relus à la source le même jour).

- Mesure, `/progress` du 2026-11-30 (session Fable à 37 %, 376 500 tokens) :
  le tour sur Sonnet a écrit 316 667 tokens en cache à froid et coûté
  1,37 $ ; le même tour resté sur Fable, cache chaud, est estimé à 0,48 $.
  Surcoût : +0,89 $.
- Modèle calé sur cette mesure, à 40 % de contexte : +1,06 $ pour Sonnet sur
  session Fable ; +2,61 $ pour Opus sur session Fable ; +1,24 $ pour Sonnet
  sur session Opus.
- Seuil de rentabilité de l'épinglage : 8 % de contexte (Sonnet sur Fable),
  3 % (Opus sur Fable, Sonnet sur Opus). Gain maximal : 0,17 $.
- Cause : le tour d'écriture revient toujours au modèle de session, donc le
  tour épinglé s'ajoute comme un passage à froid ; et la lecture du cache de
  Fable ne coûte que 0,20 $ par million de tokens.
- Observation annexe : toutes les écritures de cache de cette session, Fable
  compris, sont au tarif d'une heure. La réserve « cache de cinq minutes sur
  crédits » ne s'est donc pas appliquée à la conversation principale ce
  jour-là.

**Règle qui s'en dégage** : n'épingler un modèle que pour une command lancée
sur une conversation vide (`catchup`) ou pour un travail en sous-agent.

## 4. Propositions, à trancher une par une

| # | Objet | Proposition |
|---|---|---|
| E1 | Principe | **Reformulé le 2026-12-04 après §3 bis et §3 ter** : un modèle ne s'épingle que sur une command lancée sur une conversation vide ou sur un travail en sous-agent ; les interviews suivent le modèle de session ; pour une interview sur un modèle précis, on lance la session dessus (moyen A) ; pas de sous-agent relayé (moyen C) |
| E2 | `catchup` | haiku, `effort: medium` écrit |
| E3 | `progress` | **révisée le 2026-12-04 : retirer `model: sonnet`**, garder `effort: medium` (§3 ter : l'épinglage coûte de 0,40 $ à 1,06 $ par checkpoint entre 20 % et 40 % de contexte) |
| E4 | `immunize` | **révisée (E1)** : retirer `model: sonnet` ; pas de ligne `effort`. Le mode ajout (`/immunize "<leçon>"`) se lance en cours de session : même coût de relecture que `progress` |
| E5 | `grill` | **révisée (E1)** : retirer `model: opus` ; pas de ligne `effort` (la session décide) |
| E6 | `prd`, `planning`, `adr` | **révisée (E1)** : retirer `model: opus` ; pas de ligne `effort` |
| E7 | `claude-md` | **révisée (E1)** : retirer `model: sonnet` ; pas de ligne `effort` |
| E8 | agent `tech-watch` | opus, `effort: medium` écrit ; agent `dbt` inchangé (opus, `high`) |
| E9 | skills non épinglées | laisser sans `model` ; `code-review` garde `effort: high` |

Verdicts :

| # | Verdict | Date |
|---|---|---|
| E1 | **accepté** (version reformulée) — modèle épinglé seulement sur conversation vide ou en sous-agent ; interviews sur le modèle de session ; moyen A ; pas de sous-agent relayé | 2026-12-04 |
| E3 | **accepté** — retirer `model: sonnet` de `progress`, garder `effort: medium` | 2026-12-04 |
| E2 | **accepté** — `catchup` garde `model: haiku`, ajout de `effort: medium` | 2026-12-04 |
| E4 | **accepté** — retirer `model: sonnet` de `immunize`, pas de ligne `effort` ; en phase 3, rejouer d'abord ses 5 evals (12 fichiers ; compte corrigé le 2026-12-29) sur le modèle par défaut | 2026-12-04 |
| E5 | **accepté** — retirer `model: opus` de `grill`, pas de ligne `effort` ; si Fable est retenu par défaut, rejouer d'abord ses 6 evals (8 fichiers ; compte corrigé le 2026-12-29) sur Fable | 2026-12-04 |
| E10 | **accepté** — une surface s'évalue sur les modèles qui la lisent réellement ; modèle et effort deviennent des paramètres des commandes d'eval. Correction du réglage d'effort sans effet demandée par Greg : `plan.md` §3.7 | 2026-12-04 |
| E6 | **accepté** — retirer `model: opus` de `prd`, `planning` et `adr`, pas de ligne `effort` ; si Fable est retenu par défaut, rejouer d'abord leurs evals sur Fable | 2026-12-04 |
| E7 | **accepté** — retirer `model: sonnet` de la skill `claude-md`, pas de ligne `effort` ; en phase 3, rejouer d'abord ses evals sur le modèle par défaut (elles lancent aujourd'hui `claude-sonnet-5`, modèle qui n'est plus celui de l'alias) | 2026-12-04 |
| E8 | **accepté** — agent `tech-watch` : garder `model: opus`, ajouter `effort: medium` ; agent `dbt` inchangé (`opus`, `high`). Piste non ouverte : essai de `tech-watch` sur Sonnet 5.5, mesurable par ses 12 evals, à part de l'audit | 2026-12-04 |
| E9 | **accepté** — skills non épinglées inchangées : les cinq skills pédagogiques sans `model` ni `effort` ; `code-review` garde `effort: high` | 2026-12-04 |

Vérification de E3 en phase 3 : au premier `/progress` sans épinglage, la
première requête du tour doit lire le cache sur presque tout le contexte et
n'écrire que quelques milliers de tokens (champ `usage` du transcript).

Conséquences de E1 à instruire avec E4 à E7 :

- **Champ `effort` des interviews** : il ne vaut que pour le premier tour.
  Sans épinglage de modèle, une ligne `effort` n'y apporte presque rien ;
  R5 (`L1-effort.md`) se réduit donc à `catchup`, `progress`,
  `code-review` et aux agents.
- **Tiers consommateurs du CLAUDE.md global** : si `progress`, `immunize` et
  `claude-md` ne sont plus épinglés sur Sonnet, plus aucune surface ne fait
  lire le CLAUDE.md global à Sonnet. Le corpus `claude-md` (lot L2) n'aurait
  plus à couvrir Sonnet ; Haiku reste, par `catchup`.
- **Evals des commands** : elles rejouent une command sur un seul modèle de
  bout en bout. Sans épinglage, l'usage réel redevient conforme à ce
  qu'elles testent.

## 5. Sur quel modèle rejouer les evals (question de Greg, 2026-12-04)

Question : avec Opus par défaut et Fable en montée occasionnelle, les evals
d'une skill ne devraient-elles pas suivre le modèle utilisé ?

État du repo :

- La règle existe déjà pour les surfaces non épinglées : Fable et Opus sont
  tous deux « tiers frontière » (mémoire `user-model-tier-strategy` ; règle
  de verdict du corpus `claude-md` ; règle 7 du README de `feynman-mentor`).
- Les evals des commands, elles, nomment leur modèle en dur. Exemple :
  `claude/commands/grill/evals/README.md:131` lance `--model opus
  --settings '{"effortLevel":"high"}'`.
- Relevé au passage : cette clé `effortLevel` de premier niveau ne
  s'applique pas à Opus 5.5 (`L1-effort.md` §2). Ces evals tournent donc
  vraisemblablement à `medium` et non à `high` ; à vérifier et à corriger
  par `--effort high` (lot L3).

Règle E10, acceptée par Greg le 2026-12-04 : **une surface s'évalue sur les modèles qui la
lisent réellement.**

- Par défaut : le modèle par défaut de la session.
- En plus, sur Fable : seulement pour une surface que Greg compte lancer sur
  Fable, et à chaque changement de son texte tant que c'est le cas.
- À tout changement de modèle par défaut : rejeu sur le nouveau modèle
  (déjà prescrit par `immunize.md:177`).
- Moyen : le modèle et l'effort deviennent des paramètres des commandes
  d'eval, au lieu d'être écrits en dur.

## 6. Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer |
|---|---|
| `commands/catchup.md` | ajouter `effort: medium` (garde `model: haiku`) |
| `commands/progress.md` | retirer `model: sonnet`, ajouter `effort: medium` |
| `commands/immunize.md` | retirer `model: sonnet` |
| `commands/grill.md` | retirer `model: opus` |
| `commands/prd.md`, `planning.md`, `adr.md` | retirer `model: opus` |
| `skills/claude-md/SKILL.md` | retirer `model: sonnet` |
| `agents/tech-watch.md` | ajouter `effort: medium` (garde `model: opus`) |
| `agents/dbt.md`, `skills/code-review`, cinq skills pédagogiques | rien |

Avant chaque retrait d'un `model`, rejouer les evals de la surface sur le
modèle par défaut (E10), après correction du réglage d'effort sans effet
(`plan.md` §3.7). `progress` et `catchup` n'ont pas d'evals : vérification
par le transcript (`progress`) et par l'usage (`catchup`).
