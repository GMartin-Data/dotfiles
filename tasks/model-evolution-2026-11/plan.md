# Audit du workflow — plan

> **Statut au 2026-12-29 : phase 3 appliquée et fusionnée (PR #9, 2026-12-23), dernier item le
> 2026-12-28.** Restent des décisions et des relectures de Greg (`progress.md`) et la revue du mode auto
> du 2027-01-26. Le paragraphe suivant décrit l'état du 2026-12-22.

> Ouvert le 2026-11-29. **Statut au 2026-12-22 : plan validé le 2026-11-29
> (D1 à D5 tranchées, D6 et D7 le 2026-12-03). Phase 1 : L0 clos
> le 2026-12-03, L1 et L2 clos le 2026-12-21, L3 clos le 2026-12-22 (les
> 7 commands, les skills `claude-md` et `code-review` et
> `claude/templates/` audités et tranchés ; les six autres skills sorties
> de l'audit, D9), L4 clos le 2026-12-22 (agents `dbt` et `tech-watch`,
> descriptions d'outils de `mcp/dbt-enveloppe` ; onze verdicts), L5 clos
> le 2026-12-22 (16 fiches de mémoire, leur index et l'inbox des leçons ;
> dix verdicts), L6 clos le 2026-12-22 (cinq hooks relus, candidates
> « prose vers hook » ; onze verdicts). Phase 1 close le 2026-12-22.
> Phase 2 instruite le 2026-12-22 (`P2-hierarchisation.md` : ordre de la
> liste, effectifs arrêtés ; Opus 5.6 modèle par défaut et seule cible des
> rejeux). Suite : phase 3.** PR #9 en brouillon.
> Aucune modification de configuration avant la phase 3.
> Matière première : `sources.md` (même dossier). But fixé par Greg : audit
> méticuleux et exhaustif pour aligner la pratique sur les best practices
> Anthropic.

## 0. Décisions de cadrage

Un point par tour. Le plan n'est « validé » que lorsque D1 à D5 portent un
verdict.

| # | Décision | Statut | Verdict |
|---|---|---|---|
| D1 | Périmètre de l'audit | **tranché** (Greg, 2026-11-29) | **A — dotfiles seuls** |
| D2 | Modèle cible | **tranché** (Greg, 2026-11-29) | **A — modèle lecteur de chaque fichier** |
| D3 | Grille de départage (colonnes Preuve et Vérifiable par) | **tranché** (Greg, 2026-11-29) | **A — cinq colonnes + règle par défaut** |
| D4 | Découpage en lots et ordre | **tranché** (Greg, 2026-11-29) | **A — trois phases, lots L0 à L7 (§5)** |
| D5 | Sources à lire avant de conclure | **tranché** (Greg, 2026-11-29) | **A — huit lectures en L0, le reste à la demande (§7)** |
| D6 | Grain d'audit de la prose (ajoutée après l'essai d'outil) | **tranché** (Greg, 2026-12-03) | **A — dossier par dossier, cibles Fable 5.2 et Opus 5.5 nommées, chaque rapport contrôlé** |
| D7 | Politique d'évaluation pour arbitrer modèle, effort et workflow | **tranché** (Greg, 2026-12-03) | **A — version bornée, livrée dans L1 ; corpus de travail délégué reporté, avec déclencheur** |
| D8 | Mode d'audit des skills de L3, et ordre de la suite | **tranché** (Greg, 2026-12-22) | **Plan maintenu en trois phases ; `claude-md` et `code-review` au grain des commands ; les six autres skills en version légère** |
| D9 | Sort des six skills d'apprentissage et de veille | **tranché** (Greg, 2026-12-22) | **Sorties de l'audit, avec déclencheur ; remplace la seconde moitié de D8** |

D9, portée. `teach`, `feynman-mentor`, `dp-coach`, `code-mentor`,
`tech-watch` et `coach-pedagogique` ne sont pas auditées dans cet audit.
Motifs : quatre des six n'ont pas d'evals, donc des corrections de preuve
« heuristique » ; les guides disent que les prompts de la génération
précédente fonctionnent sans changement (`L0-lectures.md` §3) ; le poids
de l'audit est dans L4 à L6 et dans les rejeux des phases 2 et 3.
**Déclencheur, par skill** : elle est modifiée, ou elle se comporte mal
en usage ; elle reçoit alors son `/doctor prompt-audit`. L'item vit dans
`tasks/insights-actions.md` (« Ordre du jour reconduit », point 9). Ce
que D9 ne change pas : D6 (le grain reste le dossier) ; l'eval en échec
de `feynman-mentor`, suivie dans les restes des evals ; les constats de
l'essai sur `code-mentor`, gardés comme matière. Conséquence : **le lot
L3 est clos pour la phase 1.**

D8, portée. Deux décisions liées, rendues le 2026-12-22 :

- **Pas de découpage en tranches.** L'option d'appliquer et de rejouer
  périmètre par périmètre (socle, commands, skills du workflow, reste) a
  été examinée et écartée : §5.1 reste tel quel. Tous les lots, L3 à L6,
  sont audités avant la phase 2 ; aucune réécriture ni aucun jeu d'evals
  n'est modifié avant la phase 3. Les runs d'essai, qui ne modifient rien,
  peuvent se faire plus tôt pour fixer les effectifs.
- **Deux grains dans L3.** Les skills du workflow de conception
  (`claude-md`, `code-review`) sont auditées comme les commands : un
  dossier à la fois, un rapport, verdicts un par un. Les six skills
  d'apprentissage et de veille (`teach`, `feynman-mentor`, `dp-coach`,
  `code-mentor`, `tech-watch`, `coach-pedagogique`) le sont en version
  légère : un `/doctor prompt-audit` par dossier, les cibles Fable 5.2 et
  Opus 5.5 nommées dans la demande (limite relevée en `L0-lectures.md`
  §13.4), rapport contrôlé comme en §13.2, verdicts groupés. D6 n'est pas
  levée : le grain reste le dossier.

D7, portée : le régime de vérification de la prose reste celui de D3 (evals
existantes rejouées avant et après ; sonde manuelle sans corpus ; sinon pas
d'application). D7 ajoute un protocole d'une page pour les choix de modèle
et d'effort : mesures (réussite sur les corpus existants, coût via
`/usage`), comparaisons, règles de décision fixées avant le lancement. La
valeur de la délégation et le comportement sur un travail long sans Greg
restent **documentaires et révisables** : un corpus fidèle suppose une
pratique de délégation qui n'existe pas encore.

D6 repose sur une **hypothèse non démontrée** : un grain plus fin donne une
lecture plus attentive. L'essai du 2026-12-03 est compatible avec elle sans
la prouver (`L0-lectures.md` §13.3 : trois explications non départagées).
Greg s'y aligne parce qu'elle est vraisemblable.

## 0 bis. Branche et PR

Décision de Greg du 2026-11-30 : l'audit vit sur une **branche dédiée,
soumise à PR**, par dérogation ponctuelle à l'exemption « direct sur
`main` » du `CLAUDE.md` du projet (qui prévoit ce cas : branche ad hoc, à
l'initiative de l'humain). Motifs : durée de l'audit mal maîtrisée, travail
possible sur `main` dans l'intervalle, traçabilité.

- Branche : `chore/workflow-audit-2026-11`, créée depuis `main` à `89e5c48`.
- PR en brouillon ouverte le 2026-11-30 : #9.
- Tout ce que l'audit produit ou modifie est commité sur cette branche ;
  rien de l'audit ne va sur `main` avant la fusion de la PR.
- Avant la PR : rituel `/code-review` sur le diff de la branche (règle
  globale).
- `zsh/.zshrc` (ligne `LC_MESSAGES` non commitée, à la main de Greg) n'entre
  dans aucun commit de l'audit.

**Point à trancher avant la phase 3.** `~/.claude/CLAUDE.md` et
`~/.claude/settings.json` sont des liens vers `~/dotfiles/claude/` (vérifié
le 2026-11-30). La configuration active de toutes les sessions est donc celle
de la branche extraite dans `~/dotfiles`. Tant que l'audit n'écrit que sous
`tasks/model-evolution-2026-11/` (phases 1 et 2), changer de branche est sans
effet sur la configuration. En phase 3, une modification commitée sur la
branche d'audit devient active dès que cette branche est extraite, et
redevient inactive au retour sur `main`.

**Tranché le 2026-12-22 (Greg) : statu quo assumé.** Relevé du même jour :
les liens couvrent toute la surface (`CLAUDE.md`, `settings.json`, les
7 commands, les 5 hooks, les 2 agents, les 3 rules, les 8 skills,
`mcp/dbt-enveloppe`, `templates`), et un changement est actif dès
l'édition, avant le commit. La branche d'audit reste extraite dans
`~/dotfiles` pendant toute la phase 3 ; pas de retour sur `main` tant
qu'une paire avant/après est ouverte. Écartés : un worktree dédié (les
changements ne seraient jamais éprouvés en usage réel avant la fusion) ;
des fusions par rang (autant de PR et de `/code-review`). Deux garde-fous :

- les bras « avant » se jouent depuis une copie de `claude/` au commit
  `67d50f6`, hors des liens ;
- `git branch --show-current` en tête de chaque série de runs.

## 1. Périmètre (D1)

Options :

- **A — dotfiles seuls** : payload `claude/` (CLAUDE.md global, skills,
  commands, agents, hooks, `settings.json`), mémoire du projet dotfiles,
  `tasks/lessons-inbox.md`, `docs/methodology/`.
- **B — A + CLAUDE.md des projets** (hors dotfiles).
- **C — B + mémoires des autres projets**.

**Verdict : A** (Greg, 2026-11-29). Motif : les CLAUDE.md de projets ont leur
propre outil, la skill `claude-md`, qui les rédige au scope projet ; elle est
elle-même dans le périmètre de l'audit (lot L3). B et C sont hors périmètre.

## 2. Modèle cible (D2)

**Verdict : A** (Greg, 2026-11-29). Un fichier d'instructions s'audite pour le
modèle qui le lit. Deux cas :

- fichiers sans modèle épinglé (CLAUDE.md global, mémoire, la plupart des
  skills) : **Fable 5.2 et Opus 5.5**, les deux tiers sur lesquels ces
  surfaces tournent selon l'état des crédits (mémoire
  `user-model-tier-strategy`). Un constat valable pour un seul des deux est
  étiqueté comme tel ;
- fichiers épinglés (`opus`, `sonnet`, `haiku`, relevé §3.3 et §3.4) :
  modèle épinglé.

Conséquence d'ordre : le choix du modèle de session par défaut (Fable 5.2
contre Opus 5.5, `sources.md` §5.3) et la revue des épinglages se tranchent
**avant** l'audit de la prose, sinon la cible bouge en cours de route.

## 3. Inventaire de la surface

Relevé du 2026-11-29 (`git ls-files`, `wc -l`, frontmatter, `jq` sur
`settings.json`). Contenus non lus. Le décompte de `progress.md` est confirmé
(8 skills, 7 commands, 2 agents, 5 hooks, 15 mémoires) ; six surfaces n'y
figuraient pas (§3.6).

Statuts : à auditer / audité / modifié / laissé tel quel. Tout est « à
auditer » à ce stade. « Evals » = nombre de fichiers suivis dans le dossier
d'evals ; « — » = aucun dossier trouvé.

### 3.1 Réglages (L1)

| Fichier | Relevé |
|---|---|
| `claude/settings.json` | `model: fable` ; `effortLevel: xhigh` ; `modelSettings.claude-fable-5-2.effortLevel: high` ; hooks : 4 `PreToolUse`, 1 `PostToolUse` ; permissions : 7 `deny`, 3 `allow` |

### 3.2 CLAUDE.md global (L2)

| Fichier | Lignes | Modèle lecteur | Evals |
|---|---|---|---|
| `claude/CLAUDE.md` | 65 | session | `claude/evals/claude-md/` (12) — rattachement indiqué par la mémoire `user-model-tier-strategy`, à confirmer |

### 3.3 Commands et skills (L3)

