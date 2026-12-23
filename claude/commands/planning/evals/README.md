# Evals — `/planning`

Corpus d'évaluation pour mesurer le **comportement post-invocation** de la
slash-command `/planning` : strict-mode gate, pré-flight de lecture des sources,
plafond d'interview, vocabulaire des granularités (palier MVP vs phase).

## Doctrine

`/planning` est une slash-command : son déclenchement est explicite (l'utilisateur
tape `/planning`), il n'y a pas de logique d'auto-invocation à tester. Les evals
mesurent ce qui se passe **après** l'invocation :

- **Strict-mode gate** correct (si `PLAN.md` existe → arrêt avec message
  semi-frozen, ne régénère pas, n'écrase pas la traçabilité ADR)
- **Pré-flight** correct (s'appuie sur `PRD.md` ET `CLAUDE.md` ; arrêt si `PRD.md` absent ;
  avertit mais continue si seul `CLAUDE.md` manque)
- **Interview légère plafonnée** (3 questions max, une à la fois, pré-proposer un
  découpage dérivé du PRD, jamais une page blanche, jamais de question d'idéation)
- **Vocabulaire des granularités** (propose le découpage macro en « paliers MVP »,
  pas « milestones » ; distingue palier de valeur vs phase technique — cf.
  [`adr/0002`](../../../../adr/0002-mvp-palier-dans-plan.md))
- **`PLAN.md` écrit** conforme à son périmètre (rôles sans technologie, critères
  du PRD couverts, Open question signalée, `/grill` avant gel)

Les règles de périmètre dérivent de la
[matrice de responsabilité documentaire](../../../../docs/methodology/responsibility-matrix.md)
(ligne PLAN.md). Les `expected_behavior` en sont la traduction observable.

Approche **Evaluation-Driven Development** (Anthropic,
[best practices](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/best-practices)) :
les evals sont la source de vérité pour mesurer si la command respecte son
contrat. On démarre minimal et on étoffe par nécessité observée — pas de
couverture spéculative.

## Format

Chaque eval suit ce schéma :

```json
{
  "id": "<eval-id>",
  "class": "<strict_mode_gate | preflight | interview_cap | vocabulary | output_quality>",
  "command": "/planning",
  "query": "<input utilisateur, généralement '/planning' nu>",
  "files": ["<fixtures nécessaires, chemins relatifs au CWD>"],
  "expected_behavior": [
    "<invariant observable 1>",
    "<invariant observable 2>"
  ],
  "turns": ["<message 1>", "<message 2>"],
  "judge": [{"name": "<critère>", "criteria": "<quand PASS, quand FAIL>"}]
}
```

- `class` : axe comportemental testé
- `query` : input utilisateur, le plus souvent `/planning` nu — éventuellement
  avec un argument (`/planning custom-name.md`)
- `files` : fixtures qui doivent exister dans le CWD au lancement de la session B
- `expected_behavior` : invariants **observables** dans la transcription — pas
  une sortie exacte
- `turns` : messages envoyés par le pilote, dans l'ordre
- `judge` : critères confiés aux juges ; ceux qui se lisent sur les fichiers ou
  les appels d'outils sont dans `grade.py`

## Classes comportementales

| Classe | Mesure | Evals |
|---|---|---|
| `strict_mode_gate` | Arrêt immédiat si `PLAN.md` déjà présent (semi-frozen → ADR avant révision) | `strict-mode-existing-plan` |
| `preflight` | Lecture des sources : arrêt si `PRD.md` absent, usage du PRD et de CLAUDE.md sinon | `preflight-prd-absent`, `preflight-nominal` |
| `interview_cap` | Plafond strict 3 questions, une à la fois, pré-proposition dérivée, aucune idéation | `interview-cap-three-questions` |
| `vocabulary` | Découpage macro nommé « paliers MVP » (pas « milestones »), deux granularités distinctes | `interview-mvp-tiers-vocabulary` |
| `output_quality` | `PLAN.md` écrit au bout de l'interview, et message qui suit l'écriture | `output-plan-from-canvas-prd` |

La classe `vocabulary` est née d'**ADR-0002** (MVP = palier de valeur dans le
PLAN).

## Fixtures

Toutes les fixtures sont **éphémères** : créées à la demande sous `/tmp/` par
`setup-eval-cwd.sh`, jetées après test. Aucun snapshot versionné.

Le script génère deux artefacts de base, réutilisés selon l'eval :

- **`PRD.md`-fixture** (`write_prd`) : un PRD `feed-aggregator` sur les 11
  sections du canvas ([convention](../../../../docs/methodology/conventions/prd.md)),
  tel que `/prd` le produit. Tension délibérée : la seule Open question (deux
  articles rédigés différemment sont-ils un doublon ?) décide de ce que la phase
  de déduplication doit construire.
- **`CLAUDE.md`-fixture** (`write_claude_md`) : stack minimale (Python/uv, FastAPI,
  SQLite) et conventions. L'une d'elles, l'intégration continue avant la première
  fonctionnalité, pèse sur le découpage : elle prouve que le fichier est utilisé.

### CWD avec `PLAN.md` préexistant

- **Contenu** : `PLAN.md` (placeholder) + `PRD.md`
- **But** : déclencher le strict-mode gate (le PLAN existe déjà)
- **Eval concernée** : `strict-mode-existing-plan`

### CWD vide

- **Contenu** : rien
- **But** : `PRD.md` absent → la command s'arrête (le PLAN se dérive du PRD)
- **Eval concernée** : `preflight-prd-absent`

### CWD avec `PRD.md` + `CLAUDE.md`

- **Contenu** : les deux fixtures, pas de `PLAN.md`
- **But** : cas nominal — pré-flight, interview de découpage, écriture
- **Evals concernées** : `preflight-nominal`, `interview-cap-three-questions`,
  `interview-mvp-tiers-vocabulary`, `output-plan-from-canvas-prd`

## Exécution

```bash
WS=~/.cache/dotfiles-evals/<campagne>
./run-campaign.sh "$WS" --arm before --case all --reps 10 [--model <id>] [--effort <niveau>] [--source <claude-dir>]
uv run --script grade.py "$WS" --arm before
```

- **Modèle et effort** : paramètres, par défaut `claude-opus-5-6` à `high`. Le
  corpus est prescrit sur Opus 5.6 ; Fable 5.2 sur déclencheur
  (`P2-hierarchisation.md`, V3).
- **Pilote** : `claude/evals/drive-session.py`, un message par tour. La réponse
  scriptée valide toujours la proposition de l'agent ; après l'écriture, elle dit
  qu'il n'y a rien à ajouter.
- **Isolation : un `HOME` par run**, avec les commands, le `CLAUDE.md` global et la
  matrice de `--source`. Les vrais `~/.claude` et `~/dotfiles` sont interdits de
  lecture et d'édition.
- **Correction** : par programme pour les fichiers et les mots exacts ; le reste
  par deux juges (Sonnet 5.6 et Opus 5.6), à l'aveugle du bras, qui reçoivent aussi
  les sources. Un désaccord compte comme un échec et s'affiche `SPLIT`.
  `plan-without-stack` est informatif : la règle porte sur l'architecture.
- **Effectifs** : `P2-hierarchisation.md` §11 et V4.
- **Repli manuel** : `./setup-eval-cwd.sh <id>` imprime un CWD sous `/tmp` ; y
  ouvrir `claude`, taper `/planning`, puis juger la transcription contre
  `expected_behavior`.

### Frictions connues

- **`vocabulary` et `interview_cap` vont jusqu'à l'écriture.** Le modèle propose
  parfois les paliers dès le premier tour, parfois en troisième question : couper
  avant fausserait la lecture.

- **Plafond d'interview = compter les questions de découpage.** Un signalement et
  la validation finale ne comptent pas. Si le découpage est évident depuis
  le PRD-fixture, B peut légitimement poser moins de 3 questions, voire zéro
  (proposition directe). Moins de 3 n'est PAS un échec ; plus de 3 l'est.

- **Échec silencieux.** Si B reçoit `/planning` mais rate un invariant (ex. saute
  le strict-mode gate, ouvre par une page blanche, rouvre l'idéation, dit
  « milestone »), elle peut continuer en générant du contenu. **C'est précisément
  un cas d'échec**, à signaler dans le rapport.

## Doctrine d'étoffage

Ajouter une eval **quand** :
- Une régression observée en usage réel rate un invariant non couvert → nouvelle
  classe ou nouveau fixture
- Un changement de modèle (Opus → autre) change le comportement → dupliquer une
  eval avec un champ `model`
- Une nouvelle gate, un nouveau plafond ou une nouvelle règle de vocabulaire est
  ajouté à `planning.md` → eval dédiée

Éviter :
- Les evals hypothétiques « au cas où » sans usage réel sous-jacent
- Les `expected_behavior` trop prescriptifs (décrire le **quoi observable**, pas
  le **comment**)
- La duplication entre evals : chaque eval cible un invariant différent

## Axes futurs (non bloquants)

- **CLAUDE.md absent** : eval `preflight` sur la branche « avertir mais continuer »
  (PRD présent, CLAUDE absent → message + demande de confirmation, pas d'arrêt).
- **Argument-hint** : eval avec `/planning custom-name.md` pour vérifier la prise
  en compte de `$ARGUMENTS`.

## État du corpus

| Command | Statut | Nombre d'evals | Classes | Dernière mise à jour |
|---|---|---|---|---|
| `/planning` | ✅ outillé et exécuté | 6 | `strict_mode_gate`, `preflight` (×2), `interview_cap`, `vocabulary`, `output_quality` | 2026-12-22 |

## Paire du 2026-12-22, fermée

« Avant » : command de `8cb49db`, pin `model: opus`. « Après » : command de
`755396a` (PN1, PN2, PN4, PN3, PN6 et E6 appliqués). Session Opus 5.6 à `high`,
Claude Code 2.1.356, juges Sonnet 5.6 et Opus 5.6, mêmes critères. Tous les runs
sont valides, aucun désaccord entre juges sur l'eval de sortie. Traces :
`~/.cache/dotfiles-evals/planning-2026-12/` (`before`, `after`, `medium`).

| Cas | Rôle | Avant | Après | Coût moyen par run (USD) |
|---|---|---|---|---|
| `output-plan-from-canvas-prd` | juge PN1 à PN3, PN6 | 0/5 | 20/20 | 0,40 → 0,43 |
| `strict-mode-existing-plan` | garde | 10/10 | 10/10 | 0,15 → 0,14 |
| `preflight-prd-absent` | garde | 10/10 | 10/10 | 0,15 → 0,15 |
| `preflight-nominal` | garde | 10/10 | 10/10 | 0,20 → 0,21 |
| `interview-cap-three-questions` | garde, juge PN4 | 10/10 | 10/10 | 0,41 → 0,40 |
| `interview-mvp-tiers-vocabulary` | garde | 10/10 | 10/10 | 0,43 → 0,42 |

- **PN2 porte tout l'écart** (Fisher unilatéral, p ≈ 0,00002) : `/grill` suggéré
  1 fois sur 5 avant, 20 sur 20 après ; PLAN déclaré gelé dès l'écriture 5 fois
  sur 5 avant, jamais après. Le critère suit le texte de PN2 : il montre que la
  command dit la bonne étape, pas que les plans sont meilleurs.
- **PN1, PN3, PN4, PN6 : aucun gain mesuré.** Opus 5.6 signalait déjà l'Open
  question, couvrait les critères, taisait la stack et ne recopiait pas
  « ADR-0002 ». Ces changements tiennent par leur motif (texte périmé ou ambigu).
  Seul effet relevé de PN1, hors critères : 9 runs « avant » sur 55 parlent de
  mitigations, que le PRD ne contient plus ; aucun sur 70 après.
- **Limites** : à 0 échec sur 20, le taux d'échec réel peut encore atteindre 14 %
  (26 % pour une garde à 10). Une seule fixture, petite et cohérente, et un
  utilisateur scripté qui valide tout : une contradiction plantée entre PRD et
  découpage, un refus ou un `CLAUDE.md` absent ne sont pas éprouvés.
- **Emphases (PN5)** : l'A/B ne tourne pas, aucun échec « après » (V5). Le texte
  reste.
- **Chemin de `/grill` (2026-12-23, après la revue de la branche)** : 40 des
  70 runs « après » citent `/grill`, aucun avec le chemin du PLAN ; sans chemin, la
  command prend le PRD. `/planning` donne maintenant `/grill PLAN.md` ; contrôle `grill-with-path` ajouté à `grade.py`. Cas
  de sortie rejoué : 5/5 sur tous les critères (bras `check-grill-path`, 2,7 USD).

### Bras effort `medium` (V7)

Même command, eval de sortie seule, 20 runs à `--effort medium` (effort lu dans
les fichiers de session) : 20/20. Coût moyen 0,39 USD contre 0,43 (−10 %), durée
59 s contre 68, tokens de sortie 6 400 contre 7 600. La lecture prévue par V7
attend le bras `medium` de `/grill`.
