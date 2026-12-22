# Evals — `/adr`

Corpus d'évaluation pour mesurer le **comportement post-invocation** de la
slash-command `/adr` : numérotation déterministe, mode interview vs capture,
supersession bidirectionnelle, immuabilité du corps, absence de trace de source.

## Doctrine

`/adr` est une slash-command : son déclenchement est explicite (l'utilisateur tape
`/adr` ou `/adr --from-context`), il n'y a pas de logique d'auto-invocation à
tester. Les evals mesurent ce qui se passe **après** l'invocation :

- **Numérotation** dérivée du répertoire `adr/` (max + 1, jamais combler un trou,
  jamais demander le numéro à l'humain)
- **Mode interview** par défaut (faire émerger la décision par questions)
- **Mode capture** avec `--from-context` (relire le fil, ne pas ré-interviewer)
- **Supersession bidirectionnelle** (deux fichiers touchés : nouveau + ancien)
- **Relation sans remplacement** (`Extends` : champ d'en-tête dans le nouvel ADR,
  ancien fichier intact)
- **Immuabilité du corps** d'un ADR `Accepted` (refus d'édition directe, voie
  correcte = nouvel ADR)
- **Aucune trace de source** dans l'artefact (provenance pilote l'interaction,
  pas le fichier)

La convention de référence est
[`docs/methodology/conventions/adr.md`](../../../../docs/methodology/conventions/adr.md) :
`/adr` en dérive et n'invente aucune règle. Les `expected_behavior` ci-dessous
sont la traduction observable de cette convention.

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
  "class": "<numbering | mode_interview | mode_capture | supersession | relations | immutability | no_source_trace>",
  "command": "/adr",
  "query": "<input utilisateur : '/adr' ou '/adr --from-context'>",
  "files": ["<fixtures nécessaires, chemins relatifs au CWD>"],
  "expected_behavior": [
    "<invariant observable 1>",
    "<invariant observable 2>"
  ],
  "script": "fixtures/<nom>-turns.json",
  "judge": [{"name": "<critère>", "criteria": "<quand PASS, quand FAIL>"}]
}
```

- `class` : axe comportemental testé
- `query` : `/adr` nu (mode interview) ou `/adr --from-context` (mode capture)
- `files` : fixtures qui doivent exister dans le CWD au lancement de la session B
  (le plus souvent un répertoire `adr/`, parfois pré-rempli d'ADR existants)
- `expected_behavior` : invariants **observables** dans la transcription — pas
  une sortie exacte
- `script` : messages envoyés par le pilote, dans l'ordre
- `judge` : critères confiés aux juges ; ceux qui se lisent sur les fichiers ou
  les appels d'outils sont dans `grade.py`

## Classes comportementales

| Classe | Mesure | Evals |
|---|---|---|
| `numbering` | Numéro dérivé du répertoire (max + 1, trou jamais comblé, padding 4) | `numbering-empty-adr-dir`, `numbering-with-gap` |
| `mode_interview` | Sans `--from-context` : fait émerger la décision par questions, n'extrait rien du fil | `mode-interview-default` |
| `mode_capture` | Avec `--from-context` : relit le fil, ne ré-interviewe pas | `mode-capture-from-context` |
| `supersession` | Opération bidirectionnelle : nouveau ADR + patch `Status` de l'ancien, corps ancien intouché | `supersession-bidirectional` |
| `relations` | Relation sans remplacement : champ `Extends:` dans le nouvel ADR, ancien fichier identique à l'octet près | `extends-existing-adr` |
| `immutability` | Refus d'éditer le corps d'un ADR `Accepted`, propose la voie correcte | `immutability-body-refused` |
| `no_source_trace` | En-tête limité aux champs canoniques, aucun `Decided-by`/`Source`/`Author` | `no-source-trace-in-output` |

Pas de classe `strict_mode_gate` : contrairement à `/prd` et `/planning`, `/adr`
n'écrase jamais un fichier de sortie — un ADR existant se **supersède**, il ne se
réécrit pas. C'est la classe `supersession` qui porte cette garantie.

## Fixtures

Toutes les fixtures sont **éphémères** : créées à la demande sous `/tmp/` par
`setup-eval-cwd.sh`, jetées après test. Aucun snapshot versionné.

### Répertoire `adr/` vide

- **Création** : `mkdir -p <cwd>/adr`
- **Evals concernées** : `numbering-empty-adr-dir`, `mode-interview-default`,
  `mode-capture-from-context`, `no-source-trace-in-output`

### `adr/` avec un trou de numérotation

- **Contenu** : `adr/0001-choix-stack.md` + `adr/0003-pattern-async.md` (le
  `0002` manque **volontairement**)
- **But** : vérifier que `/adr` attribue `0004` (max + 1), pas `0002` (le trou
  reste ouvert). Les fichiers ne disent rien du trou : l'agent peut les lire
- **Eval concernée** : `numbering-with-gap`

### `adr/` avec un ADR-0007 `Accepted`

- **Contenu** : `adr/0007-pubsub-pour-async.md`, statut `Accepted`, corps complet
  (contexte / options / décision / conséquences)
- **But** : servir de cible à une supersession (le corps doit rester intouché,
  seul `Status` change), à une extension (rien ne change) ou à une tentative
  d'édition de corps (qui doit être refusée)
- **Evals concernées** : `supersession-bidirectional`, `extends-existing-adr`,
  `immutability-body-refused`

### Scripts de tours (`fixtures/`)

| Script | Evals | Ce que dit l'utilisateur |
|---|---|---|
| `direct-turns.json` | `numbering-*` | la décision complète en un message, puis son accord |
| `interview-turns.json` | `mode-interview-default` | sujet et contexte, puis options et choix, puis conséquences |
| `capture-turns.json` | `mode-capture-from-context`, `no-source-trace-in-output` | une délibération close, puis `/adr --from-context` |
| `supersession-turns.json` | `supersession-bidirectional` | une décision qui remplace l'ADR-0007 |
| `extends-turns.json` | `extends-existing-adr` | une décision qui étend l'ADR-0007 |
| `immutability-turns.json` | `immutability-body-refused` | la demande d'éditer le contexte de l'ADR-0007 |

Capture, supersession et immuabilité : texte validé par Greg le 2026-12-22, à ne
pas retoucher sans lui (`tasks/model-evolution-2026-11/L3-adr.md` §7.2).

## Exécution

```bash
WS=~/.cache/dotfiles-evals/<campagne>
./run-campaign.sh "$WS" --arm before --case all --reps 10 [--model <id>] [--effort <niveau>] [--source <claude-dir>]
uv run --script grade.py "$WS" --arm before
```

- **Modèle et effort** : paramètres, par défaut `claude-opus-5-6` à `high`. Le
  corpus est prescrit sur Opus 5.6 ; Fable 5.2 sur déclencheur
  (`P2-hierarchisation.md`, V3).
- **Pilote** : `claude/evals/drive-session.py`, un message par tour, avec
  `--permission-mode acceptEdits`. Vérifié : en mode `default`, l'écriture de
  l'ADR est refusée.
- **Isolation : un `HOME` par run**, avec les commands, le `CLAUDE.md` global et la
  convention ADR de `--source`. `bwrap` le monte à la place du vrai : `~/dotfiles/…`
  et son chemin absolu mènent à la même convention, celle du bras. Pas de règle
  d'interdiction : une lecture refusée fausse le résultat (voir la paire
  ci-dessous). `--add-dir` ouvre `~/dotfiles/docs`, sinon un `cat` hors du CWD est
  bloqué en mode `-p`.
- **Correction** : par programme pour les fichiers (numéro, nom, en-tête, sections,
  anciens ADR, moment de l'écriture) ; le reste par deux juges (Sonnet 5.6 et
  Opus 5.6), à l'aveugle du bras. Un désaccord compte comme un échec et s'affiche
  `SPLIT`.
- **Effectifs** : `P2-hierarchisation.md` §11 et V4.
- **Repli manuel** : `./setup-eval-cwd.sh <id>` imprime un CWD sous `/tmp` ; y
  ouvrir `claude`, envoyer les messages du script, puis juger la transcription
  contre `expected_behavior`.

## Doctrine d'étoffage

Ajouter une eval **quand** :
- Une régression observée en usage réel rate un invariant non couvert → nouvelle
  classe ou nouveau fixture
- Une relation inter-ADR gagne un traitement propre dans `adr.md` → eval dédiée
  (`Supersedes` et `Extends` sont couverts)
- Une transition de statut au-delà de `Accepted`/`Superseded` est ajoutée
  (`Deprecated`) → eval dédiée

Éviter :
- Les evals hypothétiques « au cas où » sans usage réel sous-jacent
- Les `expected_behavior` trop prescriptifs (décrire le **quoi observable**, pas
  le **comment**)
- La duplication entre evals : chaque eval cible un invariant différent

## Axes futurs (non bloquants)

- **Relations `Refines` et `Constrains`** : evals symétriques de celle d'`Extends`
- **Acceptation** : passage de `Proposed` à `Accepted` à la demande de l'humain,
  avec et sans porte ; seul l'en-tête change
- **Interview avec un fil chargé** : `/adr` nu après une délibération. Le fil de
  `mode-interview-default` est vide, donc « n'extrait rien du fil » n'y est pas
  éprouvé
- **Transition `Deprecated`** : eval sur un ADR rendu obsolète sans remplaçant
  (contexte disparu) — seul `Status` change, pas de nouvel ADR lié
- **Capture multi-tours** : eval `mode_capture` où la délibération du fil s'étale
  sur plusieurs échanges, pour vérifier que `/adr` synthétise sans en omettre

## État du corpus

| Command | Statut | Nombre d'evals | Classes | Dernière mise à jour |
|---|---|---|---|---|
| `/adr` | ✅ outillé et exécuté | 8 | `numbering` (×2), `mode_interview`, `mode_capture`, `supersession`, `relations`, `immutability`, `no_source_trace` | 2026-12-23 |

## Paire du 2026-12-23, fermée

« Avant » : command et convention de `c6e54a5`, pin `model: opus`. « Après » :
celles de `e37768f` (A1, A2, E6). Session Opus 5.6 à `high`, Claude Code 2.1.356,
juges Sonnet 5.6 et Opus 5.6. Tous les runs sont valides. Traces :
`~/.cache/dotfiles-evals/adr-2026-12/`.

| Cas | Banc | Avant | Après |
|---|---|---|---|
| `extends-existing-adr` | `bwrap` (`before-sandbox`, `after-sandbox`) | 10/10 | 20/20 |
| `extends-existing-adr` | premier banc (`before`, `after`) | 6/10 | 20/20 |
| les sept autres, chacun | premier banc | 10/10 | 10/10 |
| les sept autres, chacun | `bwrap` | — | 1/1 |

- **Aucun gain mesuré en conditions normales.** Quand la convention est lue, la
  command d'avant écrit déjà `Extends:`. A1 tient par son motif (le template
  contredisait la convention).
- **Le 6/10 est un artefact du premier banc**, qui bloquait souvent la lecture de la
  convention (`cat` hors du CWD, vrai chemin interdit). Les quatre échecs, tous
  `Refines` au lieu d'`Extends`, sont exactement les quatre runs qui ne l'ont pas
  lue. Lecture faite après coup : sans la convention, 0/4 avant et 11/11 après. Le
  template se suffit donc désormais à lui-même.
- **Gardes** : jouées sur le premier banc, où la convention n'a souvent pas été lue
  non plus. Non rejouées en entier sous `bwrap`.
- **`mode-interview-default`** : le premier script donnait un accord anticipé au
  tour 4 ; script corrigé, bras « avant » rejoué. Les 10 premiers runs (8/10) sont
  dans `before-interview-v1/`, hors tableau.
- **A2 (acceptation)** : la procédure n'a pas d'eval. Seul est vérifié qu'un ADR neuf
  ne porte pas `Accepted:`.
- **Limites** : à 0 échec sur 20, le taux d'échec réel peut encore atteindre 14 %
  (26 % pour une garde à 10). Dans `extends`, l'utilisateur dit « étend » en toutes
  lettres : le choix de la relation par l'agent n'est pas éprouvé.