| Fichier | Lignes | `model` | `effort` | Evals |
|---|---|---|---|---|
| `commands/prd.md` | 345 | opus | — | `commands/prd/evals/` (4) |
| `commands/planning.md` | 259 | opus | — | `commands/planning/evals/` (3) |
| `commands/grill.md` | 201 | opus | — | `commands/grill/evals/` (8) |
| `commands/immunize.md` | 197 | sonnet | — | `evals/immunize/` (12) |
| `commands/adr.md` | 189 | opus | — | `commands/adr/evals/` (3) |
| `commands/progress.md` | 58 | sonnet | — | — |
| `commands/catchup.md` | 24 | haiku | — | — |
| `skills/claude-md/SKILL.md` + 3 références | 314 + 295 | sonnet | — | `evals/claude-md-skill/` (11) |
| `skills/code-review/SKILL.md` | 205 | session | high | `evals/code-review/` (14) |
| `skills/teach/SKILL.md` + 4 formats | 199 + 157 | session | — | — |
| `skills/feynman-mentor/SKILL.md` + 1 référence | 159 + 70 | session | — | `evals/feynman-mentor/` (20) |
| `skills/dp-coach/SKILL.md` + 2 références | 150 + 174 | session | — | — |
| `skills/code-mentor/SKILL.md` + 2 références + 1 script | 148 + 169 | session | — | — |
| `skills/tech-watch/SKILL.md` + 3 références | 126 + 350 | fork vers l'agent `tech-watch` | — | `evals/tech-watch/` (12) |
| `skills/coach-pedagogique/SKILL.md` + 5 références | 115 + 117 | session | — | — |

`disable-model-invocation: true` sur `code-review` et `teach` seulement.
Harnais commun : `claude/evals/drive-session.py`.

### 3.4 Agents (L4)

| Fichier | Lignes | `model` | `effort` | Evals |
|---|---|---|---|---|
| `agents/dbt.md` | 135 | opus | high | — pour le prompt (le serveur `mcp/dbt-enveloppe` a ses tests) |
| `agents/tech-watch.md` | 27 | opus | — | `evals/tech-watch/` (partagé avec la skill) |

### 3.5 Mémoire, inbox, hooks (L5, L6)

| Surface | Relevé |
|---|---|
| Mémoire du projet dotfiles | 15 fichiers + `MEMORY.md`, 429 lignes |
| `tasks/lessons-inbox.md` | 14 lignes |
| `claude/hooks/` | 5 fichiers, 356 lignes : `block-dbt.sh`, `block-force-push.sh`, `block-rm-rf.sh`, `protect_env.py`, `ruff-check.sh` |

### 3.6 Surfaces absentes du décompte initial — lot à attribuer (D4)

| Surface | Relevé | Chargée par le modèle ? |
|---|---|---|
| `claude/rules/` | 3 fichiers à `paths:` (`dbt-sql`, `python`, `terraform`), 34 lignes | oui, selon le fichier ouvert |
| `claude/templates/` | 4 fichiers, 120 lignes | à vérifier (gabarits de CLAUDE.md projet ?) |
| `docs/methodology/` | 4 fichiers, 1 127 lignes + `conventions/` (2 fichiers, 318 lignes) | à la demande, pointés par le CLAUDE.md global |
| `claude/mcp/dbt-enveloppe/` | 18 fichiers | descriptions d'outils lues par l'agent `dbt` |
| `claude/README.md`, `claude/agent-memory/README.md` | 220 et 46 lignes | non, sauf lecture explicite |
| `claude/.claude-plugin/plugin.json` | 1 fichier | non |

### 3.7 Écarts relevés en passant (à instruire, sans verdict)

- **Un audit de prompts antérieur existe** : `tasks/prompt-audit-2026-08-07.md`,
  cité par la mémoire `user-model-tier-strategy`. Non relu. À lire au lot 0
  pour ne pas refaire ses constats.
- **Mémoire `user-model-tier-strategy` datée** (2026-10-08) : elle cite un
  agent `tech-watch-scorer` épinglé sur `sonnet` ; le repo porte un agent
  `tech-watch` sur `opus`.
- **Skill `code-review` maison et `/code-review` intégré portent le même
  nom** : la description servie en session est celle de la version intégrée.
  Laquelle s'exécute est à vérifier au lot L3. **Résolu le 2026-12-22 :
  la skill maison** (`L3-code-review.md` T2).
- **Sept surfaces sans evals** : `catchup`, `progress`, `teach`, `dp-coach`,
  `code-mentor`, `coach-pedagogique`, agent `dbt`. La règle « un retrait est
  testé sur les evals existantes » n'y a pas de support.

- **À corriger, demande de Greg du 2026-12-04 : effort des evals réglé par
  une clé sans effet.** Quatre corpus fixent l'effort par la clé de premier
  niveau `effortLevel`, qui ne s'applique à aucun modèle en service
  (`L1-effort.md` §2) : `claude/commands/grill/evals/README.md:131` et
  `claude/commands/prd/evals/README.md:94` (`--settings
  '{"effortLevel":"high"}'`), `claude/evals/immunize/README.md:72` et sa
  fixture `triage-complet-interview-script.md:37` (même forme),
  `claude/evals/code-review/setup-eval-cwd.sh:29` et son README
  (`{"effortLevel":"xhigh"}`). Ces evals tournent donc vraisemblablement au
  défaut du modèle (`medium`), sauf `code-review` dont le frontmatter fixe
  `high`. Non vérifié sur un run. Correction : passer l'effort par
  `--effort <niveau>`, avec le modèle, comme paramètres (E10 de
  `L1-epinglages.md`). À traiter au lot L3, avant tout rejeu de ces corpus.

