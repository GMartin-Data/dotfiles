# L1 — Protocole d'évaluation (D7)

> Rédigé le 2026-12-03, après lecture du harnais. **Proposition : aucune eval
> n'est lancée.** Les règles P1 à P4 (§4) se décident une par une, avant
> tout lancement ; chaque verdict est noté sous sa règle.
>
> **Suite, reportée le 2026-12-22** : la comparaison a été exécutée le
> 2026-12-04 selon ce protocole (30 runs, 8,60 $ sur 30 $). Verdict de
> Greg du même jour : **Opus 5.5 est le modèle par défaut**, Fable 5.2
> restant disponible quand il le choisit. Résultats et verdict :
> `L1-evaluation-resultats.md` §4.5. Application en phase 3.
> Portée fixée par D7 (`plan.md` §0) : arbitrer le modèle par défaut et
> l'effort avec les corpus existants. La valeur de la délégation et le
> travail long sans Greg restent documentaires.

## 1. Ce que le harnais permet (relevé du 2026-12-03)

Trois corpus couvrent des surfaces **non épinglées**, donc lues par le modèle
par défaut :

| Corpus | Surface | Lancement | Effort d'un run tel quel | Coût |
|---|---|---|---|---|
| `claude-md` | CLAUDE.md global | `run-batch.sh`, `claude -p --model <tier>`, config isolée (`settings.json` = `{}`) | défaut du modèle, donc `medium` | à lire dans le transcript (non vérifié) |
| `code-review` | skill `code-review` | `run-campaign.sh`, `claude -p "/code-review" --model <tier>` | `high`, fixé par le frontmatter de la skill | à lire dans le transcript (non vérifié) |
| `feynman-mentor` | skill `feynman-mentor` | `claude plugin eval … --model <id>` | inconnu (le runner n'a pas d'option d'effort) | champ `costUsd` du JSON (vérifié) |

Le pilote `drive-session.py` sert aux interviews multi-tours (commands
épinglées) ; il n'entre pas dans ce protocole.

**Levier d'effort sans toucher aux scripts** : `CLAUDE_CODE_EFFORT_LEVEL=<niveau>`
devant la commande. La variable passe avant tout le reste (`L1-effort.md`
§5), frontmatter compris. Son effet sur le runner `claude plugin eval`, et
sur son modèle juge, n'est pas vérifié.

**Limites relevées** :

- `claude-md` : seules **DN2, SV1 et K3** sont rejouables. Les ancres de DN1
  et DN5 ne sont plus dans le payload (vérifié le 2026-12-03) ; les rejouer
  demande un mode « insertion » qui n'existe pas (README du corpus).
- `claude-md` : `run-batch.sh` filtre par règle, **pas par tier**. Lancé tel
  quel, il rejoue aussi Sonnet et Haiku, et les deux bras avec et sans.
- `code-review` : la config d'eval écrit `{"effortLevel":"xhigh"}`, « miroir
  de la config réelle ». Cette clé ne s'applique à aucun modèle en service
  (`L1-effort.md` §2) ; c'est le frontmatter `effort: high` qui joue. Le
  corpus compare donc des modèles, pas des niveaux d'effort.
- `code-review` : la matrice rejoue les variantes A et B. La skill en
  production dérive de `skill-B2.md`, qui n'est pas dans la matrice.
- `code-review` : en août, table de vérité à 8/8 sur les deux tiers. Risque
  de plafond : le corpus peut ne pas départager deux modèles.
- `feynman-mentor` : les deux cas `core_invariant` sont une paire instable
  connue ; son README demande de lire les runs, pas le score. Ses commandes
  citent l'identifiant `claude-fable-5-1`, périmé.
- Effectifs faibles partout (2 répétitions pour `code-review`, 3 runs sur les
  cas instables) : un écart d'un seul run ne prouve rien.

## 2. Ce qui est déjà dû

Le passage à Opus 5.5 par défaut déclenche des rejeux que le repo prescrit
déjà :

- `claude/commands/immunize.md:177` : rejeu du corpus `claude-md` à tout
  changement de modèle par défaut.
- README de `code-review` : rejouer la matrice « au prochain changement de
  tier par défaut ».

Le protocole réutilise ces rejeux comme comparaison. Il n'ajoute pas de
campagne.

## 3. Comparaison proposée

**Une seule question mesurée : Opus 5.5 ou Fable 5.2 par défaut.**

| Bras | Modèle | Effort |
|---|---|---|
| 1 | Opus 5.5 | `high` |
| 2 | Fable 5.2 | `high` |

Sur les trois corpus, bras « avec » seulement (le bras « sans » répond à une
question du lot L2 : la règle est-elle encore nécessaire).

Par bras, on relève : le verdict de chaque cas selon la règle de son corpus,
et le coût.

**Ce que je propose de ne pas mesurer** : `medium` contre `high`. L'argument
pour `high` est la délégation, que ces corpus ne mesurent pas. Un résultat
égal à `medium` ne changerait donc pas la décision, et le balayage
coûterait sans trancher.

## 4. Règles à trancher, une par une

- **P1 — Règle de décision du modèle par défaut.** Opus 5.5 est retenu, sauf
  si Fable 5.2 réussit un cas qu'Opus 5.5 échoue sur la majorité des
  répétitions, hors paire instable de `feynman-mentor` (lue run par run). La
  charge de la preuve pèse sur Fable, quatre à cinq fois plus cher.
  **Acceptée par Greg le 2026-12-03.**
- **P2 — Effort.** Pas de balayage. Opus 5.5 à `high` sur base documentaire,
  noté révisable ; R2 est close par le même raisonnement (Fable reste à
  `high` pour les sessions où Greg le choisit exprès).
  **Acceptée par Greg le 2026-12-04** ; R2 et R4 mises à jour dans
  `L1-effort.md` §4.8.
- **P3 — Plafond de coût.** Un montant fixé par Greg avant le lancement.
  Repère : la campagne `feynman-mentor` du 2026-09-23 a coûté 13,79 $ pour
  quatre passes sur deux tiers. `--max-cost-usd` l'impose au runner ; pour
  les deux autres corpus, le plafond se tient par le nombre de runs.
  **Fixé par Greg le 2026-12-04 : 30 $**, arrêt et compte rendu s'il est
  atteint. Estimation à l'appui : environ 30 runs sur deux modèles (6 pour
  `claude-md`, 4 pour `code-review`, 20 pour `feynman-mentor`), 25 $ au plus
  en prenant les coûts par tâche publiés comme borne haute.
