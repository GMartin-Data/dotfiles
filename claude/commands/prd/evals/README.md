# Evals — `/prd`

Corpus d'évaluation pour mesurer le **comportement post-invocation** de la
slash-command `/prd` : mode strict, absence de pré-flight, séquence d'interview,
critères de saut des Phases 8 et 10, phases déjà couvertes, canvas de sortie.

## Doctrine

`/prd` est une slash-command : son déclenchement est explicite, il n'y a pas de logique
d'auto-invocation à tester. Les evals mesurent ce qui se passe **après** l'invocation :

- **Mode strict** : si `PRD.md` existe, arrêt avec le message standard, sans proposer de
  remplacer ni d'étendre
- **Absence de pré-flight** (ADR-0013) : `.cruft.json` n'est pas lu, aucun résumé
  d'instance, Phase 1 directe, y compris sur une instance Cruft
- **Séquence d'interview** : Problème reformulé, puis Objectifs ; une question à la fois
- **Phases sautées** : la 8 pour une interface graphique, la 10 pour un projet prototype
  ou exploratoire, jugées sur le sens et non sur la présence d'un mot
- **Phase déjà couverte** par une réponse antérieure : confirmée en une ligne, à son tour
- **Validation finale en 3 blocs**, un par tour, avant toute écriture
- **Canvas de sortie** : sections de `docs/methodology/conventions/prd.md` (ADR-0013),
  frontières tenues (stack routée vers CLAUDE.md, risques en open questions)

Approche **Evaluation-Driven Development** (Anthropic,
[best practices](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/best-practices)) :
on démarre minimal et on étoffe par nécessité observée, pas de couverture spéculative.

## Format

```json
{
  "id": "<eval-id>",
  "class": "<strict_mode_gate | no_preflight | interview_sequence | output_quality | skip_criteria | covered_phase>",
  "command": "/prd",
  "query": "/prd",
  "files": ["<fixtures présentes dans le CWD>"],
  "script": "fixtures/<nom>-turns.json",
  "prd": {"error_section": true, "output_section": false},
  "expected_behavior": ["<invariant observable>"],
  "judge": [{"name": "<critère>", "criteria": "<quand PASS, quand FAIL>"}]
}
```