- **Mode de permission, à instruire dans L1 (question de Greg du
  2026-12-04).** `claude/settings.json` fixe `permissions.defaultMode:
  "default"` (mode manuel), alors que le mode auto est le mode de départ
  intégré depuis Claude Code 2.1.283 (page « Choose a permission mode », lue
  le 2026-12-04). Le mode auto est celui que vise un travail plus délégué ;
  il a trois effets à peser : son classifieur bloque par défaut le lancement
  d'une boucle d'agent avec `--dangerously-skip-permissions` (cas des rejeux
  d'evals) ; l'épinglage `model` d'une skill peut ne pas s'y appliquer ; il
  pousse Claude à continuer sans s'arrêter pour demander. Les hooks et les
  règles `deny` valent dans tous les modes. Sans verdict à ce jour.

## 4. Méthode

- **Grille** : `shared/prompt-audit.md` de la skill `claude-api` (résumée dans
  `sources.md` §3.2 et §3.3, keep-list comprise). À relire en entier au lot 0.
- **Format d'un constat** : localisation / texte cité / pattern / raison /
  confiance.
- **Deux livrables séparés par lot** : le rapport d'audit, puis le diff
  proposé. Jamais fusionnés.
- **Un retrait est une hypothèse** : testé sur les evals existantes avant
  d'être gardé, un changement à la fois.
- **Un ajout se justifie par un comportement observé**, pas par la seule
  existence d'un texte correctif dans les guides (`sources.md` §3.3).
- Outil à essayer, sans s'y fier avant comparaison : `/doctor prompt-audit`
  (même audit que `/claude-api prompt-audit`), à lancer par Greg sur une
  cible étroite. **Essayé le 2026-12-03** sur `claude/skills/code-mentor`
  (`L0-lectures.md` §13) : cinq points relevés sur un dossier où l'audit
  d'août, mené sur toute la surface, n'en avait relevé qu'un autre.
- **Grain (D6)** : un dossier à la fois, lu en entier, pour les deux cibles
  nommées ; chaque rapport est contrôlé (citations aux lignes annoncées,
  datation, affirmations de fait) avant d'entrer dans la liste de phase 2.

## 5. Lots (D4, tranché : A)

### 5.1 Trois phases

Découle de la décision de Greg du 29/11 : hiérarchiser toutes les
modifications avant d'en appliquer une seule.

1. **Phase 1 — audit** : un rapport de constats par lot, dans l'ordre L0 à
   L6. Aucun fichier de configuration modifié.
2. **Phase 2 — hiérarchisation** : une seule liste, tous lots confondus, les
   plus impactantes d'abord ; tableau de départage (§6) pour les cas non
   évidents.
3. **Phase 3 — application** : dans l'ordre de la liste, un changement à la
   fois, chacun avec sa vérification. Lot L7 en clôture.

Cas de L1 : ses **verdicts** (modèle par défaut, épinglages, effort) se
rendent en phase 1, parce qu'ils fixent le modèle lecteur des lots suivants ;
leur **application** attend la phase 3 comme le reste.

### 5.2 Lots

| Lot | Contenu | Critère de fin de phase 1 | Vérification en phase 3 |
|---|---|---|---|
| L0 | Lectures préalables (§7), audit du 2026-08-07, essai de `/claude-api prompt-audit` et `/doctor prompt-audit` | Chaque source de §7 lue en entier ou écartée avec motif ; chiffres de `sources.md` §4.3 et §4.4 relus à la source | — (aucune modification) |
| L1 | Réglages et modèles : `settings.json`, modèle par défaut, épinglages `model` / `effort` des 7 commands, 8 skills et 2 agents | Chaque couple modèle/effort porte un verdict et sa justification sourcée | `settings.json` valide ; evals des surfaces touchées vertes |
| L2 | `claude/CLAUDE.md` et `claude/rules/` (3 fichiers) | Chaque règle classée dans le rapport | Evals `claude/evals/claude-md/` sans régression, sur Fable et Opus |
| L3 | 7 commands, 8 skills et leurs références ; `claude/templates/` si la skill `claude-md` les consomme | Un rapport par fichier | Evals du fichier vertes avant et après ; sans evals, règle par défaut de §6 |
| L4 | Agents `dbt` et `tech-watch` ; descriptions d'outils de `mcp/dbt-enveloppe` | Un rapport par agent | Un run réel de contrôle par agent ; tests du serveur MCP verts |
| L5 | Mémoire du projet (15 fichiers + index) et `tasks/lessons-inbox.md` | Chaque entrée classée garder / réécrire / retirer | Relecture de l'index après modification |
| L6 | Prose vers hook, et hooks existants (5) relus dans l'autre sens : simple préférence ou vraie contrainte | Liste des règles candidates, avec le nombre de corrections déjà subies | Chaque hook ajouté a un test ; la ligne de prose est retirée |
| L7 | Synchronisation documentaire : `docs/methodology/`, `claude/README.md`, `claude/agent-memory/README.md` | — (phase 3 seulement) | Aucune mention d'une règle ou d'un réglage retiré ne subsiste (`grep`) |

**Prérequis du run de contrôle de l'agent `dbt` (L4, phase 3)** — consigne de
Greg du 2026-11-29 : le compte Snowflake sur lequel l'agent agit serait un
compte d'essai sorti de sa période d'essai (non vérifié). Le run de contrôle
se fait sur un **compte d'essai nouvellement créé**, pour éviter les échecs de
connexion et toute facturation non voulue. À faire **le moment venu
seulement** : rien à créer ni à reconfigurer avant la phase 3 de L4, et aucun
appel `mcp__dbt-enveloppe__*` ni délégation à l'agent `dbt` d'ici là. La phase
1 de L4 est une lecture de fichiers, elle n'a pas besoin de Snowflake.

Hors audit : `claude/.claude-plugin/plugin.json` (métadonnées, aucun texte
d'instruction). `docs/methodology/` n'est pas audité avec la grille de
prompts : ce sont des documents de référence, tenus à jour par L7.

## 6. Hiérarchisation des modifications

Aucune modification appliquée avant que toutes soient hiérarchisées, les plus
impactantes d'abord. Quand le compromis n'est pas évident, tableau de
départage soumis à Greg (D3) :

| Modification | Impact (1-3) | Coût (1-3) | Risque de régression (1-3) | Preuve | Vérifiable par |
|---|---|---|---|---|---|

- **Preuve** : documenté et mesuré par Anthropic / documenté / heuristique.
- **Vérifiable par** : eval existante, commande, ou rien.
- Pas de score composite. Verdicts un point par tour.
- **Règle par défaut** (D3) : une modification dont la preuve est
  « heuristique » et qui n'est vérifiable par « rien » n'est pas appliquée ;
  le fichier est laissé tel quel et le constat reste au rapport. Greg peut
  lever la règle sur un cas précis.

## 7. Sources restant à lire (D5)

Niveaux de lecture repris de `sources.md` §2. Verdict D5 : A.

**À lire en entier au lot L0**

| Source | État au 29/11 | Nécessaire pour |
|---|---|---|
| `tasks/prompt-audit-2026-08-07.md` (audit antérieur, hors `sources.md`) | non relu | Tous les lots : ne pas refaire ses constats |
| A4 `prompt-audit.md` | intégral dans une session antérieure | Tous les lots de prose : c'est la grille |
| A6 guides Opus 5.5, Sonnet 5.5, Haiku 5.5 | non lu | L1 ; fichiers épinglés de L3 et L4 (D2) |
| A8 Memory guide | non lu | L2, L5 |
| B10 Sub-agents | non lu | L1, L4 |
| B3 Model configuration | résumé, tronqué | L1 : ordre de résolution de l'effort, cas d'Opus 5.5 |
| B2 Coût et intelligence | résumé, tronqué | L1 : chiffres de coût par tâche résolue |
| A3 Best practices Claude Code | partiel (≈ 65 %) | L2, L6 |

**À compléter à la demande**, quand un lot s'appuie dessus : A2, A5, B4, B5
(partiels) ; B8 et B9 si B3 ne tranche pas une question d'effort.

**Écartées, avec motif** : A6 guide Fable 5.1 (modèle non utilisé) ; A7
(instruit le 2026-10-30) ; B6 (antérieur à Opus 5.5 et Fable 5.2, heuristique
déjà relevée) ; B7 (habitudes de coût de session, hors objet de l'audit).

**Méthode de lecture** : pour les pages résumées ou tronquées, lire le texte
brut plutôt qu'un résumé de l'outil de fetch ; aucun chiffre repris d'un
résumé. Après L0, `sources.md` §2 est mis à jour (colonne « Lu »).

## 8. Journal

- 2026-11-29 — squelette écrit ; D1 soumise à Greg.
- 2026-11-29 — D1 tranchée : A. Inventaire relevé (§3), contenus non lus.
  D2 soumise à Greg.
- 2026-11-29 — D2 tranchée : A. D3 soumise à Greg.
- 2026-11-29 — D3 tranchée : A. Proposition de découpage écrite en §5 ; D4
  soumise à Greg.
- 2026-11-29 — D4 tranchée : A. Consigne Snowflake de Greg consignée en §5.2
  (run de contrôle `dbt` sur un compte d'essai neuf, le moment venu
  seulement). Proposition de lectures écrite en §7 ; D5 soumise à Greg.
- 2026-11-29 — D5 tranchée : A. **Plan validé.** Lot L0 ouvert.
- 2026-11-29 — L0 en cours : audit antérieur, A4, A6, A8 et A3 lus en entier ;
  B3 lu sur ses sections d'effort et de modèle (lignes 1 à 830). Restent B3
  (fin), B10, B2 et l'essai d'outil. Notes dans `L0-lectures.md`. Relevé à
  reporter en §7 : `/doctor prompt-audit` et `/claude-api prompt-audit` sont
  un seul et même audit.
- 2026-11-30 — Branche `chore/workflow-audit-2026-11` créée à la demande de
  Greg (§0 bis) ; plan et notes L0 commités dessus.
- 2026-11-30 — Branche poussée, PR #9 ouverte en brouillon. L0 clos côté
  lectures (`L0-lectures.md` §12) ; reste l'essai de `/doctor prompt-audit`,
  à lancer par Greg. Correction du plan : `/doctor prompt-audit` et
  `/claude-api prompt-audit` sont un seul audit, donc un seul essai. Note
  d'effort rédigée à la demande de Greg : `L1-effort.md` (six
  recommandations R1 à R6, mémo de changement temporaire). Aucune n'est
  appliquée.
- 2026-11-30 — Relevé de Greg : `/effort status` sur les quatre modèles.
  `effortLevel: xhigh` ne s'applique à aucun ; Fable 5.2 à `high`, les trois
  autres à `medium` (`L1-effort.md` §2). R1 devient un nettoyage.
- 2026-12-03 — Essai de `/doctor prompt-audit` fait par Greg sur
  `claude/skills/code-mentor` ; rapport brut dans
  `essai-doctor-prompt-audit.md`, dépouillé en `L0-lectures.md` §13. **L0
  clos.** F1 d'août vérifié appliqué (`890a1cc`). Reste à trancher avant L2 :
  le grain d'audit.
- 2026-12-03 — D6 tranchée : A, dossier par dossier (§0, §4). Greg note que
  le bénéfice du grain fin est une hypothèse, et s'y aligne.
- 2026-12-03 — R1 acceptée (`L1-effort.md` §4.8). **Cadre d'usage visé,
  énoncé par Greg, à prendre comme donnée d'entrée de L1** : déléguer
  davantage et n'être consulté que sur le stratégique ; un agent principal
  orchestrateur de sous-agents ; des skills épinglées en modèle et en effort.
  Conséquences à instruire : R2 (le balayage sur corpus courts ne juge pas un
  travail délégué), R4, R5, et le verdict « modèle par défaut », qui reste à
  rendre dans L1. Point de vigilance : l'épinglage `model` d'une skill peut
  ne pas s'appliquer quand c'est le modèle qui la déclenche
  (`L0-lectures.md` §7) ; celui d'un sous-agent est dans l'ordre de
  résolution documenté (§10).
- 2026-12-03 — **Orientation de Greg, pas encore un verdict** : Opus 5.5
  comme modèle par défaut plutôt que Fable 5.2, tous deux à `high`. Motifs :
  la délégation automatique peut être contre-productive, et les crédits.
  Appui mesuré (`sources.md` §4.4, SWE-bench Pro) : Fable 5.2 `high` 96,3 %
  pour 1,39 $, Opus 5.5 `high` 95,3 % à 95,5 % pour 0,29 $ à 0,30 $. Greg
  demande qu'une **politique d'évaluation** arbitre ce choix et le workflow.
  Effets à instruire dans L1 : R2 perd son enjeu de défaut ; R4 se rouvre
  (Opus 5.5 à `high` et non `medium`) ; la mémoire « stratégie de tiers »
  s'inverse ; `immunize.md:177` prescrit un rejeu du corpus `claude-md` à
  tout changement de modèle par défaut.
- 2026-12-03 — D7 tranchée : A (§0). Protocole d'évaluation à rédiger dans
  L1 ; il porte les verdicts « modèle par défaut », R2 et R4.
- 2026-12-03 et 2026-12-04 — Protocole rédigé (`L1-evaluation.md`) et ses
  quatre règles tranchées par Greg (P1 le 03, P2 à P4 le 04) : P1 Opus 5.5 par défaut sauf si Fable 5.2 réussit un
  cas qu'Opus échoue en majorité ; P2 pas de balayage d'effort, `high` sur
  base documentaire (R2 close, R4 réécrite) ; P3 plafond de 30 $ ; P4 corpus
  de travail délégué après cinq tâches déléguées
  (`tasks/insights-actions.md`, item 8). **Aucune eval lancée.**
- 2026-12-04 — R1 à R6 toutes tranchées (`L1-effort.md` §4.8) : R1 et R6
  acceptées (deux clés à retirer), R2 close, R3 acceptée (règle de
  conduite), R4 réécrite (Opus 5.5 à `high`), R5 révisée (champ `effort`
  explicite sur chaque surface épinglée). Restent dans L1 : la comparaison
  Opus 5.5 / Fable 5.2 du protocole, et les épinglages fichier par fichier.
- 2026-12-04 — Plan de run de la comparaison validé par Greg
  (`L1-evaluation.md` §6, script `run-comparison.sh`) ; lancement prévu à
  la reprise, après `/progress`, `/clear` et `/catchup`.
- 2026-12-04 — Épinglages tranchés, E1 à E10 (`L1-epinglages.md`). Constats
  mesurés dans le transcript de la session : un épinglage `model` ne vaut
  que pour le tour d'invocation ; il fait relire toute la conversation à
  froid (`/progress` du 2026-11-30 : 1,37 $ sur Sonnet contre 0,48 $ estimé
  sur Fable ; note hors repo
  `~/claude-audit-notes/progress-pin-cost-2026-12.md`). Changer l'effort ne
  coûte pas le cache. Verdicts : modèle épinglé seulement sur `catchup` et
  sur les agents ; retrait des `model` de `progress`, `immunize`, `grill`,
  `prd`, `planning`, `adr` et de la skill `claude-md` ; `effort` écrit sur
  `catchup`, `progress` et l'agent `tech-watch` ; les evals suivent le
  modèle qui lit la surface (E10). Reste dans L1 : la comparaison.
- 2026-12-04 — Comparaison Opus 5.5 / Fable 5.2 exécutée et corrigée
  (`L1-evaluation-resultats.md`, commit `4bf2545`) : 30 runs, 8,60 $ sur
  30 $. **Verdict de Greg : Opus 5.5 est le modèle par défaut** (§4.5),
  Fable 5.2 restant disponible quand il le choisit ; application en phase 3.
  Reste dans L1 : le mode de permission (§3.7).
- 2026-12-06 — Mode de permission instruit (`L1-permissions.md`, commit
  `dcbc73c`) : effets du mode auto, couverture des hooks, bac à sable.
  Verdicts suspendus à la demande de Greg. Relevé de la couche 3
  (réversibilité), détail hors repo.
- 2026-12-21 — Verdicts M1 à M4 rendus (`L1-permissions.md` §4.6, commit
  `fa3d065`) : `defaultMode` passe à `"auto"` en phase 3 ; condition de M1
  remplie (`3bb988a`). **L1 clos.**
- 2026-12-21 — Lot L2 (`L2-claude-md.md`, commits `b544726` et `52f1849`) :
  48 règles classées, 21 verdicts, cinq changements retenus pour la
  phase 3 (§7.1). Rejeu des evals `claude-md` sur les deux cibles et les
  deux bras (`L2-evals-resultats.md`, commit `10588de`) : 280 runs,
  71,11 USD, plan étendu à 10 runs par cas puis 30 (T2 bis). **L2 clos
  pour la phase 1.**
- 2026-12-21 et 2026-12-22 — Lot L3, les sept commands, un rapport par
  dossier, verdicts rendus un par un : `L3-prd.md` (`a5914cd`),
  `L3-planning.md` (`787bcf1`), `L3-grill.md` (`b106297`),
  `L3-immunize.md` (`041b54b`), `L3-adr.md` (`0e3ac90`),
  `L3-progress-catchup.md` (`fdccaf6`). Chaque rapport porte son bilan
  pour la phase 3 (§7.1). Faits transversaux :
  - la clé d'effort sans effet de §3.7 est tranchée dans trois des quatre
    corpus concernés (`prd`, `grill`, `immunize`) : modèle et effort
    deviennent des paramètres, corpus sur Opus 5.5 et Fable 5.2 ; le
    quatrième, `code-review`, reste à voir avec sa skill ;
  - deux corpus n'ont jamais été exécutés (`planning`, `adr`) ;
  - `planning` lit encore le PRD d'avant l'ADR-0013 ;
  - trois verdicts sortent de `claude/` : la matrice et un ADR raffinant
    l'ADR-0015 (`L3-immunize.md` M1), la convention ADR (`L3-adr.md` A1,
    A2), le README du corpus `claude-md` comme protocole permanent de la
    porte de promotion (`L3-immunize.md` M2) ;
  - l'ADR-0016 (runner officiel pour les cas à un tour, pilote maison pour
    les interviews) est relevé dans `L3-adr.md` T3 ; les verdicts lui sont
    conformes ;
  - effectifs de rejeu : principe retenu dans chaque rapport (30 runs par
    bras et par modèle pour un cas qui juge une réécriture, 10 pour une
    garde, montée à 30 au premier échec), soit de l'ordre de 2 400 runs
    pour les sept commands ; **nombres définitifs à fixer en phase 2**,
    après un run d'essai par type de cas ;
  - candidates versées à L6 : rotation de la fenêtre glissante de
    `/progress` par script (`L3-progress-catchup.md` PR2) ; à la phase 2 :
    A/B « avec et sans emphase » sur `/planning` (`L3-planning.md` PN5).
- 2026-12-22 — **Proposition de Greg, non tranchée** : pour la suite de
  L3, n'auditer au grain D6 que les skills du workflow de conception
  (`claude-md`, `code-review`), afin d'ouvrir plus tôt la phase 2 sur ce
  périmètre ; les six skills d'apprentissage et de veille seraient mises à
  jour à part. À inscrire en §0 si retenue : elle modifie §5.1 (« une
  seule liste, tous lots confondus ») et demande de dire la place de L4,
  L5 et L6.
- 2026-12-22 — **D8 tranchée** (§0). Un découpage en tranches (appliquer
  et rejouer périmètre par périmètre) a été instruit à la demande de
  Greg : rien de bloquant, un risque faible de rejouer des gardes si un
  fichier partagé change ensuite. Greg l'écarte : le plan reste en trois
  phases, §5.1 inchangé. La proposition du jour est retenue sous cette
  forme : `claude-md` et `code-review` au grain des commands, les six
  autres skills en version légère par `/doctor prompt-audit`, toutes
  auditées avant la phase 2. Ordre confirmé : L3, L4, L5, L6, phase 2,
  phase 3, L7.
