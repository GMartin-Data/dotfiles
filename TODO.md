# TODO — Workflow PRD/progress/catchup

## Évaluation de maturité (2026-06-28)

Scoring des items différés avec la grille 3 axes du protocole `/insights` v3
(Impact 1-3 / Coût 1-3 / Risque 1-3, sans score composite), augmentée d'une colonne
**Déclencheur atteint ?** — un item à fort impact mais dont la condition n'est pas
remplie ne doit pas être lancé (automatisation spéculative, contraire à YAGNI /
build-before-automating).

| Item | Impact | Coût | Risque | Déclencheur atteint ? |
|---|:---:|:---:|:---:|---|
| Hook `/clear` → force `/progress` | 2 | 2 | 3 | ✅ atteint 2026-07-29 — 14 cycles depuis le scoring (32 au total) ; évaluation routée au cycle /insights 2026-08-26 ; **clos par renvoi le 2026-11-29** (voir revue des déclencheurs, point 1) |
| Check de parité commands automatisé | 1 | 2 | 1 | ❌ pas de 3ᵉ récurrence malgré la checklist |
| Migrer PR template + skill `/pr` | 2 | 3 | 2 | (a) ✅ fait 2026-07-22 / (b) **clos le 2026-11-29** — besoin non démontré (voir revue des déclencheurs, point 2) |
| Audit « mettre de l'ordre » workflow | 3 | 3 | 2 | **clos le 2026-11-29** — périmètre absorbé (voir revue des déclencheurs, point 3) |
| Run live Skill Creator → ADR-0009 | 2 | 3 | 2 | ✅ fait 2026-07-23 — besoin réel (corpus feynman-mentor), run concluant, ADR-0009 Accepted |

**Verdict :** aucun item mûr à déclencher. Seul **(a)** de « Migrer PR template »
(déplacement du `pull_request_template.md` vers le repo Cookiecutter, indépendant de
la finalisation du workflow) a son déclencheur atteint — candidat « petit format »
au prochain passage. Décision 2026-06-28 : respecter tous les différés (la grille
confirme ce que les conditions de chaque item disaient déjà). Le fix
`block-force-push.sh` (seul item à déclencheur « bug reproductible ») a été traité
cette session, commit `595eef1`.

## Revue des déclencheurs (2026-07-29) — routée au cycle /insights 2026-08-26

1. **Hook `/clear`** : déclencheur atteint (14 cycles manuels depuis le scoring,
   comptés dans progress.md — la grille disait « non comptés »). Nuance pour la
   délibération : **zéro oubli de `/progress` observé** sur ces 14 cycles ; la
   doctrine « pas de hook tant que l'oubli n'est pas récurrent » (précédent du
   rituel `/code-review`, CLAUDE.md global) peut légitimement conclure « pas de
   hook ». Le déclencheur ouvre l'évaluation, pas l'implémentation.
   **Clos le 2026-11-29 (cycle /insights du 26/11) par renvoi** : l'item vit
   désormais dans `tasks/mods-2026-10/synthese.md` (tableau des candidats,
   ligne « `/clear` → forcer `/progress` », et déclencheurs de réouverture :
   « 2ᵉ oubli de `/progress` avant `/clear` observé par `/insights` → mod
   `command.run` »). Compteur au 29/11 : zéro oubli observé ; l'incident
   `3aeb99fc` (question en suspens perdue après `/clear`) est un défaut de
   contenu du checkpoint, pas un oubli.
2. **Circularité `/pr` (b) ↔ audit workflow** : (b) attend « la structure du
   template finalisée — voir audit workflow à venir » ; l'audit attend « PR
   template, ADR, skill `/pr` […] finalisés ». Chacun bloque l'autre — deadlock
   à trancher à la main avant tout déclenchement de l'un ou de l'autre.
   **Dissous le 2026-11-29 (cycle /insights du 26/11, verdict Greg)** : (b)
   clos, besoin non démontré — 5 PR mergées depuis le 26/10
   (`hudson_cab_gouvernance` 4, `compare-assets` 1), ouvertes par Claude dans
   3 sessions, zéro friction sur le corps ou le gabarit de PR dans les 24
   facets. Réouverture : première correction par Greg du corps d'une PR créée
   par Claude.
3. **Audit « mettre de l'ordre »** : scope partiellement absorbé depuis le
   scoring — matrice consolidée (incohérences 7.1/7.2/7.3 résolues),
   `workflow-overview.md` écrit, ADR-0013/0014 actés, audit CLAUDE.md global
   P1/P2 exécuté par evals. Candidat à re-scoping, voire clôture partielle.
   **Clos le 2026-11-29 (verdict Greg)** : périmètre absorbé par les éléments
   ci-dessus ; la matrice
   (`docs/methodology/responsibility-matrix.md`) est le repère d'aiguillage
   que l'audit devait produire. Réouverture : une décision qui ne trouve pas
   sa place dans la matrice.

