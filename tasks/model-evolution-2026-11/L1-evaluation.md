# L1 — Protocole d'évaluation (D7)

> Rédigé le 2026-12-03, après lecture du harnais. **Proposition : aucune eval
> n'est lancée.** Les règles P1 à P4 (§4) se décident une par une, avant
> tout lancement ; chaque verdict est noté sous sa règle.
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
  **Acceptée par Greg le 2026-12-03** ; R2 et R4 mises à jour dans
  `L1-effort.md` §4.8.
- **P3 — Plafond de coût.** Un montant fixé par Greg avant le lancement.
  Repère : la campagne `feynman-mentor` du 2026-09-23 a coûté 13,79 $ pour
  quatre passes sur deux tiers. `--max-cost-usd` l'impose au runner ; pour
  les deux autres corpus, le plafond se tient par le nombre de runs.
  **Fixé par Greg le 2026-12-03 : 30 $**, arrêt et compte rendu s'il est
  atteint. Estimation à l'appui : environ 30 runs sur deux modèles (6 pour
  `claude-md`, 4 pour `code-review`, 20 pour `feynman-mentor`), 25 $ au plus
  en prenant les coûts par tâche publiés comme borne haute.
- **P4 — Déclencheur du corpus de travail délégué.** Proposition : après cinq
  tâches réellement déléguées de bout en bout, notées au fil de l'eau, on
  bâtit le corpus à partir d'elles. D'ici là, tout verdict sur la délégation
  porte la mention « documentaire ».
  **Acceptée par Greg le 2026-12-03.** Collecte dans
  `tasks/insights-actions.md`, « Ordre du jour reconduit », item 8, relu à
  chaque cycle `/insights`.

**Les quatre règles sont tranchées.** Le lancement reste soumis aux réglages
de §5 et à un feu vert explicite de Greg.

## 5. À régler au lancement, pas avant

- Restreindre `run-batch.sh` aux tiers Fable et Opus et au bras « avec »
  (boucle manuelle hors repo, ou modification du script : à décider).
- Faire tourner `code-review` sur la skill en production plutôt que sur les
  variantes A et B.
- Vérifier que le transcript `claude -p` porte le coût, et que la variable
  d'environnement agit sur `claude plugin eval`.
- Remplacer l'identifiant de modèle périmé dans les commandes de
  `feynman-mentor`.
- Fable se facture en crédits **sans demander** en mode non interactif
  (`L0-lectures.md` §6) : le bras 2 les consomme.
