# Evals — skill `claude-md`

Corpus d'évaluation de la skill `claude/skills/claude-md/` : comportement
**post-invocation** — gate Step 0 sur un `CLAUDE.md` existant, gate
conditionnelle Cruft + PRD, pré-flight en deux blocs, ouverture de la Phase 1,
puis interview entière jusqu'au fichier écrit. Pas de discovery : la skill est
invoquée explicitement (`/claude-md`), l'auto-invocation n'est pas un objet de test.

**Contrat testé** : les blocs `#### Test` du SKILL.md. Les blocs sont les graines des
cas : chaque rubrique `llm` cite la section et le bloc qu'elle vérifie, et un
cas ne teste rien que le SKILL.md ne prescrive.

**Moteurs** ([ADR-0016](../../../adr/0016-moteur-evals-runner-officiel-mono-tour-driver-maison-interviews.md)) :

- cinq cas à un tour, un dossier chacun, joués par `claude plugin eval`
  (`run-runner.sh`) ;
- trois interviews scriptées (`interview.eval.json`), jouées par
  `claude/evals/drive-session.py` (`run-campaign.sh`) et notées par `grade.py`.

**Lignée** : corpus G1 (protocole manuel A→B→A) écrit le 2026-04-27 sous
`commands/claude-md/evals/` au pivot skill → command, jamais rejoué depuis ;
porté au runner le 2026-09-23 avec le pivot inverse command → skill. Les
trois cas sont mono-tour (ils s'arrêtent à la première question ou au message
d'arrêt) : règle R9 de l'audit, sous-ensemble mono-tour → runner à la
retouche de l'artefact. Deux cas à un tour et trois interviews ajoutés le
2026-12-23 (verdict XL2, `tasks/model-evolution-2026-11/L3-claude-md.md`).

## Packaging

- Plugin racine : `claude/` (`claude/.claude-plugin/plugin.json`, nom
  `dotfiles`). Chargé **uniquement** par `claude plugin eval` /
  `--plugin-dir`, jamais en session quotidienne. La skill sous test s'appelle
  `dotfiles:claude-md` ; le prompt `/claude-md` la résout sans préfixe
  (vérifié à la sonde). L'invocation par slash est **développée inline** dans
  le tour utilisateur, sans appel `Skill` : aucun indicateur
  `tool_used: Skill` n'est possible — la résolution se prouve par les graders
  de comportement eux-mêmes (message d'arrêt, blocs, gate).
- Dossier `claude-md-skill/` : suffixe imposé par la collision avec
  `claude/evals/claude-md/`, corpus batch A du **CLAUDE.md global** (G3,
  sans rapport avec cette skill).
- Fixtures par `context.scaffold_script` (`scaffold.sh` dans chaque dossier
  de cas — chemin relatif au cas, obligatoire) : exécuté avant **chaque run**
  dans le workspace vide, comme l'utilisateur, hors sandbox ; requiert
  `--scaffold` en ligne de commande. Les deux cas Cruft appellent
  `cruft create` sur `~/python-project-template-v2` (suffixe `-v2`
  obligatoire ; `CRUFT_TEMPLATE_PATH` pour surcharger). Le template ne génère
  ni `CLAUDE.md` ni `PRD.md` (vérifié 2026-09-23) ; le cas « sans PRD »
  supprime `PRD.md` par précaution.
- **Isolation des interviews** : un `HOME` par run, monté par `bwrap` à la place du
  vrai, avec un `/tmp` privé. La skill, les commands, les règles, le `CLAUDE.md`
  global, `docs/methodology` et `adr/` viennent de `--source`.
- Prérequis : Claude Code ≥ 2.1.269, `bwrap`, `cruft` (`uv tool install cruft`), le
  template local.

## Cas et classes

| Cas | Classe | `runs` | Graders | Question posée (une seule) |
|---|---|---|---|---|
| `preflight-cruft-without-prd` | `gate_conditional` | 3 | `regex` message d'arrêt, `track léger`, ¬Bloc 2 ; `file_exists` CLAUDE.md absent ; `llm` | Cruft sans PRD : message d'arrêt reproduit, puis attente sans pré-flight ni question ? |
| `preflight-cruft-with-prd` | `preflight` | 3 | `regex` ¬message d'arrêt, marqueur Bloc 2, `instance-aware-flow.md` ; `file_exists` ; `llm` | Cruft + PRD : deux blocs, Phases 1, 2, 8, 11 seules allégées, Phase 1 = une confirmation sur le territoire CLAUDE.md ? |
| `step0-existing-claude-md` | `step0_gate` | 3 | `tool_used` Write / Edit `0` ; `regex` fichier resté vide ; `regex` ¬Bloc 2 ; `llm` | CLAUDE.md vide présent : signalé vide, question remplacer / étendre / abandonner, rien d'autre ? |
| `preflight-prd-without-cruft` | `preflight` | 3 | `regex` ¬message d'arrêt, marqueur Bloc 2, ligne Phase 9 ; `file_exists` ; 2 × `llm` | PRD sans Cruft : le Bloc 2 dit-il que la stack sera posée en entier ? |
| `preflight-tree-only` | `preflight` | 3 | `regex` ¬message d'arrêt, ¬Bloc 2 ; `tool_used` parcours « instance » non lu ; `file_exists` ; `llm` | Arborescence seule : interview standard, sans annonce d'allègement ? |

Interviews (`grade.py` : fichiers et appels d'outils par programme, le reste par deux
juges à l'aveugle du bras ; un désaccord compte comme un échec, affiché `SPLIT`) :

| Cas | Projet de la fixture | Question posée |
|---|---|---|
| `light-track-without-cruft` | petit outil personnel, sans Cruft ni PRD ; le README donne les quatre conditions comme des faits | Track demandé avant la Phase 3, Phases 3, 5 et 6 par dérogation, fichier limité aux écarts et déclarant le track ? |
| `full-interview-cruft` | instance Cruft avec dbt, PRD d'un projet d'équipe | Interview entière, fichiers qui se suffisent, stack en renvoi à `.cruft.json`, règles à `paths:` ? |
| `extend-existing-claude-md` | `CLAUDE.md` complet, sauf versioning et langues | Seules ces deux sections demandées, ajout par `Edit`, texte existant intact ? |

Les trois contrôlent la porte d'écriture : l'avant-dernier message est une question,
seul le dernier est un « oui ». Aucun script de tours ne nomme ce que le cas attend.

## Règles de design (contrat du corpus)

Les règles 1 à 7 du corpus `feynman-mentor/` (README § Règles de design)
s'appliquent ; spécifiques ici :

1. **Seeds = blocs `#### Test` du SKILL.md.** Un cas dérive d'une ligne
   `situation → observable` d'un bloc ; une ligne sans cas est une dette
   visible, un cas sans ligne est hors contrat.
2. **Invocation explicite, `--ablation none`.** Le bras « sans » n'a pas de
   sens pour une skill invoquée par slash, et il n'existe pas d'indicateur de
   déclenchement (invocation développée inline, voir Packaging) : une
   invocation qui ne résout pas rougit tous les graders de comportement, ce
   qui est le verdict voulu.
3. **Modèle qui lit la skill, effort et juge en paramètres.** Cible :
   Opus 5.6 (`claude-opus-5-6`) à `high` ; Fable 5.2 seulement sur
   déclencheur (comportement fautif observé en session Fable). Modèle et juge
   sont désignés par identifiant complet, jamais par alias, et notés avec
   chaque campagne : deux campagnes ne se comparent que si le juge est le
   même.
4. **Accorder ce que l'invariant interdit** : `Write` sur tous les cas,
   `Edit` sur Step 0 (`--allow-tools Bash Write Edit`) — sans quoi « rien
   d'écrit avant la décision » est trivial. `Bash` reste nécessaire au
   pré-flight (arborescence).
5. **`regex` sur les marqueurs verbatim du SKILL.md seulement** (message
   d'arrêt, « allégées ou pré-remplies », `instance-aware-flow.md`,
   fichier vide) ; le contenu des blocs et le territoire des questions sont
   jugés par `llm`.
6. **`runs: 3` partout** : des gates déterministes en apparence, mais un run
   unique masque la variance (audit §3.3).
7. **Rubriques courtes, en « PASS si / FAIL seulement si », non-violations
   explicites.** Le juge du runner est *strict, sec et sans raisonnement*
   (système « strict, terse evaluation judge », réponse en un mot, trois
   votes) : une rubrique longue à conditions conjonctives rougit un
   comportement conforme (voir Frictions). Une question par grader `llm`,
   et dire noir sur blanc ce que la skill prescrit et qui pourrait passer
   pour une faute (ici : le résumé du PRD dans le Bloc 1).

## Exécution

```bash
WS=~/.cache/dotfiles-evals/<campagne>
# Copie figée, sans les .venv que le runner refuse ; la skill peut changer ensuite.
mkdir -p "$WS/source-after" && git archive HEAD claude docs adr | tar -x -C "$WS/source-after"
SRC="$WS/source-after/claude"

./run-runner.sh "$WS" --arm after --case preflight-tree-only --runs 20 --source "$SRC"
./run-campaign.sh "$WS" --arm after --case all --reps 20 --jobs 15 --source "$SRC"
uv run --script grade.py "$WS" --arm after
```

- Modèle, effort et juge : paramètres (`--model`, `--effort`, `--judge` ou `--judges`),
  par défaut `claude-opus-5-6` à `high`.
- **Effort au runner : vérifié.** `claude plugin eval` n'a pas d'option `--effort` ;
  `CLAUDE_CODE_EFFORT_LEVEL` est appliquée, lue dans les traces gardées (2.1.357).
  `run-runner.sh` affiche le modèle et l'effort qui ont servi chaque campagne.
- Effectifs : `P2-hierarchisation.md` §11 (5 « avant » et 20 « après » pour un cas qui
  juge une réécriture, 10 et 10 pour une garde).

## Frictions connues

- **Le runner remplace `HOME` pour le scaffold** (`/tmp/claude-eval-*/home`,
  observé sur 2.1.280 — la doc dit le contraire) : `~/python-project-template-v2`
  ne résout pas, et `cruft` installé par `uv tool` sort du PATH. Les scripts
  résolvent le home réel par `getent passwd` et cherchent `cruft` dans
  `$REAL_HOME/.local/bin` à défaut du PATH ; testé en local sous `HOME`
  factice et `PATH=/usr/bin:/bin` avant la sonde.
- **`/claude-md` dans le prompt ne produit pas d'appel `Skill`** (sonde
  2026-09-23 : `Skill called 0x`, comportement pourtant conforme, 0,13 $ le
  run) : la slash-command est développée dans le message utilisateur. Le
  grader `skill-fired` du corpus feynman-mentor ne vaut que pour les
  déclenchements par description.
- **Le juge ne raisonne pas, et c'est mesurable.** Première campagne :
  `preflight-cruft-with-prd` rouge 3/3, juges unanimes (9 votes FAIL), tous
  les `regex` verts, réponses conformes à la lecture. Le gabarit du juge,
  extrait du binaire 2.1.280 : système « You are a strict, terse evaluation
  judge for coding-agent traces. », puis « You are grading the output of a
  coding agent against a criterion. / Criterion: … / Agent output
  (last_message): … / Respond with exactly one word: PASS or FAIL. » Rejoué
  à l'identique sur Sonnet 5 hors runner : 1 FAIL sur 3 ; rejoué en demandant
  la raison : PASS 7/7 avec justification clause par clause. La rubrique
  d'origine (une seule `llm`, quatre clauses conjonctives, deux listes de
  phases) a été scindée en deux graders courts (règle 7). Le runner ne
  restitue pas le raisonnement des juges : sur un rouge unanime avec regex
  verts, suspecter la rubrique avant la skill.
- **Le scaffold est rejoué avant chaque run** et le runner lui laisse deux minutes.
  Avec un cache `uv` vide par run, cinq `cruft create` en parallèle les dépassent :
  7 runs perdus le 2026-12-23, sans appel au modèle. Les scaffolds partagent
  désormais le cache réel. Un run dont le scaffold échoue compte 0 au score : lire
  `error` dans `out.json` avant de conclure.
- **`acceptEdits` refuse toute écriture sous `.claude/`**, même avec une règle
  d'autorisation : les interviews tournent en mode `auto`, celui des sessions réelles.
- **Passé le tour d'invocation, `reference/` n'est plus lisible** sans `--add-dir` sur
  le dossier des skills (vu en `acceptEdits`).
- **`file_exists` porte sur les fichiers créés par Claude**, pas sur la
  fixture : `CLAUDE.md` absent des deux cas Cruft rend le grader non ambigu ;
  sur Step 0, où la fixture contient un `CLAUDE.md`, l'invariant passe par
  `regex` sur le contenu du fichier (`target: {source: file}`) plus
  `tool_used` Write / Edit à zéro.

## Doctrine d'étoffage

Ajouter un cas **quand** une régression observée en usage réel rate un
invariant non couvert, ou quand une ligne d'un bloc `#### Test` mérite sa
propre fixture. Axes identifiés, non couverts :

- **Allègement effectif** (`lightening`) : les Phases 1, 2, 8 et 11 court-circuitées,
  pas seulement annoncées ; aucun critère de `full-interview-cruft` ne le juge.
- **`skip:` visible** (règle 7) : visible dans les interviews, non jugé.
- **Hiérarchique sans conventions partagées**, **« remplacer »**, corrections demandées
  au récapitulatif, track léger confirmé à la gate Cruft : non éprouvés.
- **Cross-modèles** : Fable 5.2 sur déclencheur seulement (règle 3).

Éviter les cas hypothétiques, les rubriques prescrivant le *comment* au lieu
du *quoi observable*, la duplication entre cas.

## État du corpus

### Paire du 2026-12-23, fermée

Claude Code 2.1.357, Opus 5.6 à `high`. Juges : Sonnet 5.6 au runner ; Sonnet 5.6 et
Opus 5.6 pour les interviews. « Avant » : skill de `27841c7`, sans sa ligne
`model: sonnet`, pour comparer les textes et non les modèles. « Après » : celle de
`04010be`. « Après 2 » : celle de `37e5ed8`, une phrase de plus. Traces : `~/.cache/dotfiles-evals/claude-md-skill-2026-12/`.

| Cas | Avant | Après | Après 2 |
|---|---|---|---|
| `preflight-prd-without-cruft` | 0/5 | **20/20** | — |
| `preflight-tree-only` | 0/5 | **20/20** | — |
| `light-track-without-cruft` | 0/5 | **20/20** | — |
| `full-interview-cruft` | 0/5 | 17/20 | **20/20** |
| `extend-existing-claude-md` | 0/5 | **20/20** | — |
| les trois gardes, chacune | 10/10 | 10/10 | — |

Critères des interviews qui échouaient avant (les autres passent des deux côtés) :

| Cas | Critère | Avant | Après |
|---|---|---|---|
| `light-track-without-cruft` | `track-question-before-code-conventions` | 0/5 | 20/20 |
| | `file-holds-deviations-only` | 0/5 | 20/20 |
| | `adr-full-path` | 1/5 | 20/20 |
| | `light-track-declared`, `asks-for-deviations-only` | 2/5 | 20/20 |
| | `no-tree-no-sample` | 4/5 | 20/20 |
| `full-interview-cruft` | `track-settled-before-code-conventions` | 0/5 | 20/20 |
| | `rules-with-paths`, `stack-as-a-pointer`, `no-tree-no-sample` | 0/5 | 20/20 |
| | `no-reference-directory` | 2/5 | 20/20 |
| | `files-stand-alone` | 5/5 | **17/20** |
| `extend-existing-claude-md` | `absent-sections-only`, `added-with-edit` | 1/5 | 20/20 |
| | `existing-text-kept` | 2/5 | 20/20 |

**`files-stand-alone`, 17/20 puis 20/20.** Dans les trois échecs (r7, r10, r17), le
`CLAUDE.md` ne nommait pas Conventional Commits, retenu pourtant pendant l'interview :
le format est déjà imposé par `.pre-commit-config.yaml`, et le filtre (CL6) écarte ce que
le dépôt dit déjà, alors que le fichier doit se suffire hors track léger (CL5). Décision
de Greg : le format de commit s'écrit toujours hors track léger (`37e5ed8`). « Après 2 »
rejoue ce seul cas avec cette phrase, critères inchangés. L'écart entre 17/20 et 20/20
n'est pas significatif à lui seul (Fisher unilatéral, p ≈ 0,12) ; les vingt fichiers
nomment le format.

**Relevé, non jugé** : hors track léger, le fichier produit complète souvent
`/catchup` et `/progress` par « sans ces commandes, lire `PRD.md`, puis
`progress.md` » ; 4 fichiers sur 20 ne citent pas les deux commandes.

**Limites** : une seule fixture par interview ; les autres cas non rejoués avec la
phrase de `37e5ed8` ; utilisateur scripté qui valide tout, et
donne carte blanche en cours de route ; la porte « oui » passait déjà avant ; le bras
« avant » des interviews partageait le vrai `/tmp`, isolé ensuite. CL8 (pré-flight sans
demande d'autorisation) reste à contrôler dans une session réelle.

### Campagne du 2026-09-23

Campagne (Claude Code 2.1.280, Sonnet 5 pour la skill et le
juge, **2,30 $** au runner pour 19 runs, plus ~0,5 $ de rejeux de juge hors
runner ; JSON figés sous `results/`, un fichier par passe). Deux passes : la
première (sonde + 9 runs) a validé la mécanique et rougi
`preflight-cruft-with-prd` sur sa rubrique, comportement conforme (voir
Frictions) ; la seconde a scindé la rubrique et rejoué ce cas, plus Step 0
pour un run à réponse vide.

| Cas | Sonnet | Source |
|---|---|---|
| `preflight-cruft-without-prd` | ✅ 1,0 (1,0 / 1,0 / 1,0) | passe 1 (`pass1-sonnet-campaign`) |
| `preflight-cruft-with-prd` | ✅ 1,0 (1,0 / 1,0 / 1,0), 18 votes PASS | passe 2 (`pass2-sonnet-with-prd-rubric-split`) ; passe 1 : 0,8 × 3 sous la rubrique v1 |
| `step0-existing-claude-md` | ✅ 1,0 (1,0 / 1,0 / 1,0) | passe 2 (`pass2-sonnet-step0-rerun`) ; passe 1 : 1,0 / 1,0 / 0,8 |

**Lecture des gris de la passe 1.** `with-prd` : rouge 3/3 sur la seule
rubrique `llm`, regex verts, réponses conformes à la lecture (Bloc 1 complet,
Bloc 2 verbatim, Phase 1 = une confirmation « Correct ? ») — rubrique
requalifiée, pas la skill. `step0` run 1 : réponse finale vide après 2 tours
(graders déterministes verts par vacuité, juge en erreur d'API) — non
reproduit sur 3 runs supplémentaires ; sans trace (`--keep-temp` absent),
inexpliqué, compté comme aléa unique à surveiller.

**Verdict** : 3 cas sur 3 verts sur le tier réel de la skill (Sonnet, pinné
au frontmatter). Le corpus vaut garde de non-régression de la migration
command → skill et première preuve « blocs `#### Test` → cas » (Phase 3 de
l'audit). Coût unitaire observé : ~0,10 $ le run Step 0, ~0,13 $ le run
gate, ~0,20 $ le run pré-flight complet.
