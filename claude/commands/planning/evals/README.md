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
