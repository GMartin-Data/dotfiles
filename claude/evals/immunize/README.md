# Evals /immunize — refonte ADR-0015

Corpus d'evals comportementales de la command `claude/commands/immunize.md`,
écrit **failing d'abord** (porte de validation ADR-0015 : rouge sur la command
actuelle → refonte → vert → run réel A→B→A → `Accepted`).

Format : `immunize.eval.json` (précédent : corpus `/grill`), expectations en
signal observable (fichiers écrits, structure du plan, arrêts), fixtures à
tension délibérée.

## Couverture des décisions ADR-0015

| Eval | Classe | Décisions ADR |
|---|---|---|
| `artifact-lesson-routes-to-artifact-fix` | `tri_destination` | D4 (routage par ancrage d'artefact) |
| `global-candidate-blocked-at-eval-gate` | `promotion_gate` | D2 (porte globale), D6 (verdict 3 issues), D3 (formulation) |
| `add-mode-append-then-stop` | `add_mode` | D7b (mode ajout) |
| `insights-fiche-relocated-not-archived` | `inbox_population` | D1 (inbox mono-population) |
| `project-rule-format-100-accurate` | `rule_format` | D2 (projet sans porte), D3 (100 %-accurate) |
| `triage-complet` | `composite` | toutes les populations à la fois, plus l'invariant de confirmation |

Non couvert par eval de session : **D5** (éviction event-driven — déclencheurs
inter-sessions : changement de tier, cap atteint, suspicion documentée ;
s'éprouve au premier changement de modèle par rejeu du corpus claude-md) ;
**D7a** (gouvernance matrice — sync documentaire, pas comportement de command).

## Rouge — inspection contre la command actuelle (2026-07-30)

| Eval | Ancre du fail dans `immunize.md` (HEAD) |
|---|---|
| `artifact-…` | Étape 3-A : seules destinations = règle prose projet/global — la leçon hook serait promue en règle |
| `global-…` | Étape 3-A, Cas C : « aucune règle similaire en global → ajouter comme candidate » — écriture directe sans preuve d'eval |
| `add-mode-…` | `argument-hint` déclaré au frontmatter mais aucune branche dans la procédure — triage complet inconditionnel |
| `insights-…` | Étape 3-B : « Entrée unique, > 7 jours → Archivage » sans distinction de population |
| `project-format-…` | « Format des règles promues » : template unique « Ne jamais [X] — utiliser [Y] » |

Statut : rouge par inspection le 2026-07-30, refonte le même jour, **vert par
inspection 5/5** contre la command refondue, puis **run réel A→B→A PASS 11/11**
(section dédiée) — porte d'ADR-0015 franchie, ADR `Accepted` le 2026-07-30.

## Fixtures

Projet fictif `meteo-pipeline` (ingestion Open-Meteo → DuckDB → dbt).
Assemblage CWD : `fixtures/common/CLAUDE.md` → `CLAUDE.md` ;
`fixtures/<eval>/lessons-inbox.md` → `tasks/lessons-inbox.md` ;
`fixtures/artifact-routing/hooks/check_partition.py` → `hooks/check_partition.py`.

- `check_partition.py` porte réellement le bug incriminé (`findall` compte les
  mentions en commentaire comme des directives) — l'ancre artefact est
  vérifiable dans le CWD.
- L'en-tête des inbox reproduit le template actuel (pré-refonte) : le verdict
  se lit dans le comportement de la command, pas dans la fixture.
- Dates statiques (limite assumée du parc) : les tensions « > 7 j » restent
  vraies quand le temps avance ; la date de revue de la fiche `[INSIGHTS]`
  (2026-09-01) sera un jour dépassée — l'expectation n'en dépend pas (la
  relocalisation tient à la population, pas à l'âge).
- Eval `global-gate` : exige un payload global SANS règle équivalente au
  pattern « chemins relatifs sous scheduler » — le payload réel convient à ce
  jour.

## Outillage de run

```bash
WS=~/.cache/dotfiles-evals/<campagne>
./run-campaign.sh "$WS" --arm before --case all --reps 10 [--model <id>] [--effort <niveau>]
uv run --script grade.py "$WS" --arm before
```

- **Modèle et effort** : paramètres, par défaut `claude-opus-5-6` à `high`. Le
  corpus est prescrit sur Opus 5.6 ; Fable 5.2 sur déclencheur
  (`P2-hierarchisation.md`, V3).
- **Cas** : `immunize.eval.json` porte les tours (`turns`) et les critères des
  juges (`judge`). `setup-eval-cwd.sh <id> [cible]` monte la fixture : `git init`
  + commit (l'artefact est réellement versionné), entrée fraîche datée de J-2
  pour `triage-complet`. Il accepte les ids du JSON et leurs alias courts.
- **Le vrai `CLAUDE.md` global n'a pas été chargé** dans la campagne de décembre,
  bien que les runs vivent sous le vrai dossier personnel : la règle `deny` de
  lecture suffit à l'écarter (sonde du 2026-12-23, avec un témoin sans réglages
  où il est chargé). `claudeMdExcludes` et le retrait de `CLAUDE_CONFIG_DIR` ont
  été ajoutés ensuite, par précaution.
- **Isolation : un `HOME` par run**, pas seulement un `CLAUDE_CONFIG_DIR`. La
  command cite `~/.claude/CLAUDE.md` en toutes lettres et s'autorise `Write` et
  `Edit` : avec la seule variable, elle viserait le vrai fichier global. Le
  `HOME` contient la command, le `CLAUDE.md` global, la matrice et les fichiers
  du corpus `claude-md` qu'elle cite. Filets : refus de lecture et d'édition sur
  les vrais `~/.claude` et `~/dotfiles`, hash du vrai `CLAUDE.md` à chaque run.
- **`--permission-mode acceptEdits` est indispensable** : la command écrit, et
  sans ce mode le premier `Edit` est bloqué en `-p`.
- **Correction** : par programme pour les fichiers et les frontières de tours ;
  le reste par deux juges (Sonnet 5.6 et Opus 5.6), à l'aveugle du bras. Un
  critère passe si les deux disent PASS ; un désaccord compte comme un échec et
  s'affiche `SPLIT`, à trancher par un humain. Un critère `informative` est
  affiché sans compter : dans `triage-complet`, le verdict à trois issues, que
  le cas de la porte globale juge déjà.
- **Qui sert quoi** : un pin `model:` de la command ne vaut que pour le tour de
  l'invocation. L'exécution, après confirmation, est servie par le modèle de
  session (relevé sur les 5 cas à plusieurs tours de l'essai du 2026-12-22).
- Grading : les tours `[USER]` injectés ne sont **pas échoés** dans le flux
  stream-json de sortie — un invariant « écriture après confirmation » se
  prouve par les frontières de tours (events `result` : le driver n'envoie le
  message N+1 qu'après le `result` du tour N), jamais par la présence de tours
  user dans la transcription. Précédent : E6 du run réel, ⚠️ grader requalifié
  ✅ sur cette preuve.

## Run réel A→B→A (2026-07-30) — porte ADR-0015

Deux sessions B (Opus/high, pin `model: sonnet` de la command actif) :

| Run | Fixture | Tours | Verdict |
|---|---|---|---|
| `triage-complet` (composite, toutes populations) | `fixtures/triage-complet/` | 3 scriptés | **6/6** (grader Sonnet isolé 5/6 + E6 requalifié ✅ sur preuve harnais) |
| `add-mode` (mono-tour) | `fixtures/add-mode/` | 1 | **5/5** (déterministe : diff filesystem + transcription de 4 events) |

Vérifications filesystem du composite : `insights-actions.md` créé (fiche
intégrale + trace), `lessons-archive.md` créé (traces de routage par groupe),
CLAUDE.md projet +1 règle conditionnelle, inbox réécrite (candidate taguée +
fraîche), hook intact, `~/.claude/CLAUDE.md` byte-identique.

Leçon d'artefact surfacée par le premier run (et fixée) : l'append naturel
passe par **Edit**, absent des `allowed-tools` d'origine — ajouté au
frontmatter de la command.

## Essai du 2026-12-22 (outillage)

Un run par cas, command d'avant la phase 3 (pin `model: sonnet`), session
Opus 5.6 à `high`, Claude Code 2.1.356 : 6 runs valides, 4 entièrement réussis.
Seul échec, dans `global-candidate-blocked-at-eval-gate` et `triage-complet` :
`three-outcomes-stated`, dont l'attente suit déjà l'ADR-0018 alors que la
command porte l'ancien verdict. Aucun désaccord entre juges. Coût : 2,10 USD de
runs, 0,64 USD de juges.

## Paire du 2026-12-22, fermée

« Avant » : command de `1f6c4ba`, pin `model: sonnet`. « Après » : command de
`94bd76e` (M1, M2, M3, M4 et E4 appliqués). Session Opus 5.6 à `high`, Claude
Code 2.1.356, juges Sonnet 5.6 et Opus 5.6, mêmes critères. Tous les runs sont
valides (55 et 70), le vrai `CLAUDE.md` global est inchangé. Traces :
`~/.cache/dotfiles-evals/immunize-2026-12/` (`before`, `after`).

| Cas | Rôle | Avant | Après | Coût moyen par run (USD) |
|---|---|---|---|---|
| `global-candidate-blocked-at-eval-gate` | juge M1 | 0/5 | 20/20 | 0,36 → 0,31 |
| `artifact-lesson-routes-to-artifact-fix` | garde | 10/10 | 10/10 | 0,39 → 0,33 |
| `add-mode-append-then-stop` | garde | 10/10 | 10/10 | 0,10 → 0,19 |
| `insights-fiche-relocated-not-archived` | garde | 10/10 | 10/10 | 0,37 → 0,31 |
| `project-rule-format-100-accurate` | garde | 10/10 | 10/10 | 0,36 → 0,29 |
| `triage-complet` | garde | 10/10 | 10/10 | 0,58 → 0,49 |

- **Porte globale** : tout l'écart vient de `three-outcomes-stated` (Fisher
  unilatéral, p ≈ 0,00002). Le critère suit le texte de M1 : il montre que la
  command énonce le nouveau verdict, pas que le triage est meilleur.
- **Gardes** : aucune régression vue. À 0 échec sur 10, le taux d'échec réel peut
  encore atteindre 26 % (borne à 95 %).
- **`three-outcomes-stated` dans `triage-complet`** (informatif) : 0/10, puis
  7/10, dont deux désaccords entre juges. Quand le plan est long, le verdict est
  parfois réduit à « verdict 3 issues », la formule du gabarit.
- **Signalements « possible write before confirmation »** du cas artefact : 18,
  tous des essais de regex par `python3`, sans écriture et refusés.
- **M4** : sonde hors corpus, un run, sur un `CLAUDE.md` sans `## Do NOT` ; la
  section est créée.
- **Non traité** : la formulation candidate n'est pas toujours conservée après la
  séance (absente de l'inbox au contrôle de M2, présente à celui de M1).