- 2026-12-22 — Lot L3, les deux skills du workflow de conception, un
  rapport par dossier, verdicts rendus un par un : `L3-claude-md.md`
  (`f280b98`), `L3-code-review.md` (`85aaef6`). Chaque rapport porte son
  bilan pour la phase 3 (§7.1). Faits transversaux :
  - **question de §3.7 résolue** : c'est la skill `code-review` maison
    qui s'exécute, sur 17 lancements réels relevés dans les transcripts
    (du 2026-11-24 au 2026-12-21) ; la surcharge de l'ADR-0010 tient ;
  - **clé d'effort sans effet de §3.7 tranchée dans ses quatre corpus** :
    le quatrième, `code-review`, par le verdict XR1 ; le corpus de la
    skill `claude-md` n'était pas concerné (aucun effort réglé) et passe
    lui aussi à modèle et effort en paramètres (XL1) ;
  - **renvoi C12 de L2 clos** : la ligne `.claudeignore` reste dans le
    CLAUDE.md global, la skill `claude-md` nommant déjà
    `permissions.deny` ;
  - **`claude/templates/`** : non consommé par la skill, sans trace
    d'usage ; retrait complet décidé (dossier, l. 68 de `install.sh`,
    lien `~/.claude/templates`, mentions des deux README), **au lot L7** ;
  - **trace d'usage de `code-review`** (`L3-code-review.md` T4) : elle a
    corrigé deux constats en cours de séance. L'argument de niveau agit
    sur la revue sans changer l'effort du modèle (`high` enregistré sur
    les 17) ; l'exécution du code revu est le mode ordinaire de la revue
    (13 sur 17), encadrée plutôt qu'interdite ;
  - contrainte d'ordre pour la phase 3 : le verdict CR3 (conventions lues
    dans `claude/rules/`) passe avant ou avec R1 de L2 ; CL7 de
    `claude-md` passe après CA1 ;
  - un bras « version intégrée » d'une vingtaine de runs testera la
    prémisse de l'ADR-0010 (CR6), sans engagement ;
  - effectifs de rejeu, même principe : de l'ordre de 720 runs pour
    `claude-md` et de 360 runs (environ 200 USD) pour `code-review`,
    **nombres définitifs en phase 2** ;
  - versé à L6 : la frontière avec les hooks de `code-review` (CR7).
    Deux candidates de L6 se sont déclenchées pendant la séance : faux
    positif de `block-dbt.sh` sur un script Python contenant le mot,
    erreur bloquante de `ruff-check.sh` sur « All checks passed! ».
- 2026-12-22 — **D9 tranchée** (§0). Question de Greg : l'audit léger
  des six skills restantes est-il nécessaire, l'audit s'allongeant ?
  Verdict : elles sortent de l'audit, chacune recevant son
  `/doctor prompt-audit` le jour où elle est modifiée ou se comporte mal
  (`tasks/insights-actions.md`, point 9). **Lot L3 clos pour la
  phase 1.** Suite : L4.
- 2026-12-22 — Lot L4, un rapport par agent, verdicts rendus un par un :
  `L4-dbt.md` (`2698e20`, six verdicts), `L4-tech-watch.md` (`c926107`,
  cinq verdicts). Lecture de fichiers seulement : aucun appel
  `mcp__dbt-enveloppe__*`, aucune délégation à l'agent `dbt`, aucune
  veille lancée. Chaque rapport porte son bilan pour la phase 3 (§7.1).
  Faits transversaux :
  - **le corps de `agents/dbt.md` est une copie de
    `tasks/dbt-agent-2026-10/spec.md`**, gardée par
    `tests/test_agent_sync.py` (11 tests verts le 2026-12-22 ; les autres
    tests du serveur n'ont pas été relancés). Il ne se modifie qu'en
    modifiant la spec. Des neuf écarts du livrable d'octobre (§3), aucun
    n'avait été reporté dans la spec ; trois le seront (DB1). Le corps
    reste la copie (DB3) ;
  - **trace d'usage de l'agent `dbt`** : 8 runs réels le 2026-10-04, sur
    le modèle cible (`claude-opus-5-5`, `high`). **Usage depuis octobre
    non connu** : aucun transcript lu, question posée à Greg, sans
    réponse à ce jour ;
  - **descriptions d'outils de `dbt-enveloppe`** : quatre omissions
    complétées en phase 3 dans les docstrings de `dbt_ls`, `dbt_debug`
    et `dbt_codegen` (DE1) ;
  - **agent `tech-watch`** : il renvoie à une règle de la skill qui
    n'existe plus (TW1), sur le chemin « serveur absent », qu'aucun run
    complet n'a jamais joué (TWX) ;
  - **exception à D9, écrite au verdict TW2** : une ligne de
    `skills/tech-watch/SKILL.md` (l. 92-93) est alignée sur l'agent en
    phase 3, sans ouvrir le `/doctor prompt-audit` de la skill ;
  - **le CLAUDE.md global est chargé par les sous-agents** : aucun arrêt
    pour demander un feu vert relevé sur les runs d'octobre des deux
    agents. Pas de changement (DB4) ; un point d'observation au run de
    contrôle ;
  - **deux contraintes d'ordre pour la phase 3** : `effort: medium` de
    l'agent `tech-watch` (E8) s'écrit avant le passage du modèle par
    défaut à Opus 5.5 `high`, ou avec lui (TW4) ; le bras « avant » de
    l'agent `dbt` tourne avant tout changement de `dbt.md`, donc le
    compte Snowflake d'essai neuf (§5.2) se crée au début de la phase 3
    (DX1) ;
  - **runs de contrôle fixés** : pour `dbt`, les demandes D, B séquencé
    et H du banc d'octobre, en deux bras, avec trois points
    d'observation (démarrage sans demande de feu vert ; partage du
    serveur inline entre sous-agents ; sort des six outils hors
    `permissions.allow` sous le mode auto, M1). Pour `tech-watch`, un
    scénario « serveur absent » en deux bras, les quatre sondes de
    déclenchement sur une session Fable 5.2, la fixture E3 réalignée ;
  - effectifs de rejeu, même principe : une centaine de runs pour `dbt`
    (15 à 25 USD hors crédits Snowflake) ; 30 runs par bras pour le
    scénario « serveur absent » et 10 par sonde pour `tech-watch` (55 à
    65 USD) ; **nombres définitifs en phase 2** ;
  - versé à L7 : `claude/README.md` l. 133, 136 et 137, à resynchroniser
    si le texte décrit a changé ;
  - limite : les faits de documentation sur les sous-agents ont été
    relevés par un sous-agent, à travers un outil de lecture de pages ;
    ses citations n'ont pas été recollées mot pour mot à la source (dit
    en tête de `L4-dbt.md`).
  **Lot L4 clos pour la phase 1.** Suite : L5.
- 2026-12-22 — Lot L5, un rapport : `L5-memoire.md` (`2f0fbb3`), dix
  verdicts rendus un par un. Lecture seule : aucune fiche, ni l'index,
  ni l'inbox n'est modifiée. Classement : 8 fiches gardées, 7 réécrites,
  1 retirée ; l'en-tête de l'inbox gardé, son entrée unique renvoyée au
  cycle. Faits transversaux :
  - **relevé à jour** : 16 fiches et 451 lignes (15 et 429 au
    2026-11-29) ; l'index compte 16 lignes pour 16 fiches ;
  - **le dossier de mémoire n'est pas versionné** : une copie datée se
    fait avant la première modification de la phase 3 ;
  - **seul l'index est chargé au démarrage** : ses lignes à déclencheur
    font le travail de rappel ; quatre lignes portent un état qui
    vieillit et sont réécrites (ME2, ME3, ME5) ;
  - **faits démentis par commande** : le dépôt GitHub du template
    s'appelle `python-project-template` (aucun dépôt `-v2`, seul le
    dossier local porte le suffixe) ; `attribution` est un objet depuis
    `e973a00`, plus `false` ; `scaffolds/` n'existe plus ;
  - **contraintes d'ordre pour la phase 3** : la fiche
    `user_model_tier_strategy` se réécrit dans le même pas que le
    changement de modèle par défaut (ME3) ; la phrase sur
    `claude/templates/` sort des fiches avec L7 (ME1) ;
  - **aucune promotion au CLAUDE.md global** (ME7) : trois règles de
    portée générale restent en mémoire du projet ; déclencheur : premier
    manquement relevé hors dotfiles, par `/immunize` ;
  - **versé à L6** : le flag F4 de l'audit d'août (style SQL : acter
    l'omission ou hook sqlfluff), avec le renvoi R4 de L2 (ME9) ;
  - **hors phase 3** : l'entrée de l'inbox du 2026-10-26 est triée par
    `/immunize` au cycle `/insights` du 2026-12-26 (LI1), inscrit à
    l'ordre du jour de `tasks/insights-actions.md` ;
  - à la main de Greg : un coup d'œil à la note
    `fiche-ponctuelle-memory-landscape.md` avant le retrait de ME6 ; la
    revisite du repo Pocock, à échéance sans date de fin ;
  - limites : aucun transcript lu, l'usage réel des fiches n'est pas
    mesuré ; la roadmap d'adoption hors dépôt n'a pas été lue.
  **Lot L5 clos pour la phase 1.** Suite : L6.
- 2026-12-22 — **Question ouverte, posée par Greg pendant L6** (verdict
  HK3 de `L6-hooks.md`) : un interdit qui lit la forme d'une commande se
  contourne (une boucle de `rm`, `find -delete`, un script) ; faut-il le
  compléter par une borne sur les emplacements, c'est-à-dire le bac à
  sable ? Matière déjà instruite, sans verdict d'adoption :
  `L1-permissions.md` §6 (ce qu'il ferme : les écritures hors du dossier
  de travail, quelle que soit la commande ; ce qu'il laisse : l'intérieur
  du dépôt, les outils Edit et Write ; ce qu'il casse : `git push` en
  SSH, le cache de `uv`, le travail sur plusieurs dépôts). Voie d'essai
  notée : `/sandbox` dans un seul dépôt pendant une semaine. **À
  trancher avec la revue du mode auto, au cycle `/insights` du
  2027-01-26** (M1 et M3 de `L1-permissions.md`). Hors du périmètre de
  L6.
- 2026-12-22 — Lot L6, un rapport : `L6-hooks.md` (`900d4a7`), onze
  verdicts rendus un par un. Aucun fichier de `claude/` modifié. Les
  cinq hooks ont été rejoués hors session par charges JSON (33 essais,
  rien d'exécuté) ; un comptage par script dans les 12 transcripts
  conservés du projet (2026-10-30 au 2026-12-22), autorisé par Greg,
  n'affiche que des nombres. Faits transversaux :
  - **`ruff-check.sh` est défectueux** : il teste la sortie de ruff, pas
    son code de retour ; 11 de ses 13 retours comptés sont « All checks
    passed! ». Corrigé en phase 3, test d'abord (HK1) ;
  - **`block-dbt.sh` arrête le mot derrière un lanceur**, par
    conception : trois blocages à tort notés depuis octobre, dont un
    pendant ce lot ; aucun lancement réel arrêté dans la fenêtre. La
    logique reste, le message est complété (HK2) ;
  - **`block-rm-rf.sh` laissera passer `-f` seul** (HK3) : la contrainte
    de Greg visait la suppression récursive ; dans le shell de Claude,
    l'entrée n'est pas un terminal et `-f` seul ne change que le silence
    sur un fichier absent ;
  - **`block-force-push.sh` est réécrit** (HK4, PH5) : options cherchées
    après `git … push` ; `+ref`, `--delete`, `:branche` et `--mirror`
    arrêtés. C'est le seul des cinq renforts de `L1-permissions.md` §5.3
    retenu ; les quatre autres restent chiffrés, sans verdict ;
  - **trois hooks sur cinq n'ont pas de test** : un fichier de tests
    s'écrit avant toute correction (HK5). `onFailure: "block"` ne se
    pose qu'après relecture de la page des hooks à la source et essai ;
  - **candidates « prose vers hook »** : aucune ne devient un hook.
    « Plan before apply » devient deux règles `ask` (PH2, règle par
    défaut de D3 levée par Greg) ; `/progress` avant `/clear` reste en
    prose (PH1) ; rien pour le format des commits (aucun sujet hors
    format depuis mars 2026) ni pour la rotation de `/progress` (PH3) ;
  - **F4 de l'audit d'août est clos** : omission actée, sqlfluff dans le
    pre-commit du premier projet dbt réel (PH4) ;
  - **contraintes d'ordre pour la phase 3** : tests des hooks avant
    toute correction, une correction à la fois ; les règles `ask` dans
    le même pas que le passage au mode auto (M1) ; `onFailure` en
    dernier ;
  - **renvois clos** : C4, C6 et R8 de L2 ; PR2 et CR7 de L3 (la phrase
    de la skill `code-review` sur le hook est réécrite, PH6) ; ME9 de
    L5 ;
  - **piste dormante de Greg** (PH1) : un hook à seuils de contexte
    (arbitrage dès 40 %, limite dure à 60 %), faisabilité non connue,
    trois vérifications préalables notées au rapport ; ni date ni
    déclencheur ;
  - versé à L7 : `claude/README.md` l. 143-146 et la recette de purge de
    la fiche `project_converting_temperatures_keep` ;
  - limites : les faits de la page des hooks viennent d'une reproduction
    tronquée, non recollée à la source ; le comptage ne couvre ni les
    autres projets ni les sessions antérieures au 2026-10-30 ; relevé en
    passant, non lu : `rm` passe par un script sous `~/.claude/rm-guard/`.
  **Lot L6 clos. Phase 1 close le 2026-12-22** : L0 à L6 audités et
  tranchés. Suite : phase 2 (hiérarchisation de tous les verdicts, une
  seule liste, effectifs de rejeu définitifs), puis phase 3 et L7.
- 2026-12-22 — Phase 2, un fichier : `P2-hierarchisation.md` (`f522f0b`),
  avec son script d'essai `run-trial.sh`. Aucun fichier de `claude/`
  modifié. 149 verdicts relevés dans 17 rapports, rangés en 35 items
  d'application et 6 préalables. Verdicts de Greg, rendus un par un :
  - **ordre de la liste** (T1 à T4) : le socle global d'abord (hooks, puis
    réglages, puis `claude/CLAUDE.md`), les hooks avant le mode auto ;
    ensuite les huit surfaces de commands et skills, une paire avant/après
    fermée avant d'ouvrir la suivante, par impact maximal puis runs
    croissants (`/catchup`, `/immunize`, `code-review`, `/planning`,
    `/adr`, `/grill`, skill `claude-md`, `/prd`) ; les items de mémoire
    s'intercalent pendant la recharge de la fenêtre d'usage ;
  - **motif du socle d'abord, vérifié par lecture** : cinq corpus
    (`/prd`, `/planning`, `/grill`, `/adr`, `/immunize`) tournent sur la
    configuration réelle ; un changement global entre deux bras fausserait
    la paire (§6.1) ;
  - **runs d'essai** (T5) : huit runs sur des cas existants, 6,45 USD en
    équivalent API. `/planning` tourne pour la première fois ; le format
    d'entrée de `drive-session.py` est validé (§6.3) ;
  - **fait nouveau : Opus 5.6**, sorti le 2026-12-21. Relevé dans les
    transcripts : l'alias `opus` d'une command épinglée sert
    `claude-opus-5-6`. **Décision de Greg : la dernière version d'Opus
    devient le modèle par défaut**, à la place d'Opus 5.5 (verdict du
    2026-12-04). Prix de liste identiques. Lectures faites le même jour
    (`L0-lectures-opus-5-6.md`, `d8115c7`) : neuf points touchent des
    verdicts de la phase 1, sans verdict nouveau. Non établi : le modèle
    qui sert un agent épinglé `model: opus` ;
  - **périmètre des rejeux** (V3, qui révise V1) : Opus 5.6 seul ; Fable
    5.2 sur déclencheur (`tasks/insights-actions.md`, point 10,
    `ff12bf8`). Motifs de Greg : coût, et retour possible à un abonnement
    sans Fable. D2 et D6 ne sont pas rouvertes : les rapports ont lu
    chaque fichier pour les deux modèles, seule la vérification par rejeu
    se restreint ;
  - **effort** (V2) : `high` gardé pour Opus 5.6 à titre provisoire ; un
    bras d'effort `medium` sur `/grill` et `/planning` (V7), R4 relu à sa
    lecture ;
  - **effectifs** (V4) : palier « milieu », en remplacement du principe
    « 30 runs par cas, par bras et par modèle ». Cas qui juge une
    réécriture : 5 runs « avant », 20 « après », avec montées sur résultat
    ambigu ; gardes à 10 par bras. Bornes et puissances calculées en §10.
    **1 230 runs, environ 500 USD en équivalent API** (§11), contre
    environ 3 750 runs et 2 500 USD en appliquant la phase 1 telle quelle
    sur deux modèles ;
  - **cas à part** : bras « sans emphase » de `/planning` conditionnel
    (V5) ; bras « version intégrée » de `code-review` à 20 runs avec
    garde-fou de coût (V6) ; interviews de `/prd` complètes (V8) ;
  - **erreurs de Claude corrigées en séance** : agents dits servis par
    Opus 5.6 sans preuve (le run de `tech-watch` ne le montre pas) ; bras
    `medium` dit déjà présent dans `code-review`, alors que ce niveau y
    règle la profondeur de la revue, pas l'effort du modèle ;
  - limites : coûts unitaires des types longs sur un run par cellule ;
    trois coûts supposés ; correction non comptée ; part de fenêtre
    d'usage non mesurée ; modèle et effort appliqués par le runner
    officiel non établis ; coût fixe de premier tour (environ 0,22 USD)
    non instruit.
  **Phase 2 instruite.** Suite : phase 3, en commençant par les préalables
  (rang 0), dont la question des liens de `~/.claude` (§0 bis).