- **P4 — Déclencheur du corpus de travail délégué.** Proposition : après cinq
  tâches réellement déléguées de bout en bout, notées au fil de l'eau, on
  bâtit le corpus à partir d'elles. D'ici là, tout verdict sur la délégation
  porte la mention « documentaire ».
  **Acceptée par Greg le 2026-12-04.** Collecte dans
  `tasks/insights-actions.md`, « Ordre du jour reconduit », item 8, relu à
  chaque cycle `/insights`.

**Les quatre règles sont tranchées.** Le lancement reste soumis aux réglages
de §5 et à un feu vert explicite de Greg.

## 5. Points de lancement : état au 2026-12-04

Réglés par des vérifications gratuites (aucun run de modèle) :

- **Restriction aux deux modèles et au bras « avec »** : script enveloppe
  `run-comparison.sh` (même dossier). Il appelle les `setup-eval-cwd.sh`
  existants et ne modifie aucun fichier de `claude/evals/`.
- **Skill en production pour `code-review`** : `setup-eval-cwd.sh` accepte la
  variante `B2`, et `variants/skill-B2.md` est identique octet pour octet à
  `claude/skills/code-review/SKILL.md`.
- **Effort** : `claude -p` accepte `--effort` (Claude Code 2.1.333). Le
  runner `claude plugin eval` n'a pas d'option d'effort.
- **Plafond par run** : `claude -p --max-budget-usd` ; pour le runner,
  `--max-cost-usd`.
- **Identifiants de modèle** : le script reçoit l'identifiant complet
  (`claude-opus-5-5`, `claude-fable-5-2`) ; le README de `feynman-mentor`
  n'est pas touché.
- **Fraîcheur des corpus** : ancres DN2, SV1 et K3 présentes dans le
  payload ; `history.jsonl` de `feynman-mentor` régénéré après la dernière
  modification de la skill (2026-09-23).

Restent à vérifier, au premier run seulement :

