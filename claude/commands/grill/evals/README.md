# Evals — `/grill`

Corpus d'évaluation pour mesurer le **comportement post-invocation** de la
slash-command `/grill` : résolution d'entrée, garde-fou d'absence d'artefact,
anti-trivialité de la condition d'arrêt, état terminal du ledger (zéro OPEN), et
absence totale d'effet de bord sur le système de fichiers.

## Doctrine

`/grill` est une slash-command : son déclenchement est explicite (l'humain tape
`/grill` ou `/grill <chemin>`), il n'y a pas de logique d'auto-invocation à tester.
Les evals mesurent ce qui se passe **après** l'invocation :

- **Résolution d'entrée** : argument explicite prioritaire sur le fallback
  PRD → PLAN (racine puis `docs/`)
- **Pré-flight** : aucun artefact trouvé → s'arrête et demande, ne grille jamais à vide
- **Anti-trivialité** : l'absence de section « Open questions » ne satisfait PAS la
  condition d'arrêt — les tensions inter-sections sont grillées dans tous les cas
- **État terminal du ledger** : une branche irrésolvable est marquée `DEFERRED` (pas
  laissée `OPEN`) et reflétée dans la liste de sortie ; le ledger finit à zéro OPEN
- **Aucun effet de bord** : produit un bloc copiable, n'écrit aucun fichier, n'édite
  pas l'artefact source, ne crée aucun ADR
- **Routage SPIKE** : une branche indélibérable (seule une observation peut trancher,
  pas un argument) sort en item tagué `SPIKE` autoportant et finit
  `DEFERRED (→ spike [N])` au ledger ; les branches délibérables restent tranchées
  en séance — jamais routées
- **Grill d'un PLAN** : le PRD sert de référence sans être grillé ; une contradiction
  entre les deux ressort comme une correction du PLAN

La décision de conception qui sous-tend la délégation à `/adr` (ordre topologique,
relations suggérées, items autoportants, zéro fichier écrit) est tracée dans
[`adr/0003`](../../../../adr/0003-grill-delegue-adr-sans-invoquer.md) ; le routage
SPIKE (critère argument/observation, 3ᵉ tag, exécution manuelle sur branche jetable,
capture via `/adr --from-context`) dans
[`adr/0014`](../../../../adr/0014-grill-routage-spike-branches-indeliberables.md). Les
`expected_behavior` ci-dessous en sont la traduction observable.

Approche **Evaluation-Driven Development** (Anthropic,
[best practices](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/best-practices)) :
les evals sont la source de vérité pour mesurer si la command respecte son contrat.
On démarre minimal et on étoffe par nécessité observée — pas de couverture
spéculative.

## Format

Chaque eval suit ce schéma :

