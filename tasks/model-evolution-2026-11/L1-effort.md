# Lot L1 — réglage de l'effort

> Rédigé le 2026-11-30 à la demande de Greg, en avance sur le reste du lot
> L1. Deux parties : des **recommandations** sur le réglage par défaut (§1 à
> §4), à trancher une par une, et un **mémo** pour changer l'effort
> temporairement (§5). Rien n'est appliqué : les modifications de
> `settings.json` et des frontmatters attendent la phase 3.
>
> Sources, toutes lues en texte brut le 2026-11-29 et le 2026-11-30 : Model
> configuration (B3), Effort (B8), Coût et intelligence (B2), Best practices
> (A3), guides Opus 5.5 / Sonnet 5.5 / Haiku 5.5 (A6), Sub-agents (B10),
> Skills et Settings reference (entrées `effort`, `effortLevel`,
> `modelSettings`, `maxEffortLevel`). Le guide Fable 5.2 (A1) est cité d'après
> `sources.md`.

## 1. État relevé

Relevé du 2026-11-30 (`jq` sur les clés concernées, Claude Code 2.1.332).

| Où | Valeur | Origine |
|---|---|---|
| `claude/settings.json` → `model` | `fable` | choix de Greg |
| `claude/settings.json` → `effortLevel` | `xhigh` | clé de premier niveau, présente depuis mars 2026 |
| `claude/settings.json` → `modelSettings.claude-fable-5-2.effortLevel` | `high` | commit `e973a00` du 2026-11-29 (« tranché par l'usage ») |
| `claude/settings.json` → `alwaysThinkingEnabled` | `false` | — |
| `maxEffortLevel`, `ultracode`, bloc `env` | absents | — |
| Variables d'environnement (`CLAUDE_CODE_EFFORT_LEVEL`…) | aucune | — |
| Autres fichiers de réglages (local, projet, managé) | aucune clé d'effort | — |
| Frontmatter `effort` | `high` sur l'agent `dbt` et la skill `code-review` | les 7 commands, la skill `claude-md` et l'agent `tech-watch` n'en ont pas |

`claude/settings.json` est le fichier de réglages **utilisateur** : il est lié
depuis `~/.claude/settings.json`.

## 2. Ce que ce réglage produit réellement

Ordre de résolution (B3), premier qui s'applique : variable
`CLAUDE_CODE_EFFORT_LEVEL` → niveau choisi dans la session → `--effort` →
réglages (`modelSettings` du modèle, sinon `effortLevel`) → défaut du modèle.

Deux règles de la documentation changent la lecture du tableau ci-dessus :

- Dans un même fichier, le niveau enregistré pour un modèle prime sur la clé
  `effortLevel` de premier niveau.
- La clé de premier niveau, **dans les réglages utilisateur**, est l'ancienne
  forme écrite par `/effort` : elle continue de s'appliquer à Opus 5, Fable
  5.1 et aux modèles antérieurs, mais « *Opus 5.5 and models released after
  it start at their own default* ».

| Modèle | Niveau effectif | Certitude |
|---|---|---|
| Fable 5.2 (sessions) | `high` | **relevé** : `modelSettings` le fixe |
| Opus 5.5 (`prd`, `planning`, `grill`, `adr`, agent `tech-watch`, sessions de repli) | `medium`, son défaut | **relevé** ; la doc nomme Opus 5.5 |
| Sonnet 5.5 (`immunize`, `progress`, skill `claude-md`) | `medium`, son défaut | **relevé** ; confirme que Sonnet 5.5 compte parmi les modèles « sortis après » Opus 5.5 |
| Haiku 5.5 (`catchup`) | `medium`, son défaut | **relevé** |
| Opus 5, Fable 5.1, Opus 4.8 et antérieurs | `xhigh` | documenté, non relevé : la clé de premier niveau s'y applique encore |

**Relevé de Greg du 2026-11-30** : une session par modèle, lancée avec
`claude --model <alias>` (rien n'est enregistré), puis `/effort status`.

| Modèle | Sortie de `/effort status` |
|---|---|
| `fable` | `Current effort level: high (Comprehensive implementation with extensive testing and documentation)` |
| `opus` | `Effort level: auto (currently medium)` |
| `sonnet` | `Effort level: auto (currently medium)` |
| `haiku` | `Effort level: auto (currently medium)` |

« auto » : aucun niveau enregistré pour ce modèle ; « currently medium » : le
défaut du modèle s'applique.

**Conséquence, désormais établie** : `effortLevel: xhigh` ne gouverne aucun
des quatre modèles en service. Il ne reste actif que sur des modèles anciens,
que tu n'utilises que si tu les sélectionnes à la main. Le point d'accroche
« effort global `xhigh` » de `sources.md` §5.1 portait sur une clé sans
effet : ta configuration tourne déjà aux défauts recommandés, sauf Fable 5.2
que tu as monté à `high`.

## 3. Ce que disent les sources, modèle par modèle

**Défauts.** Dans Claude Code, les quatre modèles démarrent à `medium`. Sur
l'API, Fable 5.2 et Sonnet 5.5 démarrent à `high`, Opus 5.5 et Haiku 5.5 à
`medium`. Les niveaux ne sont pas comparables d'un modèle à l'autre.

**Repères d'usage dans Claude Code** (A3, B3) :

| Niveau | Quand |
|---|---|
| `low` | allers-retours rapides où tu relis chaque résultat : brainstorm, premier jet, renommage |
| `medium` | travail courant à périmètre clair |
| `high` | la justesse dépend de cas faciles à manquer : bug dans du code inconnu, test instable, changement de schéma |
| `xhigh` | raisonnement plus profond, dépense nettement plus élevée ; à réserver aux gains mesurés |
| `max` | problème dur traité sans toi ; tend à sur-réfléchir ; jamais enregistrable comme défaut |

À niveau plus élevé, le modèle teste plus de cas limites, vérifie davantage
et **prend plus de décisions seul** (B3).

**Mesures Anthropic** (B2, relues à la source ; internes et indicatives) :

| Modèle | Comparaison | Écart de score | Écart de coût |
|---|---|---|---|
| Opus 5.5, SWE-bench Pro | `medium` → `high` | +2,5 points (92,8 % → 95,3 %) | +38 % par tâche (0,21 $ → 0,29 $) |
| Opus 5.5, SWE-bench Pro | `high` → `xhigh` | +1,4 point (une seule exécution) | ×2,5 (0,29 $ → 0,74 $) |
| Opus 5.5, recherche de défauts | `medium` → `low` | −34 points | un cinquième du coût |
| Sonnet 5.5, SWE-bench Pro | `high` → `medium` | −7 points environ | 59 % du coût |
| Sonnet 5.5, benchmark interne de code agentique | `high` → `medium` | 77,8 % → 62,7 % | — |
| Fable 5.2, SWE-bench Pro | `low` → `high` | +1,7 point (94,6 % → 96,3 %) | ×3,6 par tâche résolue (0,39 $ → 1,39 $) |
| Fable 5.2, DeepResearch Bench II | `medium` → `high` | +2,7 points | ×2,2 (2,16 $ → 4,82 $) |
| Fable 5.2, DeepResearch Bench II | `low` → `medium` | +0,5 point, non mesurable | ×1,4 |

Aucune mesure publiée ne compare Fable 5.2 à `medium` et à `high` **sur du
code**.

**Comportements par tier à garder en tête** :

- Fable 5.2 (A1) : à `high` et au-dessus, il réfléchit avant presque chaque
  réponse, salutation comprise ; les arrêts avant la fin sont plus fréquents
  à `low` et `medium`.
- Sonnet 5.5 (A6) : à `low` et `medium`, il s'arrête plus volontiers pour
  demander ; à `xhigh` et `max`, il lance de lui-même des tours de revue,
  parfois avec des sous-agents.
- Haiku 5.5 (A6) : à `low`, il saute plus volontiers une recherche ou un
  contrôle ; `high` pour un suivi strict des instructions.

**Les deux documents officiels ne disent pas la même chose pour Fable 5.2** :
le guide API recommande de partir de `high` (« l'essentiel du gain y est
acquis »), Claude Code le fait démarrer à `medium`. C'est le seul point où la
documentation ne tranche pas.

## 4. Recommandations

Format : une recommandation, sa preuve, ce qui la vérifie. Les cinq colonnes
du tableau de départage (`plan.md` §6) sont en §4.7.

### R1 — Retirer la clé `effortLevel: xhigh` de premier niveau

Elle est sans effet sur les modèles en service (§2) et laisse un `xhigh`
latent sur les modèles anciens, niveau que toutes les sources réservent aux
gains mesurés. La retirer rend le fichier fidèle à ce qui se passe : chaque
modèle à son défaut, sauf niveau enregistré.

- Preuve : documenté (B3, citation en §2) et relevé (§2, 2026-11-30).
- Vérifiable par : `/effort status` sous chaque modèle après le retrait ; les
  quatre sorties doivent être identiques à celles du relevé.
- Le relevé a levé la condition : c'est un nettoyage, sans changement de
  comportement sur les modèles en service.

### R2 — Garder Fable 5.2 à `high` par défaut, et trancher par une mesure

Ton réglage actuel est dans la plage documentée : le guide API part de
`high`, et le critère de Claude Code pour monter au-dessus de `medium` (« la
justesse dépend de cas faciles à manquer ») décrit une bonne part de ton
travail dans ce repo (audits, doctrine, interviews de conception). Je ne
recommande donc pas de le changer **sur la seule foi de la documentation**,
puisqu'elle se contredit sur ce point.

Ce qui plaide pour `medium` : c'est le défaut de Claude Code ; ton mode de
travail est interactif, un pas par tour avec validation, ce qui est le cas
d'école du niveau modéré ; monter pour un tour est trivial (`ultrathink`),
alors que descendre pour un tour n'a pas de raccourci ; le seul écart mesuré
entre `medium` et `high` sur Fable 5.2 est de +2,7 points pour 2,2 fois le
coût, payé en crédits.

Ce qui plaide pour `high` : aucune mesure sur du code ; les arrêts prématurés
plus fréquents à `medium` ; et ton choix du 2026-11-29, fait à l'usage.

**Départage proposé** : un balayage `medium` contre `high` sur un corpus
d'evals existant (`claude/evals/claude-md/`, `claude/evals/code-review/` :
rattachés à Fable d'après la mémoire et l'audit d'août, à confirmer au
lancement), chaque niveau dans une session séparée, comme le prescrit B2. Résultat égal → passer à `medium`. Régression à `medium` →
garder `high`. D'ici là, statu quo.

- Preuve : documenté, mais deux sources divergent.
- Vérifiable par : eval existante.

### R3 — Ne jamais enregistrer `xhigh` comme défaut d'un modèle

`xhigh` coûte 2,5 fois `high` sur Opus 5.5 pour +1,4 point, et déclenche sur
Sonnet 5.5 des revues spontanées. Le garder pour une session ou un tour
(§5), sur une tâche où tu attends un gain. `max` n'est de toute façon pas
enregistrable.

- Preuve : documenté et mesuré (B2, A6, B8).
- Vérifiable par : commande (`jq` sur `modelSettings`).

### R4 — Laisser Opus 5.5 à son défaut `medium` pour les sessions

Opus 5.5 à `medium` égale ou dépasse Opus 5 à `high`, et la doc demande de
ne pas reporter l'ancien réglage. Pour une session Opus choisie
délibérément pour une analyse soignée, monter à `high` au lancement
(`claude --model opus --effort high`) : c'est le palier le moins cher de
toute la gamme, +38 % de coût pour +2,5 points.

- Preuve : documenté et mesuré (A6, B2).
- Vérifiable par : `/effort status`.

**Réécrite le 2026-12-04 (règle P2 de `L1-evaluation.md`, acceptée par
Greg) : Opus 5.5 à `high` par défaut.** Motif : Greg vise un travail plus
délégué, et un niveau plus élevé vérifie davantage et décide plus seul (§3).
Aucun corpus existant ne mesure ce cas : la preuve est **documentaire**, le
réglage est révisable. Coût connu : +38 % par tâche pour +2,5 points.
Application en phase 3 : enregistrer `high` pour Opus 5.5 sous
`modelSettings`. Vérifiable par : `/effort status` sous Opus.

### R5 — Fixer l'effort dans le frontmatter des commands épinglées, au cas par cas

Une command épinglée sans `effort` prend le niveau que l'ordre de résolution
donne à son modèle, donc `medium` aujourd'hui. C'est adapté à une tâche bien
spécifiée, moins à une tâche de jugement. Candidats, à instruire avec le
reste des épinglages du lot L1 et non à trancher ici :

| Fichier | Modèle | Lecture |
|---|---|---|
| `commands/grill.md` | opus | revue adverse : la justesse dépend de ce qui est facile à manquer → candidat `effort: high` |
| `commands/immunize.md` | sonnet | triage et éviction, tâche de jugement ; Sonnet 5.5 perd 7 à 15 points de `high` à `medium` → candidat `effort: high` |
| `skills/claude-md/SKILL.md` | sonnet | interview longue ; Sonnet à `medium` s'arrête plus volontiers pour demander — ce qu'une interview veut justement → à observer avant de toucher |
| `commands/prd.md`, `planning.md`, `adr.md` | opus | interviews avec un humain dans la boucle : `medium` documenté comme suffisant → laisser |
| `commands/progress.md` | sonnet | tâche courte et bien spécifiée → laisser |
| `commands/catchup.md` | haiku | 24 lignes, lecture seule → laisser |
| `agents/tech-watch.md` | opus | sans `effort`, et sur un autre modèle que la session : le niveau de session ne s'applique pas, il tourne au défaut d'Opus → à fixer explicitement, `medium` |

Le champ `effort` d'une skill vaut jusqu'à la fin du tour ; celui d'un agent,
pendant son exécution ; les deux priment sur le niveau de session.

- Preuve : documenté (B3, Skills, B10) ; mesuré pour Sonnet (B2).
- Vérifiable par : evals existantes pour `grill`, `immunize`, `claude-md`,
  `tech-watch`.

**Révisée le 2026-12-04, principe accepté par Greg : écrire le champ
`effort` dans chaque command et agent épinglé**, et non plus au cas par cas.
Motif : une fois R4 appliquée, Opus 5.5 aura `high` enregistré, et toute
surface épinglée sur Opus sans champ `effort` (`prd`, `planning`, `adr`,
`grill`, agent `tech-watch`) passerait à `high` sans décision. Un champ
explicite rend chaque surface indépendante du niveau enregistré pour son
modèle, ce qui est aussi la cible énoncée par Greg (modèle et effort
épinglés). Les valeurs se décident fichier par fichier à l'étape des
épinglages de L1 ; points de départ : `high` pour `grill` et `immunize`,
`medium` pour les autres.

### R6 — Retirer `alwaysThinkingEnabled: false`

Sans effet sur Fable, Opus 5.5, Sonnet 5.5 et Haiku 5.5, où la réflexion ne
se coupe pas (B3). Nettoyage, à ranger avec R1.

- Preuve : documenté.
- Vérifiable par : rien de comportemental ; relecture du fichier.

### 4.7 Tableau de départage

| # | Impact | Coût | Risque de régression | Preuve | Vérifiable par |
|---|---|---|---|---|---|
| R1 | 1 | 1 | 1 | documenté et relevé | commande |
| R2 | 3 | 2 | 2 | documenté, sources divergentes | eval existante |
| R3 | 2 | 1 | 1 | documenté et mesuré | commande |
| R4 | 2 | 1 | 1 | documenté et mesuré | commande |
| R5 | 2 | 2 | 2 | documenté ; mesuré pour Sonnet | eval existante |
| R6 | 1 | 1 | 1 | documenté | rien |

Ce que je ne recommande pas : `maxEffortLevel`. Un plafond s'appliquerait
aussi à `ultrathink`, à `--effort` et au champ `effort` des skills et des
agents ; il retirerait la possibilité de monter ponctuellement, qui est
précisément ce que tu veux garder.

### 4.8 Verdicts de Greg

Un point par tour. Un verdict « accepté » inscrit le changement dans la liste
de phase 2 ; rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| R1 | **accepté** — retirer la clé `effortLevel: xhigh` de premier niveau | 2026-12-03 |
| R2 | **close sans balayage** (P2) — Fable 5.2 reste à `high`, pour les sessions où Greg le choisit exprès | 2026-12-04 |
| R3 | **accepté** — règle de conduite, aucun fichier à changer ; à inscrire dans la mémoire « stratégie de tiers » lors de sa réécriture | 2026-12-04 |
| R4 | **réécrite et acceptée** (P2) — Opus 5.5 à `high` par défaut, preuve documentaire, révisable | 2026-12-04 |
| R5 | **révisée, principe accepté** — champ `effort` explicite sur chaque command et agent épinglé ; valeurs à décider fichier par fichier | 2026-12-04 |
| R6 | **accepté** — retirer `alwaysThinkingEnabled: false`, avec R1 ; preuve documentaire seulement, contrôle par relecture du fichier | 2026-12-04 |

Les six recommandations portent un verdict. Bilan pour la phase 3 :
retirer deux clés sans effet de `claude/settings.json` (R1, R6) ;
enregistrer `high` pour Opus 5.5 (R4) ; écrire `effort` dans chaque surface
épinglée (R5, valeurs à décider) ; rien à changer pour R2 et R3.

## 5. Mémo — changer l'effort temporairement

Le piège à connaître d'abord : **`/effort <niveau>` et `Entrée` enregistrent
le niveau comme défaut** du modèle actif, dans `~/.claude/settings.json`.
Chez toi ce fichier est un lien vers `claude/settings.json` : une bascule
« pour voir » modifie donc le repo et change le défaut de toutes les
sessions. Même mécanique pour `/model`.

| Portée voulue | Comment | Enregistre un défaut ? |
|---|---|---|
| **Un seul message** | écrire `ultrathink` dans le prompt | non |
| **Cette session, depuis le lancement** | `claude --effort high` (combinable : `claude --model opus --effort high`) | non |
| **Cette session, en cours de route** | `/effort` sans argument → choisir le niveau au curseur → touche **`s`** | non |
| **Cette session, modèle et effort ensemble** | `/model` → flèches gauche/droite pour l'effort → touche **`s`** | non |
| **Cette session, niveau `max`** | `/effort max` | non, `max` ne vaut jamais que pour la session |
| **Un terminal entier** | `CLAUDE_CODE_EFFORT_LEVEL=high claude` | non, mais voir la mise en garde |
| **Une command, une skill, un agent** | champ `effort:` dans son frontmatter | réglage permanent de ce fichier |
| **Changer le défaut pour de bon** | `/effort high`, ou `Entrée` dans le curseur | **oui** |

Précisions :

- **`ultrathink`** : demande un raisonnement plus profond sur ce tour et, dans
  le terminal, monte ce tour à `xhigh` (Claude Code 2.1.311 ou plus). Le mot
  s'affiche en arc-en-ciel quand il peut agir. Il n'agit pas s'il est entre
  guillemets, crochets, dans un chemin ou une commande, ni si le prompt
  commence par `/`. C'est le seul mot-clé : « think hard » et « réfléchis
  bien » sont du texte ordinaire.
- **Touche `s`** : disponible dans le curseur `/effort` et dans le sélecteur
  `/model` (Claude Code 2.1.257 ou plus). C'est elle qui fait la différence
  entre « cette session » et « désormais ».
- **Prise d'effet** : au message suivant. Le tour en cours peut finir à
  l'ancien niveau.
- **Vérifier** : `/effort status` donne le niveau de la session ; l'en-tête
  et le pied de page l'affichent au démarrage et à chaque changement ;
  `/tasks` montre le modèle et l'effort d'un sous-agent en cours.
- **Variable d'environnement** : `CLAUDE_CODE_EFFORT_LEVEL` passe avant tout
  le reste, y compris le champ `effort` des skills et des agents. Avec elle,
  l'agent `dbt` ne tournerait plus à son `high` déclaré. À réserver à un
  lancement ponctuel, jamais dans `~/.zshrc`.
- **Annuler un enregistrement accidentel** : `/effort auto` efface le niveau
  enregistré pour le modèle actif. Dans ce repo, contrôler ensuite
  `git diff -- claude/settings.json` et restaurer si besoin.
- **Cache de prompt** (question levée le 2026-12-04, page « How Claude Code
  uses prompt caching ») : avec une clé d'API ou un abonnement Claude,
  **changer l'effort en cours de session garde le cache** sur Fable 5.1 et
  suivants, Opus 5.5, Sonnet 5.5 et Haiku 5.5 ; Claude Code applique le
  nouveau niveau sans demander. Exceptions : Bedrock, Google Cloud, une
  passerelle, `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS`, une configuration
  HIPAA. Le nouveau niveau vaut à partir du message suivant.
  **Changer de modèle, en revanche, coûte le cache** : chaque modèle a le
  sien, et la requête suivante relit tout l'historique sans cache. Cela vaut
  aussi pour une command épinglée sur un autre modèle que la session
  (`L1-epinglages.md` §3 ter).
- **Ultracode** n'est pas un niveau d'effort : c'est un réglage distinct qui
  fait orchestrer des workflows multi-agents. `claude --effort ultracode`
  l'active et met l'effort à `xhigh`.

Ce mémo a vocation à sortir du dossier d'audit une fois le lot L1 clos ;
`~/explain/concepts/` est la destination prévue par ta méthodologie pour une
fiche qui survit au projet.