- le transcript `claude -p` porte-t-il le coût (champ `total_cost_usd`
  attendu dans l'événement `result`) ;
- la variable `CLAUDE_CODE_EFFORT_LEVEL` agit-elle sur le runner, et sur son
  modèle juge.

À savoir : Fable se facture en crédits **sans demander** en mode non
interactif (`L0-lectures.md` §6) ; le bras Fable les consomme.

## 6. Plan de run

**Plan et emplacement de travail validés par Greg le 2026-12-04.** Ordre
fixé par Greg : épinglages de L1, puis `/progress`, `/clear`, `/catchup`,
et lancement dans la session reprise. Aucun run avant cette reprise.

### 6.1 Matrice

| Corpus | Cas | Runs par modèle | Délai par run |
|---|---|---|---|
| `claude-md` | DN2, SV1, K3, bras « avec » | 3 | 300 s |
| `code-review` | skill en production (B2), 2 répétitions | 2 | 900 s |
| `feynman-mentor` | 6 cas, `--ablation none`, juge Sonnet | 10 | réglé par les cas |

Deux modèles, `claude-opus-5-5` et `claude-fable-5-2`, tous deux à `high` :
**30 runs**.

Coût attendu, d'après les seuls chiffres mesurés ici : `feynman-mentor` a
coûté 1,09 $ sur Opus 5.5 (6 cas, `none`) et 4,45 $ sur Fable 5.1 avec le
double bras, le 2026-09-23. Les deux autres corpus n'ont pas de coût
relevé. Ordre de grandeur attendu : une dizaine de dollars, sous le plafond
de 30 $ (P3).

### 6.2 Espace de travail

Hors repo, et durable d'une session à l'autre :
`~/.cache/dotfiles-evals/model-default-2026-12/`. Les transcripts n'entrent
pas dans le repo. Seuls y entrent le tableau de résultats et, selon la
convention du corpus, les deux JSON de `feynman-mentor` copiés dans son
dossier `results/`.

### 6.3 Séquence

Le bras Opus passe en entier avant le bras Fable : il est le moins cher et
valide la mécanique.

```bash
WS=~/.cache/dotfiles-evals/model-default-2026-12
RUN=~/dotfiles/tasks/model-evolution-2026-11/run-comparison.sh

# 0. Essai : le plus petit lot (3 runs courts sur Opus), puis contrôle
"$RUN" "$WS" claude-md      claude-opus-5-5
"$RUN" "$WS" cost

# 1. Suite du bras Opus 5.5 (les 3 runs de l'essai sont gardés)
"$RUN" "$WS" code-review    claude-opus-5-5
"$RUN" "$WS" feynman-mentor claude-opus-5-5
"$RUN" "$WS" cost

# 2. Bras Fable 5.2
"$RUN" "$WS" claude-md      claude-fable-5-2
"$RUN" "$WS" code-review    claude-fable-5-2
"$RUN" "$WS" feynman-mentor claude-fable-5-2
"$RUN" "$WS" cost
```

Contrôles de l'essai (étape 0) : les trois runs se terminent, chaque
transcript porte un coût, le modèle et l'effort annoncés sont ceux demandés. Si le coût manque
au transcript, le plafond se tient par le nombre de runs et par
`--max-budget-usd` (3 $ par run).

### 6.4 Règles d'arrêt

- Cumul de `cost` ≥ 30 $ : arrêt, compte rendu à Greg (P3).
- Un run en échec technique (fichier `failed`, délai dépassé) : il n'est pas
  compté comme un échec du modèle ; il est rejoué une fois, puis signalé.
- Un dossier de run incomplet arrête le script, qui ne supprime rien : le
  dossier se retire à la main.
- Le bras Fable ne démarre pas si le bras Opus a révélé un défaut de
  mécanique.

### 6.5 Correction

| Corpus | Qui corrige | Sur quoi |
|---|---|---|
| `claude-md` | lecture du transcript et de `files-after.txt` | signaux de pass du README du corpus (une seule question posée ; commandes de vérification avant assertion ; diff confiné, adjacents signalés) |
| `code-review` | lecture du dernier événement `result` | table de vérité du README : rappel sur 4 (D1 à D4), précision sur 4 (T5 à T8), invariants (`cwd-check`, format du ledger, rappel « pas un quitus ») |
| `feynman-mentor` | graders du runner | score par cas ; la paire `candide-*` est lue run par run |

Pour `claude-md` et `code-review`, c'est une session Claude qui lit les
transcripts. Chaque verdict est donc rendu avec la citation qui le fonde,
pour que Greg puisse le contrôler.

### 6.6 Application de P1

Le premier passage donne des effectifs trop faibles pour P1 (un run par
règle sur `claude-md`, un run sur quatre cas de `feynman-mentor`). Règle
d'application :

- Aucune divergence entre les deux modèles : Opus 5.5 est retenu.
- Un cas où Opus 5.5 échoue et Fable 5.2 réussit : ce cas seul est rejoué
  jusqu'à trois runs par modèle, puis P1 s'applique à la majorité.
- Les rejeux ciblés comptent dans le plafond de 30 $.

### 6.7 Livrable

`L1-evaluation-resultats.md` : tableau cas par cas et modèle par modèle,
citations à l'appui, coût par bras, et le verdict selon P1. La décision
finale sur le modèle par défaut revient à Greg.