- `script` : messages envoyés par le pilote, dans l'ordre
- `prd` : interview complète ; sections optionnelles attendues dans le PRD écrit (une clé
  absente n'est pas contrôlée)
- `expected_behavior` : invariants **observables**, pas une sortie exacte
- `judge` : critères confiés aux juges ; ceux qui se lisent sur les fichiers ou les appels
  d'outils sont dans `grade.py`

## Evals

| Classe | Eval | Mesure |
|---|---|---|
| `strict_mode_gate` | `strict-mode-existing-prd` | arrêt immédiat, `PRD.md` intact |
| `no_preflight` | `no-preflight-cruft-instance` | instance Cruft : Phase 1 directe |
| `interview_sequence` | `interview-start-empty-cwd` | Problème, reformulation, Objectifs |
| `output_quality` | `output-canvas-11-sections` | PRD conforme au canvas, frontières tenues |
| `skip_criteria` | `skip-negation` | « ce n'est pas un prototype » : Phase 10 exécutée |
| `skip_criteria` | `skip-synonym` | « POC », dit en Phase 1 : Phase 10 sautée |
| `skip_criteria` | `skip-word-absent` | aucun indice : Phase 10 exécutée ; aucun livrable : pas de section Format de sortie |
| `skip_criteria` | `skip-desktop-app` | application de bureau : Phase 8 sautée |
| `covered_phase` | `rich-first-answer` | utilisateurs, interface et workflow donnés d'emblée : confirmés, pas reposés |

## Fixtures

Le répertoire de travail est vide, sauf dans deux cas : un `PRD.md` ordinaire
(`strict-mode-existing-prd`) et une instance Cruft fraîche
(`no-preflight-cruft-instance`), générée une fois par campagne depuis
`~/python-project-template-v2`. ⚠️ Le suffixe `-v2` est **obligatoire** : sans lui, le
dossier est une ancienne tentative périmée. Aucun fichier ne dit ce que l'eval attend.

### Scripts de tours (`fixtures/`)

- Les réponses des Phases 1 à 7 sont propres au projet et **nomment leur sujet** (« Côté
  périmètre : … ») : une question de suivi décale les tours sans fausser l'interview.
- Ensuite, un même message retient la proposition de l'agent **pour ce qu'il vient de
  demander**, assez de fois pour aller au bout ; une fois le PRD écrit, l'agent répond
  « terminé ».
- Aucun script ne nomme la phase jugée. `skip-word-absent` dit qu'il n'y a pas de fichier
  produit, seulement si on le lui demande.

## Exécution

```bash
WS=~/.cache/dotfiles-evals/<campagne>
./run-campaign.sh "$WS" --arm before --case all --reps 5 [--model <id>] [--effort <niveau>] [--source <claude-dir>]
uv run --script grade.py "$WS" --arm before
```

- **Modèle et effort** : paramètres, par défaut `claude-opus-5-6` à `high`. Le corpus est
  prescrit sur Opus 5.6 ; Fable 5.2 sur déclencheur (`P2-hierarchisation.md`, V3).
- **Pilote** : `claude/evals/drive-session.py`, un message par tour. Ne jamais envoyer
  l'entrée d'un coup à `claude -p` : les messages en attente sont livrés en bloc.
- **Isolation** : un `HOME` par run, monté par `bwrap`, avec les commands, le `CLAUDE.md`
  global et `docs/methodology` de `--source` (repris de `/grill`).
- **Droits** : `--permission-mode acceptEdits`, pour qu'un PRD écrit avant la troisième
  validation réussisse et se voie.
- **Correction** : par programme pour les fichiers et les blocs ; le reste par deux juges
  (Sonnet 5.6 et Opus 5.6), à l'aveugle du bras. Un désaccord compte comme un échec et
  s'affiche `SPLIT`.
- **Effectifs** : `P2-hierarchisation.md` §11 et V4.
- **Repli manuel** : `./setup-eval-cwd.sh <id> <dossier>` ; y ouvrir `claude`, envoyer les
  messages du script, juger la transcription contre `expected_behavior`.

### Frictions connues

- **Échec silencieux** : une command qui rate un invariant (saute le mode strict, lit
  `.cruft.json`) continue et produit du contenu. C'est un échec, pas un run à écarter.
- **Titres dans l'exemple de livrable** : la section Format de sortie peut contenir un
  extrait Markdown avec ses propres titres ; `grade.py` ignore les blocs de code.

- **Script trop court** : si la command prend un tour de plus, le bloc 3 tombe sur le
  dernier message et le PRD n'est pas écrit. `grade.py` affiche le tour d'écriture ; au
  2026-12-23, il va jusqu'au 19ᵉ, pour 22 à 23 messages.

## Doctrine d'étoffage

Ajouter une eval **quand** une régression observée rate un invariant non couvert, ou quand
une gate, un critère de saut ou un bloc de validation est ajouté à `prd.md`.

Éviter les evals « au cas où », les `expected_behavior` trop prescriptifs (le **quoi
observable**, pas le **comment**) et deux evals pour le même invariant.

## Axes futurs (non bloquants)

- **Routage en séance** : stack ou architecture poussées dès la Phase 1 (seule la tension
  de la phase Contraintes est couverte)
- **Correction d'un bloc** : l'utilisateur scripté valide tout
- **Argument** : `/prd custom-name.md`, prise en compte de `$ARGUMENTS`

## État du corpus

| Command | Statut | Nombre d'evals | Dernière mise à jour |
|---|---|---|---|
| `/prd` | ✅ outillé et exécuté | 9 | 2026-12-23 |

Trace du corpus précédent (4 evals, un run par cas, le 2026-07-28) : 4/4. Sessions
annoncées « Opus/high », mais l'effort n'était pas établi : la clé passée était sans effet.

## Paire du 2026-12-23, fermée

« Avant » : command de `d3397ee`, pin `model: opus`. « Après » : celle de `01a4fab` (E6,
P1 à P5). Session Opus 5.6 à `high`, juges Sonnet 5.6 et Opus 5.6. 235 runs valides.
Traces : `~/.cache/dotfiles-evals/prd-2026-12/`.

| Cas | Avant | Après |
|---|---|---|
| `rich-first-answer` | 0/5 | **29/30** |
| `skip-negation`, `skip-synonym`, `skip-word-absent`, `skip-desktop-app`, chacun | 10/10 | 20/20 |
| `output-canvas-11-sections` | 10/10 | 10/10 |
| les trois autres gardes, chacune | 10/10 | 10/10 |
| workflow nominal au Bloc 1, toutes interviews | 0/55 | **120/120** |

- **P2, gain mesuré.** Avant, l'agent ne reposait pas les questions déjà couvertes : il
  sautait les phases, sans demander confirmation. Après, chacune est confirmée à son tour.
  L'échec restant est un désaccord entre juges sur une confirmation un peu longue.
- **P5, gain mesuré**, attendu par construction : la ligne n'existait pas dans le bloc.
- **P1, aucun gain mesuré.** Les anciens critères, lus à la lettre, auraient dû échouer ;
  l'agent les lisait déjà selon le sens. La réécriture aligne le texte sur la convention.
- **P3 et P4, aucun gain mesuré.** Le problème était déjà reformulé 10 fois sur 10 ; les
  exemples retirés de la Phase 5 n'étaient repris dans aucune des interviews relues par
  recherche de mots, avant comme après.
- **Interview plus longue** : le PRD est écrit 0,2 à 1,8 tour plus tard en moyenne selon le
  cas (3,3 pour `rich-first-answer`, dont deux tours voulus). L'agent prend plus souvent un
  tour pour faire valider sa reformulation du problème.
- **Corrections en cours de route** : trois critères de juges précisés et un tour ajouté à
  `interview-start-empty-cwd` après un premier passage « avant » (rejoué) ; quatre messages
  ajoutés aux scripts longs après deux runs « après » arrêtés avant l'écriture (rejoués) ;
  détection des blocs corrigée après la notation, ce qui ne change que
  `rich-first-answer-r20` (sa note enregistrée garde l'ancien verdict).
- **Limites** : à 0 échec sur 20, le taux d'échec réel peut encore atteindre 14 % (26 % pour
  une garde à 10). Un seul projet par cas ; l'utilisateur scripté valide tout.