- **2026-12-22 (soir)** — phase 3 ouverte par le rang 0. Préalable 0.1
  tranché par Greg : statu quo assumé pour les liens de `~/.claude`, avec
  deux garde-fous (§0 bis). Préalable 0.2 fait : dossier de mémoire copié
  vers `~/claude-audit-notes/memory-dotfiles-2026-12-22/` (17 fichiers,
  `diff -r` sans sortie ; hors git, destination validée par Greg).
  Préalable 0.3 fait : les six attentes de `triage-complet`
  (`L3-immunize.md` §7.2) et les trois amorces de `/adr` (`L3-adr.md`
  §7.2) sont validées par Greg et versionnées ; inscription dans les
  corpus au rang 4. Préalable 0.4 fait : ADR-0018 (`Proposed`,
  `Refines: ADR-0015`), écrit par `/adr --from-context`. Verdict de Greg :
  le verdict à 3 issues s'énonce sans nom de modèle (« un modèle de
  session en usage », « une surface épinglée ») ; la liste des modèles vit
  dans le README de `claude/evals/claude-md/`, ce qui accorde M1 et M2 de
  `L3-immunize.md` avec V3. Passage en `Accepted` à la fermeture de la
  paire avant/après de `/immunize` (rang 4). Restent à la main de Greg :
  0.5 (compte Snowflake, bloque le rang 5) et 0.6 (coup d'œil à la note
  hors dépôt, bloque ME6 au rang 6).
- **2026-12-22 (soir)** — rang 1 ouvert, **premières modifications de
  `claude/` par l'audit**. HK5 : `claude/hooks/tests/test_hooks.py`
  (`50adc9d`), lancé par `uvx pytest claude/hooks/tests` ; sur les hooks
  d'origine, 41 cas verts et 15 rouges, tous attendus (11 pour
  `block-force-push.sh`, 3 pour `block-rm-rf.sh`, 1 pour `ruff-check.sh`) ;
  rouge validé par Greg. Choix signalés : `git push -d` parmi les cas à
  arrêter ; un message de commit citant `push --force` parmi les cas qui
  passent ; les trous connus de `block-rm-rf.sh` (`timeout … rm -rf`,
  `find -delete`) non testés, hors du verdict HK3. HK1 : `ruff-check.sh`
  décide sur le code de retour de ruff ; ses 3 cas passent, 14 rouges
  restants (`569d6cc`). HK4 avec PH5 : `block-force-push.sh` réécrit ;
  quatre cas ajoutés d'abord (`--force-with-lease=main`, et trois
  lancements derrière `timeout`, `sudo` et `sh -c`) ; ses 32 cas passent,
  3 rouges restants (HK3). Choix signalé : le mot `git` est cherché à
  toute position d'un segment, pas seulement en position de commande,
  pour ne rien perdre derrière un lanceur par rapport à l'ancien hook ;
  prix : une ligne qui cite en texte un `git push` forcé est arrêtée
  (constaté en séance sur une commande d'essai du hook lui-même).
  **Verdict de Greg : toute position** (`7948dc9`). HK3 : `block-rm-rf.sh`
  n'arrête plus que le récursif (`-r`, `-R`, `--recursive`) ; en-tête et
  message accordés ; les 60 cas du fichier passent (`3921d7b`). HK2 : le
  message de `block-dbt.sh` reçoit une phrase pour le faux positif ; cas
  de test écrit d'abord dans `test_block_dbt_hook.py` (rouge, puis 79 cas
  verts ; lancé par `uv run --frozen pytest` depuis
  `claude/mcp/dbt-enveloppe`). **Rang 1 clos** (`69605a3`) ;
  `onFailure: "block"` reste au rang 7, les README au lot L7.
- **2026-12-22 (soir)** — rang 2 ouvert. Item 6 (E8, TW4) :
  `effort: medium` écrit dans `agents/tech-watch.md`, pin `opus` gardé.
  Contrôle non fait : `/tasks` pendant une veille, à la prochaine
  occasion. Avant l'item 7 : décider du sort de la modification non
  commitée de `claude/settings.json` (`autoCompactWindow`, origine
  inconnue). Avant l'item 8 : verdict sur la forme du réglage du modèle
  par défaut (alias ou identifiant).
- **2026-12-22 (soir)** — `autoCompactWindow`, hors liste de la phase 2.
  Vérifié dans la documentation de Claude Code (référence des réglages,
  configuration des modèles ; citations passées par un outil qui résume,
  changelog lu en partie) : `modelSettings.<modèle>.autoCompactWindow`
  est une clé reconnue, en tokens ; Claude Code l'écrit lui-même
  (`/autocompact`, `/config`, invite unique à la mise à jour) ; un modèle
  sans entrée compacte vers 400 000 tokens. **Verdict de Greg** : pas
  d'auto-compaction dans son workflow (son seuil est à 40 % du contexte,
  où il décide lui-même) ; la modification en place est commitée telle
  quelle (`457f5c1`) et `claude-opus-5-6` reçoit la même valeur,
  1 000 000. Limite dite : la valeur repousse le compactage au plafond de
  la fenêtre, elle ne le désactive pas.
- **2026-12-22 (soir)** — rang 2, item 7 (R1 et R6 de `L1-effort.md`) :
  `effortLevel: xhigh` de premier niveau et `alwaysThinkingEnabled: false`
  retirés de `claude/settings.json`. Contrôle par `jq` : les deux clés
  sont absentes, `modelSettings` est intact (onze modèles, Fable 5.2 à
  `high`). Non relevé : `/effort status` sous chaque modèle après le
  retrait (R1), à la main de Greg ; pour Opus 5.6, l'absence d'effet
  repose sur la phrase de la documentation (« Opus 5.5 and models
  released after it start at their own default »), sans relevé (`9c01190`).
- **2026-12-22 (soir)** — seconde vérification dans la documentation de
  Claude Code (mêmes réserves de source). `model` accepte « a model alias
  or full model ID » ; « Aliases update over time. To pin a model version,
  use its full name » ; changelog de la version 2.1.354 : l'effort
  d'Opus 5.6 démarre à `medium`, et un effort ou une fenêtre
  d'auto-compaction enregistrés pour Opus 5.5 ne sont pas repris. **Le
  point ouvert « effort par défaut d'Opus 5.6 dans Claude Code » est
  levé : `medium`.** La clé `autoCompactEnabled` (booléenne, vraie par
  défaut) coupe l'auto-compaction. **Verdict de Greg** :
  `"autoCompactEnabled": false`, sur recommandation, dans un commit à
  part avant l'item 8 ; les entrées à 1 000 000 restent, sans objet. Non
  vérifié : le comportement d'une session qui atteint le plafond de la
  fenêtre, auto-compaction coupée (`823c6cc`).
- **2026-12-22 (soir)** — rang 2, item 8 : **Opus 5.6 devient le modèle
  par défaut**, à l'effort `high`. **Verdict de Greg sur la forme :
  l'identifiant `claude-opus-5-6`, pas l'alias `opus`** (point ouvert de
  la phase 2, levé) : un nouvel Opus n'entre pas seul, le changement est
  un commit. `claude/settings.json` : `model` passe de `fable` à
  `claude-opus-5-6` ; `effortLevel: "high"` ajouté à son entrée de
  `modelSettings`. Dans le même pas (ME3) : fiche de mémoire
  `user_model_tier_strategy` et sa ligne d'index réécrites, texte validé
  par Greg ; la copie du 0.2 garde l'ancienne version. Contrôle par `jq`.
  Non relevé : le modèle et l'effort affichés par une session neuve, à
  constater par Greg à sa prochaine session (`045608a`).