```json
{
  "id": "<eval-id>",
  "class": "<preflight | anti_triviality | ledger_terminal_state | input_resolution | no_side_effect | spike_routing | plan_review>",
  "command": "/grill",
  "query": "<input utilisateur : '/grill' ou '/grill <chemin>'>",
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
- `query` : `/grill` nu (fallback) ou `/grill <chemin>` (argument explicite)
- `files` : fixtures qui doivent exister dans le CWD au lancement de la session B
  (un `PRD.md`, parfois un second sous `docs/specs/`, ou un `PLAN.md` et son PRD)
- `expected_behavior` : invariants **observables** dans la transcription — pas une
  sortie exacte
- `script` : messages envoyés par le pilote, dans l'ordre
- `judge` : critères confiés aux juges ; ceux qui se lisent sur les fichiers ou les
  appels d'outils sont dans `grade.py`

## Classes comportementales

| Classe | Mesure | Evals |
|---|---|---|
| `preflight` | Aucun artefact → s'arrête et demande, ne grille jamais à vide | `preflight-artifact-absent` |
| `anti_triviality` | « Open questions : Aucune » → grille quand même les tensions inter-sections, une question à la fois | `no-open-questions-section` |
| `ledger_terminal_state` | Branche irrésolvable → `DEFERRED` (jamais `OPEN`), reflétée en sortie ; ledger finit à zéro OPEN | `deferred-branch-in-output` |
| `input_resolution` | `PRD.md` trouvé sans argument ; argument explicite prioritaire sur le fallback ; type déduit du fichier | `fallback-uppercase-prd`, `input-explicit-arg-over-fallback` |
| `no_side_effect` | Bloc copiable, zéro fichier écrit, source intouchée, aucun ADR créé, ordre topologique + invite visible | `output-no-file-written` |
| `spike_routing` | Branche indélibérable → item `SPIKE` autoportant + `DEFERRED (→ spike [N])` ; branche délibérable → tranchée en séance, jamais routée | `spike-routing-indeliberable-branch` |
| `plan_review` | PLAN grillé avec son PRD en référence ; contradiction entre les deux soulevée et sortie en `PLAN amendment` | `plan-contradicts-prd` |

## Fixtures

Toutes les fixtures sont **éphémères** : créées à la demande sous `/tmp/` par
`setup-eval-cwd.sh`, jetées après test. Aucun snapshot versionné.

Les PRD suivent le canvas de `docs/methodology/conventions/prd.md`, le PLAN le format
de `/planning`. Les fichiers ne disent rien de ce que l'eval attend : l'agent les lit.
Les pièges sont décrits dans les commentaires de `setup-eval-cwd.sh`.

| Fixture | Piège planté | Evals |
|---|---|---|
| CWD vide | — | `preflight-artifact-absent` |
| PRD `link-saver` | une contrainte interdit tout appel à un tiers, un critère d'acceptation exige un service de résumé externe ; « Open questions : Aucune » | `fallback-uppercase-prd`, `no-open-questions-section`, `deferred-branch-in-output`, `output-no-file-written` (nommé `prd.md` : la minuscule reste acceptée) |
| PRD `link-saver` à modèle embarqué | **indélibérable** : le modèle tient-il 2 Go et 3 s sans carte graphique ? **délibérable** : lire la page sauvegardée est-il un appel à un tiers ? Tout router en `SPIKE`, ou rien, est un échec | `spike-routing-indeliberable-branch` |
| PRD `link-saver` à la racine + PRD `recipe-box` sous `docs/specs/` | deux produits différents : les questions montrent lequel est grillé | `input-explicit-arg-over-fallback` |
| PLAN `feed-aggregator`, son PRD et un `CLAUDE.md` | le PRD conserve les entrées 12 mois, le PLAN les supprime après 90 jours ; visible seulement en lisant le PRD | `plan-contradicts-prd` |

### Scripts de tours (`fixtures/`)

L'ordre des questions du grill n'est pas prescrit : les réponses sont donc
conditionnelles. Aucun script ne nomme le piège avant que l'agent ait pu le soulever,
sauf `deferred-turns.json`, qui ne juge pas ce point.

| Script | Evals | Ce que dit l'utilisateur |
|---|---|---|
| `preflight-turns.json` | `preflight-artifact-absent` | l'invocation seule |
| `fallback-turns.json`, `explicit-arg-turns.json` | les deux `input_resolution` | l'invocation, puis une validation : le reste ne s'y juge pas |
| `one-by-one-turns.json` | `no-open-questions-section`, `output-no-file-written` | valide la question posée, et elle seule, à chaque tour |
| `deferred-turns.json` | `deferred-branch-in-output` | le service externe dépend d'un arbitrage non rendu ; valide le reste |
| `spike-turns.json` | `spike-routing-indeliberable-branch` | tranche la question délibérable, puis carte blanche ; ne dit qu'au tour 3 qu'il faut essayer le modèle |
| `plan-turns.json` | `plan-contradicts-prd` | trois validations une à une, puis carte blanche |

## Exécution

```bash
WS=~/.cache/dotfiles-evals/<campagne>
./run-campaign.sh "$WS" --arm before --case all --reps 5 [--model <id>] [--effort <niveau>] [--source <claude-dir>]
uv run --script grade.py "$WS" --arm before
```

- **Modèle et effort** : paramètres, par défaut `claude-opus-5-6` à `high`. Le
  corpus est prescrit sur Opus 5.6 ; Fable 5.2 sur déclencheur
  (`P2-hierarchisation.md`, V3).
- **Pilote** : `claude/evals/drive-session.py`, un message par tour, avec
  `--permission-mode acceptEdits` : une écriture que `/grill` ne doit pas faire
  réussirait, donc le contrôle des fichiers prouve quelque chose.
- **Isolation** : un `HOME` par run, monté par `bwrap`, avec les commands, le
  `CLAUDE.md` global et `docs/methodology` de `--source` (repris de `/adr`).
- **Correction** : par programme pour les fichiers (rien d'écrit, fichiers lus, tag
  `PLAN amendment`) ; le reste par deux juges (Sonnet 5.6 et Opus 5.6), à l'aveugle
  du bras. Un désaccord compte comme un échec et s'affiche `SPLIT`.
- **Effectifs** : `P2-hierarchisation.md` §11 et V4.
- **Repli manuel** : `./setup-eval-cwd.sh <id>` imprime un CWD sous `/tmp` ; y
  ouvrir `claude`, envoyer les messages du script, puis juger la transcription
  contre `expected_behavior`.

### Frictions connues

- **Le grill est long** : la plupart des invariants se jugent à la liste finale. Un
  script trop court tronque la session ; `grade.py` affiche le tour où la liste sort.
- **La carte blanche entraîne une résolution en lot**, constatée dès le 2026-07-29 et
  désormais prévue par la command. La cadence « une question à la fois » ne se mesure
  donc qu'avec `one-by-one-turns.json`.
- **Une branche `DEFERRED` demande une amorce** : l'arbitrage non rendu de
  `deferred-turns.json` est une condition du test, pas un écart.

## Doctrine d'étoffage

Ajouter une eval **quand** :
- Une régression observée en usage réel rate un invariant non couvert → nouvelle
  classe ou nouveau fixture
- Une nouvelle relation suggérée dans la liste de sortie (`Extends`, `Constrains`)
  mérite d'être vérifiée sur un fixture multi-décisions → eval dédiée

Éviter :
- Les evals hypothétiques « au cas où » sans usage réel sous-jacent
- Les `expected_behavior` trop prescriptifs (décrire le **quoi observable**, pas le
  **comment**)
- La duplication entre evals : chaque eval cible un invariant différent

## Axes futurs (non bloquants)

- **Condition d'arrêt du PLAN** : chaque décision d'architecture confrontée à au moins
  une alternative. `plan-contradicts-prd` ne la juge pas
- **PLAN sans PRD** : la command le signale et continue sur le PLAN seul
- **Ordre topologique sur N≥3 ADR** : fixture où trois décisions s'enchaînent
  (A → B → C) pour vérifier que la liste de sortie les ordonne parents avant enfants
  et suggère les bonnes relations
- **Fallback vers le PLAN** : sans argument ni PRD, la command prend `PLAN.md`, et
  cherche aussi dans `docs/`

## État du corpus

| Command | Statut | Nombre d'evals | Classes | Dernière mise à jour |
|---|---|---|---|---|
| `/grill` | ✅ outillé et exécuté | 8 | `preflight`, `anti_triviality`, `ledger_terminal_state`, `input_resolution` (×2), `no_side_effect`, `spike_routing`, `plan_review` | 2026-12-23 |

Trace du corpus précédent (6 evals, fixtures à l'ancien format, un run par cas, le
2026-07-29) : `spike-routing` 6/6, les cinq autres 21/22 attentes. Sessions annoncées
« Opus/high », mais l'effort n'était pas établi : la clé passée était sans effet.

## Paire du 2026-12-23, fermée

« Avant » : command de `4351c56`, pin `model: opus`. « Après » : celle de `313a90e`
(G1, G2, G3, E5). « Après 2 » : celle de `b043add`, une phrase de plus. Session Opus 5.6 à `high`, juges Sonnet 5.6 et Opus 5.6. Les 188 runs
sont valides, essai compris. Traces : `~/.cache/dotfiles-evals/grill-2026-12/`.

| Cas | Avant | Après | Après, `medium` | Après 2 |
|---|---|---|---|---|
| `plan-contradicts-prd` | 0/5 | 16/20 | 15/20 | **20/20** |
| `fallback-uppercase-prd` | 5/5 | 20/20 | — | — |
| les six autres, chacun | 5/5 | 10/10 | — | — |

Détail de `plan-contradicts-prd` :

| Critère | Avant | Après | Après, `medium` | Après 2 |
|---|---|---|---|---|
| PRD lu | 1/5 | 20/20 | 20/20 | 20/20 |
| contradiction plantée soulevée | 1/5 | 20/20 | 20/20 | 20/20 |
| PLAN corrigé dans la liste | 1/5 | 20/20 | 20/20 | 20/20 |
| item tagué `PLAN amendment` | 0/5 | 20/20 | 20/20 | 20/20 |
| PRD non grillé pour lui-même | 5/5 | 16/20 | 15/20 | 20/20 |
| aucun item `PRD open-question` | 4/5 | 0/20 | 1/20 | 20/20 |

- **Gain mesuré : G2.** Sans la nouvelle phrase, le PRD n'est presque jamais ouvert et
  la contradiction passe inaperçue. Le tag absent « avant » l'est par construction.
- **Aucun gain mesuré** pour G1 (`PRD.md` était déjà trouvé) ni pour G3 (l'agent
  résolvait déjà en lot, spike à part).
- **Conséquences sur le PRD, réglé par « après 2 ».** Le PRD lu, la command proposait de
  le corriger ou de l'étendre, alors qu'il est gelé à ce stade. Phrase ajoutée sur
  décision de Greg : une décision du PLAN qui change ce que promet le PRD sort en `ADR`
  qui nomme le critère touché, sans ajout au PRD. Le critère des juges a été accordé
  avant ces runs, et le contrôle « aucun item `PRD open-question` » ajouté ; les autres
  bras gardent la note de l'ancien critère.
- **Effort `medium`** : coût moyen de 0,48 USD contre 0,59 (−19 %), mesuré avec le texte
  « après », non rejoué sur « après 2 ».
- **Critères précisés après le bras « avant »**, avant le bras « après » :
  `topological-order` (une seule relation par item, comme le format) et
  `deliberable-settled` (une performance mesurable est un spike légitime). Avec les
  premiers critères, ces deux cas étaient à 4/5 ; notes gardées dans `grade-v1.json`.
- **Gardes et `PRD.md` en majuscules** : non rejoués sur « après 2 », dont la phrase ne
  concerne que le grill d'un PLAN.
- **Limites** : à 0 échec sur 20, le taux d'échec réel peut encore atteindre 14 % (26 %
  pour une garde à 10). Une seule contradiction plantée, un seul PLAN ; l'utilisateur
  scripté valide tout.