---

## Évolution prévue : automatisation du checkpoint pré-clear

**Quand :** après ~10 cycles manuels du workflow PRD → CLAUDE.md → progress → catchup.

**Quoi :** évaluer un hook PreToolUse sur `/clear` qui force `/progress` avant le reset de contexte.

**Pourquoi attendre :** accumuler l'expérience des frictions réelles avant d'automatiser. Le workflow manuel permet aussi une revue de code formatrice.

**Réf :** discussion audit Module 0.3, session du 2025-03-06.

---

## Migrer PR template vers python-project-template + créer skill `/pr`

**Quoi :**
- (a) ✅ **Fait le 2026-07-22** — `pull_request_template.md` migré dans le repo Cookiecutter sous `{{ cookiecutter.project_slug }}/.github/` (PR #1 mergée, commit `f2dc721`). Contenu restauré depuis `744ba61^` de dotfiles, à l'identique.
- (b) skill `~/.claude/skills/pr/SKILL.md` pour les PR créées par Claude (qui n'utilisent pas le template GitHub natif via `gh pr create --body`)

**Pourquoi :**
- (a) un PR template relève du code-skeleton projet, pas des dotfiles AI — doctrine "dotfiles = IA, template = code"
- (b) `gh pr create --body "..."` non-interactif ignore le template GitHub natif → besoin d'un mécanisme propre à Claude

**Comment :**
- (a) ouvrir une PR dans le template avec le contenu récupérable via `git show <commit>^:scaffolds/python-uv/.github/pull_request_template.md` (supprimé de dotfiles lors du retrait de `scaffolds/`)
- (b) skill bloquée tant que la structure du template (ADR, TODOs agentiques, autres éléments workflow) n'est pas finalisée — voir audit workflow à venir

**Réf :** audit dotfiles du 2026-04-18 Phase 1 (point a) ; session karpathy-inspired-guidelines du 2026-05-27 (point b).

---

## Audit "mettre de l'ordre" dans le workflow agentique

**Quand :** une fois le workflow agentique formellement finalisé (PR template, ADR, skill `/pr` et autres éléments encore à arbitrer). Pas de date — c'est la stabilité qui déclenche, pas le calendrier.

**Quoi :** inventaire factuel des intentions/conventions/TODOs à travers les ~11 lieux possibles (CLAUDE.md user/projet, progress.md, lessons-inbox, TODO.md, MEMORY.md, skills, hooks, rules, routines, agents, commands). Identifier redondances, contradictions, télescopages. Décider de règles d'aiguillage stables (où va quoi).

**Pourquoi :** procéder par tâtonnements crée des décisions oubliées et des redécouvertes coûteuses. L'audit produit le repère stable nécessaire pour aiguiller les décisions futures sans réinventer à chaque fois.

**Réf :** discussion session karpathy-inspired-guidelines du 2026-05-27.

---

## Check de parité automatisé pour l'ajout d'une command

**Quand :** si l'oubli multi-fichiers se reproduit **malgré** la checklist manuelle (une 3e occurrence après celles de la session grill). Pas avant — la checklist est le palier léger, déjà en place.

**Quoi :** un garde-fou exécutable (script `scripts/check-commands-parity.sh`, voire hook PreToolUse/commit) qui vérifie la parité `claude/commands/*.md` ↔ lignes `link` d'`install.sh` ↔ ligne `**Commands**` des deux README, et échoue en listant les écarts.

**Pourquoi attendre :** YAGNI / build before automating. La checklist « Ajouter une command » de `claude/README.md` (palier 1, déjà écrite) est le test minimal. On n'écrit le garde-fou exécutable que si la discipline humaine prouve son insuffisance — sinon c'est de l'automatisation spéculative pour un repo mono-utilisateur.

**Comment :** le test de parité source ↔ install.sh est déjà esquissé dans la checklist de `claude/README.md` (one-liner `diff`). L'étendre aux deux README et l'empaqueter en script appelable. Décider à ce moment-là entre script manuel (`maintain`-style) et hook bloquant.

**Réf :** session grill-implementation du 2026-06-23 — trois oublis successifs (symlink `install.sh`, `README.md`, `claude/README.md`) en ajoutant `/grill`, racine commune avec les oublis `adr`/`planning` des sessions antérieures.