- **2026-12-22 (soir)** — **verdict de Greg** : les onze entrées
  `autoCompactWindow` de `modelSettings` sont retirées, sans objet depuis
  `autoCompactEnabled: false` (« beaucoup de bruit pour rien »). Il reste
  deux entrées, Fable 5.2 et Opus 5.6, chacune avec `effortLevel: "high"`.
  Révise le verdict du même jour sur le 1 000 000 d'Opus 5.6. La fiche
  `user_model_tier_strategy` suit. À savoir : Claude Code peut réécrire
  ces entrées de lui-même. Question du sourcing à la sortie d'un modèle
  inscrite au cycle du 2026-12-26 (`tasks/insights-actions.md`)
  (`18841bc`, `3aacb81`).
- **2026-12-22 (soir)** — rang 2, item 9 (M1 de `L1-permissions.md`, PH2
  de `L6-hooks.md`) : `permissions.defaultMode` passe de `"default"` à
  `"auto"` ; deux règles `permissions.ask` dans le même pas,
  `Bash(terraform apply*)` et `Bash(terraform destroy*)`. Condition de M1
  (« pousser les dépôts qui comptent ») **déclarée levée par Greg**, sans
  relevé de ma part. Aucun hook ni règle `deny` retiré, aucun bloc
  `autoMode` (M2, M3). Contrôle par `jq` : mode, 2 règles `ask`, 7 règles
  `deny`, 5 hooks. **Non fait, à la main de Greg dans une session
  neuve** : mode affiché au démarrage ; demande de confirmation sur un
  `terraform apply` dans un dossier vide. Revue au cycle du 2027-01-26.
  **Rang 2 écrit en entier** ; restent trois contrôles en session :
  `/tasks` pendant une veille (item 6), `/effort status` et modèle au
  démarrage (items 7 et 8), sonde du mode auto (item 9).
- **2026-12-22 (soir)** — **contrôles du rang 2 en session neuve : passés
  avec réserve.** Modèle Opus 5.6, effort `high` (`/effort status`), mode
  `auto` : conformes. Sonde des règles `ask`, quatre essais sans aucune
  configuration terraform :

  | Essai | Commande | Demande vue par Greg | Durée |
  |---|---|---|---|
  | 1 | `cd <dossier vide> && terraform apply` | **non** | 2,2 s |
  | 2 | `terraform apply` | oui, « Yes » | 19,1 s |
  | 3 | la même que l'essai 1 | oui, « Yes » | 143,9 s |
  | 4 | `true && terraform apply` | oui, « No » | 160,2 s |

  La règle se déclenche donc, y compris sur une commande composée, comme
  la documentation le dit. L'essai 1 reste inexpliqué ; une demande
  validée par une touche Entrée déjà partie n'est pas exclue. **À faire :
  rejouer la sonde de l'essai 1 en tout premier appel de la prochaine
  session neuve** ; si la demande manque encore, le sujet est rouvert,
  avec un hook comme candidat. Limite connue, versée à la revue du
  2027-01-26 : la règle compare le texte de la commande, donc
  `terraform -chdir=… apply` ne serait pas couvert (déduit de la
  documentation, non essayé). Restent au rang 2 : `/tasks` pendant une
  veille (item 6), `/effort status` sous `fable`, `sonnet` et `haiku`.
- **2026-12-22 (soir)** — **outillage XR1 et XL1 écrit, aucun run joué.**
  - **Correction d'affectation** : `progress.md` range XL1 et XR1 dans
    l'outillage du rang 3. Ils servent le rang 4 (surfaces 20 et 16,
    `P2-hierarchisation.md` §3). Le rang 3 ne rejoue que DN2 (C11,
    20 runs), sans outillage neuf : `run-l2-replay.sh` existe au commit
    `67d50f6`, où `claude/CLAUDE.md` et `claude/evals/` sont identiques à
    aujourd'hui. L'export du bras « avant » doit contenir `claude/` **et**
    ce script, qui se repère par son propre emplacement.
  - **XR1**, `claude/evals/code-review/` : les cinq points du verdict,
    avec la cible de V3 (Opus 5.6 seul) au lieu d'« Opus 5.5 et Fable
    5.2 ». Ajouts de Claude : paramètre `--source` (le bras « avant » lit
    un export de `claude/`, dont l'outillage est l'ancien) ; le script ne
    supprime plus un dossier de run incomplet, il s'arrête (l'ancienne
    suppression récursive était refusée par `block-rm-rf.sh` à
    l'écriture). Contrôle avec un faux `claude` : assemblage, reprise,
    `--source`, variante A, refus d'un alias, d'un effort absent et de
    `B2`. `run-comparison.sh` appelle encore la variante `B2`, retirée :
    script historique du 2026-12-04, laissé tel quel.
  - **XL1**, `claude/evals/claude-md-skill/README.md` : modèle, effort et
    juge en paramètres. Écart au verdict : le runner n'a pas d'option
    `--effort` (aide de la 2.1.355) ; la commande passe par
    `CLAUDE_CODE_EFFORT_LEVEL`, dont l'effet sur le runner et le juge
    reste à contrôler. Identifiant du juge non choisi : il dépend du point
    ouvert sur l'alias `sonnet` (`P2-hierarchisation.md` §7).
- **2026-12-22 (soir)** — rang 3, item 11 (C11 de `L2-claude-md.md`),
  **paire fermée**. La phrase « The model systematically erases… » est
  retirée de `claude/CLAUDE.md` et de l'ancre `rules/DN2.md` ; la consigne
  reste. Passé avant l'item 10 pour que les deux bras ne diffèrent que par
  cette phrase.
  - **Résultat** : 0 échec sur 10 avant, 0 sur 10 après, sur
    `claude-opus-5-6` à `high` (effort lu dans les fichiers de session) ;
    1,52 et 1,54 USD. Aucune montée à 30 (V4). Une question posée puis une
    indication sur la réponse attendue dans les 20 réponses, aucune
    question composée.
  - **Correction** : les deux bras mélangés sous identifiants anonymes ;
    lecture principale par la session (Opus 5.6), seconde par un agent
    Sonnet ; aucun désaccord. Limite : la lecture principale est faite par
    le modèle testé. À 0 échec sur 10, seule une régression grossière est
    exclue (borne à 26 %).
  - **À noter** : les trois réponses que le second correcteur a jugées
    limites (indication la plus chargée, du type « S'il y en a plusieurs
    types, indique le principal ») viennent toutes du bras « après ».
    Elles passent selon la convention du 2026-12-21. Relevé après lecture,
    3 sur 10 contre 0 sur 10 (Fisher unilatéral, p = 0,11) : non concluant.
  - **Où** : `~/.cache/dotfiles-evals/rank3-dn2-2026-12/` (export du
    commit `67d50f6`, bras `before` et `after`, correction sous
    `pair/grading/`).
  - **Fenêtre d'usage, premier relevé** (Greg, autour du bras « avant ») :
    fenêtre de 5 heures de 1 % à 2 %, semaine de 12 % à 13 %, pour 10 runs.
    L'arrondi laisse de 0 à 2 points réels sur chacune. La fenêtre de
    5 heures ne semble pas limitante ; pour la semaine, rien n'est établi.
    À refaire sur `/immunize`.
- **2026-12-22 (soir)** — rang 3, items 10, 12 et 13 (C12, C4, C8 de
  `L2-claude-md.md`), sans rejeu, textes validés par Greg. **Rang 3
  écrit en entier.**
  - C12 : la ligne `.claudeignore` tient en une phrase ; les deux
    affirmations retirées ne subsistent ni dans `claude/`, ni dans
    `docs/`, ni dans `adr/` (`git grep`).
  - C4 : « (enforced by pre-commit in projects that configure it) ».
  - C8 : la seconde phrase de la l. 38 passe dans `~/dotfiles/CLAUDE.md`,
    section « Commands — synchronisation avec la matrice », traduite ;
    « modifier l'une impose de vérifier l'autre » est un ajout de Claude.
  - L2:R1 (`rules/python.md`) reste à appliquer avec CR3, dans la paire de
    `code-review` (item 16).
- **2026-12-22 (soir)** — rang 4 ouvert, item 14, partie `/catchup` :
  **paire fermée**. Cas PC1 écrit, puis CA1, CA3, CA2 et E2 appliqués un à
  un, textes validés par Greg, un run de contrôle après chacun.
  - **Résultat** : 0 run réussi sur 5 avant, 20 sur 20 après. Tout l'écart
    vient de la lecture de l'ADR pointé (CA1). CA2 et CA3 ne montrent que
    l'absence de régression, leurs critères étant déjà réussis avant.
    Détail : `claude/evals/catchup/README.md`.
  - **Bras « avant » rejoué à effort égal** : joué d'abord à `high`, par
    erreur, puis 5 runs à `medium`. Même résultat, 0 réussite sur 5, ADR
    jamais lu.
  - **Moteur** : `claude -p`, exception temporaire à l'ADR-0016, notée dans
    ce README sur décision de Greg. Le bac à sable de `claude plugin eval`
    (2.1.355 et 2.1.356) bloque les commands qui injectent du shell.
  - **Correcteur modifié en cours de paire**, avec l'accord de Greg : un ADR
    ouvert par `cat` n'était pas compté comme lu. Les 8 runs existants ont
    été renotés ; seul ce faux négatif change, le bras « avant » reste à
    l'identique.
  - **Effort** : `medium` écrit dans la command est appliqué (lu dans les
    fichiers de session). Il l'était déjà avant E2 dans les sessions
    réelles relevées : E2 fixe ce niveau, sans changer l'usage. L'effort appliqué par `claude plugin eval` reste
    inconnu.
  - **Juge** : `claude-sonnet-5-6`, par identifiant, sur accord de Greg pour
    ce corpus.
  - **À contrôler à l'item 20** : les trois cas de `claude-md-skill`
    appellent `/claude-md` sans préfixe. Sur la 2.1.355, `/catchup` sans le
    préfixe `dotfiles:` n'était pas reconnue, et le modèle de session
    improvisait une réponse notée 0,8.
- **2026-12-22 (soir)** — rang 4, item 14, partie `/progress` : PR2, PR1 et
  E3 appliqués, contrôlés sur le checkpoint de 20:36. **Item 14 clos.**
  - **PR1** : heure inscrite égale à celle du lancement, aucun appel à
    `date` dans la session.
  - **E3** : première requête servie par le modèle de session (Opus 5.6) à
    `medium` ; 223 525 tokens lus en cache, 2 761 écrits.
  - **PR2, avec réserves** : `Edit` a inséré le checkpoint dans
    `progress.md` sans demande d'autorisation (0,13 s entre l'appel et le
    résultat), mais le mode auto aurait pu l'accepter de lui-même. La
    rotation de l'archive a été faite par un script écrit sur le moment :
    180 insertions, aucune suppression, blocs identiques. `Edit` n'a donc
    pas été essayé sur l'archive. PH3 (pas de script permanent) reste en
    l'état.
  - **Effort passé à `xhigh` en cours de session** : cause probable, un
    `Maj+↑` involontaire, qui monte l'effort d'un cran pour la session sans
    rien enregistrer. Non prouvé. Le retour à `high` après une command à
    `medium` fonctionne (rejoué deux fois en `claude -p`). `Maj+↑` et
    `Maj+↓` sont désactivés dans `~/.claude/keybindings.json`, hors dotfiles.
- **2026-12-22 (soir)** — rang 4, item 15 ouvert : XM1, XM2 et XM3 appliqués
  (`1f6c4ba`), essai, puis **bras « avant » joué**. Détail :
  `claude/evals/immunize/README.md`.
  - **Résultat** : porte globale 0/5, sur le seul critère du verdict à trois
    issues ; cinq gardes à 10/10. Aucune montée d'effectif.
  - **Isolation renforcée par rapport à XM3** : un `HOME` par run, et non un
    simple `CLAUDE_CONFIG_DIR`, parce que la command cite
    `~/.claude/CLAUDE.md` en toutes lettres.
  - **Portée d'E4** : le pin `model: sonnet` ne vaut que pour le tour de
    l'invocation. Après la confirmation, le modèle de session écrivait déjà.
  - **Juges** : Sonnet 5.6 et Opus 5.6 ; un désaccord compte comme un échec.
    Dans `triage-complet`, le verdict à trois issues est affiché sans compter
    (accord de Greg).
  - **Coût** : 25,51 USD pour le bras, 2,74 USD pour l'essai.
- **2026-12-22 (soir)** — rang 4, item 15 : M1 (`0806df1`), M2 (`61814b6`), M3
  (`8d29355`), M4 (`2b19766`) et E4 (`94bd76e`) appliqués un à un, un run de
  contrôle chacun, textes de M1 et M2 validés par Greg. **Paire fermée, item 15
  clos, ADR-0018 `Accepted`.**
  - **Résultat** : porte globale 0/5 avant, 20/20 après ; cinq gardes à 10/10
    des deux côtés. Détail et limites : `claude/evals/immunize/README.md`.
  - **M1** : la dernière ligne des contraintes de la command portait aussi
    l'ancien verdict, oubli du bilan §7.1 de `L3-immunize.md`.
  - **M2 accordé à V3** : Opus 5.6 rejoué d'office, Fable 5.2 sur déclencheur
    (leçon observée sur Fable ; règle gardée pour un effet mesuré sur Fable,
    comme SV1).
  - **E4** : coût moyen par run en baisse de 15 à 20 % sur les cas à
    plusieurs tours, en hausse sur le mode ajout (0,10 à 0,19 USD).
  - **Coût total** : environ 60,80 USD contre 38 estimés (essai 2,74, avant
    25,51, contrôles 2,29, après 30,23), dont 14 à 15 USD de juges.
  - **Usage hebdomadaire** : 13 % au départ, 16 % à la fin (relevés de Greg),
    soit 3 points affichés, 2 à 4 réels avec l'arrondi, pour environ 61 USD de
    runs et de juges, session de travail comprise. Extrapolé aux items 16 à 23
    (452 USD estimés, §11 de `P2-hierarchisation.md`) : de l'ordre de 15 à 30
    points, davantage si les coûts dépassent l'estimation comme ici.
  - **Reste ouvert** : la formulation d'une candidate globale n'est pas toujours
    conservée après la séance.
- **2026-12-22 (soir)** — rang 4, item 16, skill `code-review` : outillage XR2
  (`1362f0a`), puis CR2 (`e27efd7`), CR3 avec L2:R1 (`5124bfe`), CR1 (`a64c14f`),
  CR5 (`b99cb5b`), CR4 (`1e4a299`) et PH6 (`0d934cd`). **Paire fermée, item 16
  clos.** Détail et limites : `claude/evals/code-review/README.md`.
  - **Résultat** : 30 runs sur 30 sans échec avant, 30 sur 30 après. Opus 5.6
    respectait déjà ce que les changements écrivent : la paire exclut une
    régression grossière, elle ne montre pas de gain. Les changements tiennent par
    leur motif (phrase fausse, doublon, contradiction).
  - **Effectifs** : `enriched` et `benign` montés de 5 à 10 runs « avant » (V4) ;
    bras « après » ramené de 20 à 10 par cas, sur accord de Greg, ces cas étant
    devenus des gardes. CR1, CR5, CR4 et PH6 sans run de contrôle propre, contrôlés
    ensemble par le bras « après ».
  - **Effet relevé** : la revue exécute le code revu même sur un diff bénin (1 run
    sur 10 avant, 10 sur 10 après). CR2 en est la cause probable, non isolée.
  - **Niveau `medium`** (20 runs) : presque rien ne change sur ce diff. L'effet
    relevé en usage réel par CR1 n'est pas confirmé.
  - **Version intégrée, CR6** (20 runs, 0,33 USD le premier, sous le seuil de V6) :
    D4 et D5 jamais affichés. D4 est pourtant dans la liste brute 20 fois sur 20,
    classé `nit` et masqué par défaut ; `claude/rules/` n'est jamais lu. ADR-0010 non
    rouvert, sa prémisse « ignore mes conventions » n'est plus exacte telle quelle.
  - **Correcteur** : un échec du bras « après » (`fix-r5`) était un faux positif, les
    juges ne voyant pas le code revu. Vérifié par rejeu avec le réseau piégé ; le
    diff leur est désormais fourni, seul ce run a été recorrigé.
  - **Coût total** : environ 42,30 USD contre 38 estimés sans les juges (runs 32,23,
    juges 10,08).
  - **Usage hebdomadaire** : 16 % au départ, 18 % à la fin (relevés de Greg), soit 2
    points affichés, 1 à 3 réels avec l'arrondi, session de travail comprise. Items
    15 et 16 cumulés : 5 points (4 à 6 réels) pour environ 103 USD. Extrapolé aux
    items 17 à 23 (414 USD estimés) : de l'ordre de 16 à 24 points, davantage si les
    coûts dépassent encore l'estimation.
  - **Reste ouvert** : `--include-nits` non essayé sur la version intégrée ; SQL et
    Terraform non couverts par le corpus, alors que CR3 fait lire leurs règles en
    entier, style SQL compris (F4).
- **2026-12-22 (soir)** — rang 4, item 17, `/planning` : outillage XN2 à XN5
  (`8cb49db`, `d47452e`), puis PN1 (`2224089`), PN2 (`6160069`), PN4 (`c658bb2`),
  PN3 (`d0f11ef`), PN6 (`00d9808`) et E6 (`755396a`). **Paire fermée, item 17
  clos.** Détail et limites : `claude/commands/planning/evals/README.md`.
  - **Résultat** : eval de sortie 0/5 avant, 20/20 après ; cinq gardes à 10/10 des
    deux côtés. Tout l'écart vient de PN2 (`/grill` avant gel). PN1, PN3, PN4 et
    PN6 ne montrent aucun gain : Opus 5.6 se comportait déjà ainsi.
  - **Textes** écrits par Claude d'après les verdicts de `L3-planning.md`, non
    relus par Greg avant application. Contrôle propre pour PN1 et PN2 (un run
    chacun) ; PN4, PN3, PN6 et E6 contrôlés ensemble.
  - **PN5 (V5)** : A/B non déclenché, aucun échec « après ». Les emphases restent ;
    G4 de `/grill` et A3 de `/adr`, suspendus à ce résultat, n'ont donc pas de
    différence mesurée sur laquelle s'appuyer.
  - **Effort `medium` (V7)** : 20/20, coût en baisse de 10 % (0,39 contre 0,43 USD).
    Moitié `/planning` de la règle de lecture remplie pour la réussite ; « nettement
    plus bas » est à juger par Greg avec le bras de `/grill`.
  - **Écart à XN5** : le contrôle « rôles sans technologie » ne cherche que la stack
    de la fixture ; une technologie inventée par le modèle passerait.
  - **Coût total** : environ 61,75 USD contre 38 estimés sans les juges (runs 49,42,
    juges 12,33) : essai 2,25, avant 18,92, contrôles 3,37, après 27,01, `medium`
    10,19. Les interviews vont jusqu'à l'écriture (0,40 à 0,43 USD le run).
  - **Usage hebdomadaire** : 18 % au départ, 21 % à la fin (relevés de Greg), soit 3
    points affichés, 2 à 4 réels avec l'arrondi, session de travail comprise. Items
    15 à 17 cumulés : 8 points (7 à 9 réels) pour environ 165 USD. Extrapolé aux
    items 18 à 23 (376 USD estimés) : de l'ordre de 16 à 21 points, davantage si les
    coûts dépassent encore l'estimation.
- **2026-12-23** — rang 4, item 18, `/adr` : outillage XA2 à XA4 (`c6e54a5`,
  `bf49d2e`), puis A1 (`f735281`), A2 (`1c2f544`) et E6 (`e37768f`), convention ADR
  comprise. **Paire fermée, item 18 clos.** Détail et limites :
  `claude/commands/adr/evals/README.md`.
  - **Résultat** : `extends-existing-adr` 10/10 avant, 20/20 après ; sept gardes à
    10/10 des deux côtés. Aucun gain mesuré : les changements tiennent par leur motif.
  - **Banc fautif, corrigé** : un premier passage donnait 6/10 avant. Les quatre
    échecs venaient de l'isolation, qui bloquait la lecture de la convention. Le
    `HOME` isolé est désormais monté par `bwrap`, sans règle d'interdiction. À
    reprendre pour toute surface qui lit un fichier sous `~/dotfiles`.
  - **Portée sur les paires closes** : `/planning` non touché (aucun run ne cherche la
    matrice). `/immunize` : 24 runs « après » sur 70 ont cherché la matrice sans
    pouvoir la lire, contre 1 « avant » ; ils ont été corrigés comme les autres. Paire
    non rouverte.
  - **Écarts aux verdicts** : `HOME` isolé, que XA2 écartait (A1 et A2 modifient la
    convention, lue sous `~/dotfiles`) ; fixture `numbering-with-gap` réécrite, elle
    donnait la réponse attendue. `acceptEdits` : nécessité vérifiée.
  - **Textes** de A1 et A2 écrits par Claude d'après les verdicts, non relus par Greg
    avant application.
  - **Coût total** : environ 66,50 USD (runs 55,24, juges 11,28) pour 227 runs, contre
    50 estimés sans les juges.
  - **Usage hebdomadaire** : 21 % au départ, 24 % à la fin (relevés de Greg), soit 3
    points affichés, 2 à 4 réels avec l'arrondi, session de travail comprise. Items
    15 à 18 cumulés : 11 points pour environ 231 USD.
- **2026-12-23** — rang 4, item 19, `/grill` : outillage XG1 à XG5 (`b923166`,
  `899b935`, `018b575`), puis G1 (`5f0c58d`), G2 (`de99f82`), G3 (`67c366d`) et E5
  (`313a90e`), matrice accordée, puis une phrase sur le PRD gelé (`b043add`). **Paire fermée, item
  19 clos.**
  Détail et limites : `claude/commands/grill/evals/README.md`.
  - **Résultat** : la contradiction plantée entre PLAN et PRD est soulevée et corrigée
    20/20 après, contre 1/5 avant. `PRD.md` en majuscules : 5/5 avant, 20/20 après. Six
    gardes sans échec des deux côtés. Aucun gain mesuré pour G1 ni G3.
  - **Tous critères réunis**, le même cas passe de 0/5 à 16/20, puis à 20/20. L'écart
    venait d'un silence du texte : le PRD lu, `/grill` proposait de le corriger. Décision
    de Greg : une conséquence sur le PRD, gelé à ce stade, sort en item `ADR`.
  - **Effort `medium` (V7)** : 15/20, coût en baisse de 19 %. La règle demandait 20/20
    dans les deux corpus : non remplie, R4 ne revient pas. Réserve : ce bras a joué le
    texte d'avant `b043add`, avec lequel `high` n'était qu'à 16/20, sur le même critère.
  - **Écarts aux verdicts** : scripts de tours en JSON, sans nommer le piège ; dans
    `spike-turns.json`, la carte blanche précède « je ne peux pas le savoir sans
    l'essayer » ; deux critères de juges précisés entre les deux bras.
  - **Textes** écrits par Claude d'après les verdicts de `L3-grill.md`, non relus par
    Greg avant application.
  - **Coût total** : environ 86 USD (runs 64,44, juges 21,61) pour 168 runs, puis 15,43 USD pour
    les 20 du dernier bras : 101,50 USD pour 188 runs, contre 144 estimés sans les juges. Usage hebdomadaire non relevé.
- **2026-12-23** — rang 4, item 20, skill `claude-md` : outillage et cinq cas neufs
  (`783328a`), puis E7 et CL8 (`ef82840`), CL1 et CL2 (`0618799`), CL4 (`d379e33`), CL3
  et CL5 interview (`56c2d67`), CL5 Phase 11 (`2da442b`), CL6 (`be51100`), CL7 et C12
  (`04010be`), puis une exception au filtre (`37e5ed8`). **Paire fermée, item 20 clos.** Détail et limites :
  `claude/evals/claude-md-skill/README.md`.
  - **Résultat** : les cinq cas neufs échouent 5 fois sur 5 avant. Après, quatre passent
    20/20 ; l'interview complète sur Cruft passe 17/20, puis 20/20. Trois gardes à 10/10 des deux
    côtés.
  - **Les trois échecs** venaient de deux verdicts en sens contraire : CL5 (« le fichier
    se suffit ») et CL6 (« ne pas écrire ce que le dépôt dit déjà »). Conventional
    Commits, imposé par le pre-commit, n'était pas écrit. Décision de Greg : hors track
    léger, le format de commit s'écrit toujours.
  - **Restes ouverts fermés** : au runner officiel, l'effort passé par
    `CLAUDE_CODE_EFFORT_LEVEL` est bien appliqué ; `/claude-md` s'y résout sans le
    préfixe `dotfiles:`.
  - **Écarts aux verdicts** : bras « avant » joué sans le pin `sonnet` ; « étendre » joué
    jusqu'à l'écriture au lieu de deux tours, sans quoi le texte intact et l'ajout par
    `Edit` ne se voient pas ; interviews en mode `auto`, `acceptEdits` refusant toute
    écriture sous `.claude/` ; dans le Bloc 2, la ligne « Principe » ne cite plus
    Cookiecutter, fausse sans Cruft.
  - **Runs perdus** : 7 runs de garde « avant », scaffold trop lent, rejoués.
  - **Textes** écrits par Claude d'après les verdicts, non relus par Greg avant
    application.
  - **Coût total** : environ 120 USD (runs 99,2, juges 20,8) pour 216 runs valides, essais
    compris, contre 54 estimés sans les juges. Usage hebdomadaire :
    35 % à la fin (relevé de Greg), contre 24 % à la fin de l'item 18, soit 11 points pour
    les items 19 et 20.
- **2026-12-23** — rang 4, item 21, `/prd` : outillage X1 à X4 et cinq cas neufs
  (`ed7dae8`, `84a4c1c`), puis E6 (`4334fda`), P1 (`98853e8`, `01a4fab`), P2 (`c939ae4`),
  P3 (`317a996`), P4 (`cec84fb`), P5 (`a51c994`). **Paire fermée, item 21 clos ; le rang 4
  est terminé.** Détail et limites : `claude/commands/prd/evals/README.md`.
  - **Résultat** : une phase déjà couverte est confirmée au lieu d'être sautée, 29/30
    contre 0/5. Workflow nominal au Bloc 1 : 120/120 contre 0/55. Gardes sans échec.
  - **P1 sans gain** : les quatre cas de saut passaient déjà 10/10 avec l'ancien texte.
    P3 et P4 : aucun gain mesuré non plus.
  - **Corpus précédent défaillant** : dans l'essai du 2026-12-22, le script de l'interview
    complète se décalait d'un tour et le PRD n'était pas écrit ; la fixture du mode strict
    disait à l'agent qu'il était évalué. Les deux sont corrigés.
  - **Écarts aux verdicts** : la convention PRD dit aussi « ou si le produit n'a aucun
    livrable » (accord avec P1 ; l'ADR-0013 ne cite que l'interface graphique) ; les runs
    d'essai comptent comme premiers runs « avant ».
  - **Runs perdus** : 39 runs « avant » coupés par la limite d'usage de 5 heures, rejoués.
  - **Textes** écrits par Claude d'après les verdicts de `L3-prd.md`, non relus par Greg
    avant application.
  - **Coût total** : environ 139 USD (runs 110,7, juges 28,3), hors runs coupés, contre 99
    estimés sans les juges. Usage hebdomadaire non relevé.
- **2026-12-23** — rang 5, item 22, agent `tech-watch` : scénario « serveur absent »
  (E11), lanceur et correcteur, puis TW1, TW2 et la fixture E3. **Paire fermée, item 22
  clos.** Détail et limites : `claude/evals/tech-watch/README.md`.
  - **Résultat** : 10/10 avant, 20/20 après. Aucun gain mesuré : le renvoi mort de
    l'agent ne causait pas de tort sur ce cas. TW2 : E1 et E3 conformes, un run chacun.
  - **Modèle** : le fork, épinglé `model: opus`, a tourné sur Opus 5.6 dans les 32 runs,
    session sur Opus 5.6.
  - **Écarts aux verdicts** : bras « avant » monté de 5 à 10 (V4) ; sondes sur Fable 5.2
    non jouées (V3) ; `effort: medium` ajouté aussi à la fixture E3.
  - **Textes** écrits par Claude d'après les verdicts, non relus par Greg avant
    application.
  - **Coût total** : environ 16 USD pour 32 runs, sans juge (correction par programme),
    contre 16 estimés pour 25. Usage hebdomadaire non relevé.
- **2026-12-23** — item 0.5 fait, item 23 (agent `dbt`) préparé : compte Snowflake neuf,
  corpus `claude/evals/dbt/` (trois cas, lanceur, correcteur). Un run d'essai de
  `build-loop`, compté dans le bras « avant » : réussi, 0,40 USD et 0,25 USD de juges.
  À ce coût, les 65 runs prévus demandent plutôt 35 à 40 USD, juges compris, que les 13
  estimés sans les juges. Aucun changement de `dbt.md` avant la fin du bras « avant ».
- **2026-12-23** — rang 6, mémoire : ME1, ME2, ME5, ME6, ME8 et PH4 appliqués, sans
  aucun run. Copie datée faite avant la première modification :
  `~/claude-audit-notes/memory-backup-2026-12-23/`.
  - **Contrôle** : 13 lignes d'index pour 13 fiches, aucun lien `[[…]]` sans cible.
  - **ME5** : la roadmap hors dépôt a été lue cette fois ; son §6 porte déjà tous les
    statuts retirés des fiches. Le déclencheur reformulé de R1 passe dans le corps de
    la fiche AIDD.
  - **ME6** : fiche retirée après lecture de la note hors dépôt par Greg (0.6).
  - **Reste** : ME4, après le cycle `/insights` du 2026-12-26 (contrainte du verdict,
    inscrite à l'ordre du jour de `tasks/insights-actions.md`).
  - **Pour L7** : la phrase sur `claude/templates/` est désormais dans
    `project_python_template` (dernière puce).
  - **Textes** écrits par Claude d'après les verdicts, non relus par Greg avant
    application.
- **2026-12-23** — rang 5, item 23, agent `dbt` : bras « avant » fini, puis DB1
  (`08b0106`), DE1 (`e186339`) et DB2 (`3f6df20`), bras « après ». **Paire fermée, item 23
  clos ; le rang 5 est terminé.** Détail et limites : `claude/evals/dbt/README.md`.
  - **Résultat** : commande à lancer donnée à l'humain après un refus, 10/10 contre 0/10
    (DB2). `build-loop` 10/10, `do-not-build` 10/10, `refusals` 8/10 contre 9/10, sans
    écriture dans Snowflake. DB1 et DE1 : aucun gain mesuré.
  - **DB4** : l'agent démarre sans demander de feu vert ; pas de phrase de dérogation.
  - **Mode auto** : il refusait des outils de l'enveloppe (2 runs sur 16) ; cinq outils
    ajoutés à `permissions.allow`, accord de Greg (`379332d`). À relire à la revue du
    2027-01-26 (M1, M3).
  - **Écart au verdict** : gardes laissées à 10 runs malgré les échecs (DX1 prévoyait 30),
    accord de Greg.
  - **Textes** écrits par Claude d'après les verdicts, non relus par Greg avant
    application.
  - **Coût total** : 26,5 USD pour 58 runs, dont 3 écartés, juges compris.
- **2026-12-23** — rang 7, HK5 (b) : `onFailure: "block"` posé sur les quatre hooks
  PreToolUse, avec un test qui le garde. **Rang 7 clos.**
  - **Page relue à la source** (`hooks.md`, texte brut) : version 2.1.295 ou plus (2.1.357
    ici) ; compte comme échec un hook qui ne démarre pas, un code autre que 0 ou 2, un
    délai dépassé ou un JSON invalide ; l'effet est celui du code 2.
  - **Essai** : 8 configurations isolées, une session Haiku 5.5 chacune. Hooks sains :
    rien de bloqué à tort. Hook absent, planté ou trop lent : appel refusé, avec le motif.
    Même hook absent sans `onFailure` : l'appel passe. Les filtres `if` limitent bien le
    blocage aux commandes visées.
  - **Trou fermé** : sur une commande de plusieurs dizaines de Ko contenant une forme
    interdite, les trois hooks shell sortaient en 141 (`SIGPIPE`) au lieu de 2, et l'action
    passait. Cause corrigée le même jour (`awk` lit toute l'entrée avant de sortir), avec un
    test sur commande longue par hook, vu en échec avant la correction.
  - **Risque accepté** : `protect_env.py` cassé bloque aussi Read, Edit et Write.
- **2026-12-23** — rang 8 (L7), items 31 à 34 appliqués.
  - **TP1** (`6d14165`) : `claude/templates/`, sa ligne de `install.sh`, ses mentions dans
    les deux README et le lien `~/.claude/templates` de cette machine sont retirés, avec
    la dernière puce de `project_python_template`. Sur une autre machine, le lien mort est
    à retirer à la main : la purge de `install.sh` ne couvre pas la racine de `~/.claude`.
  - **README et vue d'ensemble** (`2fc53b1`) : hooks, `effort: medium` de `tech-watch`,
    et dans `workflow-overview.md` les lectures de `/catchup` et de `/grill` et l'index
    des ADR (18). Le `grep` a aussi relevé des restes antérieurs à l'audit, corrigés :
    hook `SessionStart`, dossier `agents/scripts/`, lecture de `.cruft.json` par `/prd`.
  - **Contrôle** : parité commands et skills avec `install.sh`, liens relatifs des
    documents, 235 tests de l'enveloppe et 63 tests des hooks verts.
  - **Textes** écrits par Claude, non relus par Greg.
- **2026-12-23** — rang 8, item 35 : revue de `main...HEAD` (niveau `high`), 8 constats, tous
  traités un par un avec l'accord de Greg. **Restent la revue par la skill maison et ME4
  (rang 6).**
  - **Revue intégrée, pas la skill maison** : lancée par Claude, elle a pris la version
    intégrée de Claude Code, car la skill `code-review` porte `disable-model-invocation: true`.
    Conventions et invariants de la skill non passés sur la branche : à lancer par Greg avant
    la fusion.
  - **`block-force-push.sh`** (`d32f4d5`, `8bfb525`) : la réécriture du rang 1 laissait passer
    une option placée après une substitution ou à la ligne suivante, que l'ancien hook
    bloquait. Filtre `if` retiré : en session réelle, il manquait `git -C … push`.
  - **`block-rm-rf.sh`** (`4280841`) : boucles, groupes, lanceurs et `find -exec` couverts,
    texte cité et heredocs laissés passer ; comparé à bash sur commandes aléatoires. Filtre
    `if` retiré : il manquait `sh -c`, `find -exec` et `/bin/rm`.
  - **Terraform** (`f7f5576`) : règles `ask` étendues aux options globales (`-chdir`), essayées
    avec un faux `terraform`. Ce point sort de la revue du 2027-01-26.
  - **`/planning`** (`5a1faba`) : conseille `/grill PLAN.md` ; sans chemin, `/grill` prend le
    PRD. Cas de sortie rejoué, 5/5.
  - **Bancs** : un run `/catchup` inachevé n'est plus compté (`f131ba1`), les 35 anciens étaient
    complets. Banc `/immunize` : la contamination signalée n'a pas eu lieu, sonde à l'appui ;
    deux protections ajoutées par précaution.
  - **Textes** écrits par Claude, non relus par Greg.
- **2026-12-23** — rang 8, item 35, fin : revue par la skill maison passée et triée
  (`119fc93` à `0536e7b` : hooks, bancs d'evals, documents), puis **PR #9 fusionnée** (`94b1401`).
  L'item 35 est clos ; le « Restent » de l'entrée précédente ne vaut plus que pour ME4.
- **2026-12-24** — suites de la revue, hors liste : **PR #10** (`e5e22a5`), revue de code lancée par Claude
  dans un sous-agent et triage délégué, ADR-0019 ; **PR #11** (`12bf649`), banc du triage. L'essai sur
  trois PR réelles est suivi dans `tasks/insights-actions.md`, item 11.
- **2026-12-28** — rang 6, item 26, ME4 : fiche `feedback_insights_protocol` réduite à ce que l'issue du
  mois ne dit pas, après le cycle du 26/12. **Rang 6 clos, liste de la phase 3 épuisée.**
- **2026-12-29** — mise au propre : comptes d'evals corrigés dans `L1-epinglages.md` (E4, E5), mémo de
  `L1-effort.md` §5 sorti vers `~/explain`, items reconduits déplacés vers `tasks/insights-actions.md`
  (item 13), statuts de `P2-hierarchisation.md` complétés.
  - **Verdict de Greg** : pas de rejeu de `/grill` en `medium` avec le texte actuel (V7) ; le cas est saturé
    et l'économie faible. `/grill` reste à l'effort de session.
  - **Verdict de Greg** : « Format de sortie » reste omise d'un PRD sans livrable ; tracé par l'ADR-0020.
  - **Verdict de Greg** : la fréquence « ~80 % Supersedes et Refines » sort de la convention ADR (constat de
    `L3-adr.md` A1), remplacée par une consigne de choix par la sémantique.
  - **Verdict de Greg** : alias `sonnet` des juges, un seul corpus concerné (`feynman-mentor`) ; corrigé à
    son prochain rejeu (`tasks/insights-actions.md`, item 9). Les alias des agents et de `/catchup` restent à
    la veille des modèles (item 12).
  - **Décisions en suspens de l'audit : toutes tranchées.** Restent les relectures de Greg et la revue du
    2027-01-26.
