# Matrice de responsabilité documentaire

Pierre fondatrice du workflow PRD + PLAN + ADR + CLAUDE.md + progress.md.

Source de vérité unique par concept. Toute décision d'écriture future doit passer par ce document avant d'ajouter du contenu où que ce soit.

**Emplacement canonique** : `~/dotfiles/docs/methodology/responsibility-matrix.md`

---

## Matrice principale

| Document | Cycle de vie | Contenu unique | Ne contient JAMAIS |
|---|---|---|---|
| **CLAUDE.md** | Stable (révisions rares, via ADR en Phase 3) | Conventions code, stack, contraintes projet transverses, style, AI workflow guidelines | Goals projet, décisions ad-hoc, état de session, phases d'implémentation |
| **PRD.md** | Baseline versionnée du produit **cible** : ne dérive pas par édition silencieuse ; révision = ADR en Phase 3 (cf. [`adr/0001`](../../adr/0001-prd-produit-cible.md)) | Le *quoi/pourquoi* produit — canvas canonique de 11 sections, acté par [`adr/0013`](../../adr/0013-format-prd-canonique.md). Voir [`conventions/prd.md`](conventions/prd.md) | Stack, architecture, phases d'implémentation, risques techniques, décisions de design, découpage en MVP/itérations |
| **PLAN.md** | Semi-frozen (révision = ADR obligatoire) | Architecture haut niveau, séquence d'exécution, **deux granularités** (cf. [`adr/0002`](../../adr/0002-mvp-palier-dans-plan.md)) : **paliers MVP** (livrables à valeur) et **phases** (briques de séquençage technique) qu'ils regroupent | Décisions atomiques avec rationale, état session, conventions code |
| **adr/NNNN-*.md** | Corps immuable, statut mutable | UNE décision = UN fichier. Voir [`conventions/adr.md`](conventions/adr.md) pour cycle de vie complet, vocabulaire des relations et règles pratiques. | État de session, listing exhaustif de toutes les micro-décisions |
| **progress.md** | Living, court | Où j'en suis, prochaine action concrète, blockers de session, pointeurs vers les ADRs de session | Décisions in extenso (vont en ADR ; ici seul le pointeur — cf. « progress vs ADR »), changements de plan (vont en ADR puis PLAN), conventions |

---

## Règles de non-overlap

Six règles strictes. Toute violation = source de drift garantie.

1. **Stack technique → CLAUDE.md uniquement.** Ni PRD ni PLAN. Si Cruft a déjà fixé la stack, elle est dans `.cruft.json` + référence dans CLAUDE.md. Pas de duplication.

2. **Architecture haut niveau → PLAN.md.** Pas PRD. Le PRD doit être lisible par quelqu'un qui ignore les choix techniques.

3. **Architecture décisionnelle (le *pourquoi* d'un choix vs un autre) → ADR.** Pas PLAN. PLAN dit ce qu'on construit ; ADR dit pourquoi on l'a choisi.

4. **User stories → acceptance criteria du PRD.** Pas de document `US.md` séparé. Les stories sont des checkboxes vérifiables dans la section dédiée du PRD.

5. **Phases d'implémentation → PLAN.md.** Pas PRD. Le PRD est une baseline (révisable par ADR, pas au fil de l'eau) ; les phases d'impl évoluent librement dans le PLAN.

6. **Risques → deux destinations selon état :**
   - Risque non résolu → section "Open questions" du PRD
   - Risque tranché par une décision → ADR documente la décision et ses conséquences (la mitigation devient une conséquence)

---

## Test décisif avant tout ajout

Avant d'écrire un contenu nouveau, se poser :

> *« Si je modifie ce contenu plus tard, quel(s) autre(s) document(s) dois-je toucher pour rester cohérent ? »*

- **Réponse : aucun** → bon emplacement, source de vérité unique respectée.
- **Réponse : un autre document** → overlap. Le contenu appartient à un seul des deux. Trancher avant d'écrire.

---

## Cycles d'écriture par phase de projet

> **Track léger (petits projets personnels)** — un projet mono-utilisateur, sans collaborateurs, sans distribution publique et à durée de vie non-critique est exempté de PLAN.md et d'ADR ; il vit sur CLAUDE.md + progress.md. Critère et conséquences complets : [`adr/0011`](../../adr/0011-track-leger-petits-projets.md). Les cycles ci-dessous décrivent le workflow complet, applicable aux autres projets.

### Phase 0 — Définition (one-shot par projet)
- Interview `/claude-md` → CLAUDE.md (stable)
- Interview `/prd` → PRD.md (baseline du produit cible, révisable par ADR)
- Avant gel du PRD : revue adverse `/grill` sur le PRD — fait surgir les décisions
  implicites et les contradictions inter-sections qu'une relecture linéaire ne voit
  pas. Les décisions candidates se résolvent (open questions du PRD), se
  formalisent via `/adr`, ou — branche indélibérable, que seule une observation
  peut trancher — se routent en spike
  ([`adr/0014`](../../adr/0014-grill-routage-spike-branches-indeliberables.md)),
  **avant** le gel.

Les deux productions sont **indépendantes en contenu** (non-overlap : aucune
section ne migre de l'un à l'autre) mais **pas en élaboration** : le flux
d'information est unidirectionnel — `/claude-md` consomme le PRD quand il existe
(pré-remplissage, fichiers de contexte), `/prd` ne lit jamais CLAUDE.md. L'ordre
PRD → CLAUDE.md est donc **recommandé** en général (écrire les documents gelés
dans l'ordre de leurs dépendances d'information minimise les révisions par ADR),
**imposé** sur instance Cruft (gate de `/claude-md`, dont l'allègement présuppose
le PRD) — sauf track léger confirmé à la gate
([`adr/0011`](../../adr/0011-track-leger-petits-projets.md) : PRD optionnel,
override explicite) — et **libre** hors workflow produit (dotfiles, tooling,
scripts).

### Phase 1 — Planning (one-shot par projet)
- Lit PRD + CLAUDE.md
- Produit PLAN.md (semi-frozen)
- Avant gel du PLAN : revue adverse `/grill PLAN.md` (seconde invocation — un
  artefact grillé par invocation ; le PRD y sert de référence). Le chemin est
  nécessaire : sans argument, `/grill` prend le PRD. Mêmes débouchés :
  correction du PLAN, `/adr` ou routage spike avant gel.

### Phase 2 — Implementation (cycle répété)
- Start session : `/catchup` lit le premier checkpoint de progress.md, les ADRs
  qu'il pointe, et PRD.md ou PLAN.md si la prochaine étape y renvoie
- Pendant : code selon PLAN courant, coche acceptance criteria du PRD (état,
  pas révision — cf. « PRD : cocher un critère vs réviser la baseline »)
- Sur décision non-triviale : écrit ADR **avant** d'en coder la conséquence
- End session : `/progress` met à jour progress.md et le commite → `/clear`

### Phase 3 — Replanning (déclenchée par drift ou inflexion)
Trois types de déclencheurs, trois cibles d'amendement :
- **Drift technique** entre PLAN et réalité → révise PLAN.md (cas nominal, fréquent)
- **Impossibilité ou inflexion stack** → amende CLAUDE.md (rare)
- **Inflexion exogène** (client, contexte métier) → amende PRD.md (rare)

Ordre canonique dans tous les cas :
1. ADR documente le *pourquoi* du changement
2. Le document cible est amendé en conséquence

Jamais l'inverse (amender un document sans ADR justificatif = perte de traçabilité).

`/grill` n'intervient **jamais** en Phase 3 : re-litiger un artefact gelé est hors
de son scope. Un drift se traite par l'ordre canonique ci-dessus, pas par re-grill.

---

## Frontières floues — résolutions explicites

**Où vivent les MVP successifs** (cf. [`adr/0002`](../../adr/0002-mvp-palier-dans-plan.md))
- PRD = la **cible** (le *quoi* ultime). Ne contient jamais le découpage en MVP.
- PLAN = le **découpage de la cible** en paliers de valeur (MVP) et en phases techniques.
- Un **MVP/palier** = livrable à valeur utilisateur propre, regroupant une ou plusieurs phases.
  Une **phase** = brique de séquençage technique. Deux niveaux distincts, un seul PLAN.
- Test : « est-ce un livrable que l'utilisateur peut éprouver ? » Oui → palier MVP. Non
  (brique interne) → phase. « Est-ce que ça change la cible ? » Oui → ADR + amende le PRD,
  pas le PLAN.
- Modèle C (PLAN unique). Si un projet réel sue sous ce modèle, un ADR de supersession
  vers un PLAN-par-itération devient le déclencheur — pas avant.

**PRD vs PLAN : "ce qu'on construit"**
- PRD = *quoi* et *pourquoi* (orienté problème/utilisateur)
- PLAN = *comment* et *dans quel ordre* (orienté exécution)
- Test : un lecteur non-technique doit pouvoir lire le PRD seul. Un dev qui prend la suite doit pouvoir lire PLAN + CLAUDE.md sans PRD pour exécuter.

**PRD : cocher un critère vs réviser la baseline**
- Cocher un acceptance criterion (`[ ]` → `[x]`) enregistre un **état**
  d'avancement ; la **cible** reste intacte. Aucun ADR — c'est le geste nominal
  de Phase 2, pas une dérive de la baseline.
- Modifier, ajouter ou supprimer un critère (le *contenu*) révise la cible →
  ADR puis amendement, comme toute révision du PRD (Phase 3).
- Test : le diff touche-t-il autre chose que des cases à cocher ? Oui → révision.

**PLAN vs ADR : "décisions techniques"**
- PLAN = décisions consolidées en architecture cible (la photo finale)
- ADR = délibération atomique (le film des choix)
- Test : si je supprime un ADR, est-ce que PLAN reste cohérent ? Oui → l'ADR documentait juste le pourquoi. Non → l'ADR contenait une décision absente de PLAN → bug d'architecture documentaire.

**progress vs ADR : "ce qui s'est passé"**
- progress = état de session courante (volatile, écrasable)
- ADR = décision durable (immuable)
- Test : ce contenu sera-t-il pertinent dans 6 mois ? Oui → ADR. Non → progress.
- La section « Décisions prises » de progress.md est un journal de bord, pas une
  destination : une décision durable s'écrit dans son ADR et la section n'en porte
  que le pointeur (« décision → `adr/NNNN` »), jamais la décision elle-même —
  dupliquée, elle drifte. Les choix de portée session (qui échouent au test des
  6 mois) s'y notent directement.
- Exemption track léger ([`adr/0011`](../../adr/0011-track-leger-petits-projets.md)) :
  sans couche ADR, la section porte les décisions durables elles-mêmes.

---

## Conséquences architecturales pour les outils

- `/prd` produit un PRD conforme au canvas canonique de 11 sections ([`conventions/prd.md`](conventions/prd.md), acté par [`adr/0013`](../../adr/0013-format-prd-canonique.md)). Pas de stack, pas d'archi, pas de phases d'impl.
- `/claude-md` reste seule source de vérité stack et conventions.
- `/planning` (nommée ainsi, pas `/plan` — collision avec built-in Claude Code) produit PLAN.md à partir de PRD + CLAUDE.md.
- `/grill` stress-teste un PRD **ou** un PLAN avant gel (un artefact grillé par invocation, type déduit du fichier ; pour un PLAN, le PRD est lu comme référence). Ne modifie jamais l'artefact source, n'écrit aucun fichier ; délègue la formalisation des décisions candidates à `/adr` par instruction, jamais par invocation (cf. [`adr/0003`](../../adr/0003-grill-delegue-adr-sans-invoquer.md)). Route les branches indélibérables en spike : item `SPIKE` autoportant, exécution manuelle sur branche jetable, capture via `/adr --from-context`, la branche meurt sans merge (cf. [`adr/0014`](../../adr/0014-grill-routage-spike-branches-indeliberables.md)).
- `/adr` produit un ADR atomique par invocation.
- `/progress` et `/catchup` restent les outils de session, sans changement structurel.
- `/immunize` applique le cycle immunitaire (section dédiée ci-dessous) : triage tri-destination, porte d'eval pour toute règle globale, éviction event-driven ; mode ajout via argument (cf. [`adr/0015`](../../adr/0015-cycle-immunitaire-refonte-post-p1.md)).

---

## Couche learning — non-overlap des outils d'apprentissage

La doctrine de source-de-vérité-unique s'applique aussi au domaine de
l'apprentissage. La couche learning a été refondue autour de la skill `teach`
(cf. [`adr/0007`](../../adr/0007-teach-emplacement-frontieres.md) et ses
satellites 0004, 0005, 0006, 0008), puis étendue par
[`adr/0012`](../../adr/0012-feynman-mentor-niche-verification-par-explication.md).
Cinq outils, chacun un moment distinct, **zéro overlap** :

| Outil | Détient | Ne fait JAMAIS |
|---|---|---|
| **`teach`** (skill, human-triggered) | Enseigne le concept / la compétence. Colonne vertébrale stateful (workspace dédié). | Déchiffrer du code existant, accompagner une livraison réelle, drill exécuté |
| **`code-mentor`** (skill) | Déchiffre du code *existant* par questionnement socratique. | Enseigner un concept neuf, écrire du code |
| **`coach-pedagogique`** (skill) | Accompagne la *livraison* d'un vrai artefact (scaffolding 1-4). | Expliquer un concept ponctuel, coder à la place de l'apprenant |
| **`dp-coach`** (skill) | Drille une sous-compétence par **exécution + analyse** déterministe. | Enseigner un concept, review de code existant |
| **`feynman-mentor`** (skill) | Vérifie la compréhension par **explication** : l'utilisateur énonce, Claude-candide signale les trous sans reformuler ni combler. | Enseigner un concept, guider socratiquement, produire un artefact, driller par exécution |

**Sources de vérité uniques de la couche** :
- **État de progression** → `learning-records/` du workspace teach. Source unique.
  Les quatre autres outils y émettent en **flux unidirectionnel** (record proposé,
  copié par l'humain — cf. [`adr/0008`](../../adr/0008-mecanique-pont-record-propose.md)).
  Exception assumée : le `PROGRESS.md` de `coach-pedagogique` porte un état de
  *nature distincte* (scaffolding-sur-livraison, intra-projet), pas de la
  progression — il ne duplique donc pas les records (cf.
  [`adr/0006`](../../adr/0006-pont-etat-learning-records.md)).
- **Rétention long terme (storage strength)** → **Anki**, via le script et le
  format partagés de `code-mentor`. Source unique. Les quiz HTML in-lesson de
  `teach` ne servent que la *fluency* immédiate, jamais le storage (cf.
  [`adr/0005`](../../adr/0005-retention-unifiee-anki.md)).

Précédent posé : tout futur outil d'apprentissage occupe une niche distincte des
cinq, ou est absorbé — pas de sixième outil redondant.

---

## Cycle immunitaire — leçons, règles, éviction

Refondu par [`adr/0015`](../../adr/0015-cycle-immunitaire-refonte-post-p1.md)
(Extends [`adr/0009`](../../adr/0009-rituel-evals-maison-vs-skill-creator.md)).
La command `/immunize` dérive ses règles de cette section — en cas de
divergence, la matrice fait foi.

| Emplacement | Détient | Ne contient JAMAIS |
|---|---|---|
| `tasks/lessons-inbox.md` (projet) | Leçons brutes datées en attente de triage ; candidates globales taguées `[CANDIDATE-GLOBAL — eval pending]` | Fiches `[INSIGHTS]`, règles rédigées, leçons archivées |
| `tasks/insights-actions.md` (projet) | Fiches d'action du cycle /insights, au cycle de vie à date de revue ; ordre du jour reconduit (items dormants, event-driven, revisites — datés, retirés sur verdict) | Leçons brutes, règles, état de session (progress.md) |
| CLAUDE.md projet, `## Do NOT` | Règles de portée projet, promues sur récurrence (2+ occurrences), format 100 %-accurate | Patterns génériques, règles contournant un artefact fautif |
| `~/.claude/CLAUDE.md`, `## Global Do NOT` | Règles génériques prouvées par eval avec/sans (cap 20) | Règles sans preuve d'eval, règles contournant un artefact fautif |
| `tasks/lessons-archive.md` (projet) | Leçons sorties du cycle : uniques expirées, couvertes par une règle existante, routées artefact (trace du routage), candidates recalées (avec preuve) | Contenu encore actif |
| `claude/evals/claude-md/` | Fixtures avec/sans des règles globales — preuve à l'entrée, garde de non-régression, instrument d'éviction (une même fixture sert les trois) | — |

**Triage tri-destination** (critère binaire d'ancrage) : leçon incriminant un
**artefact versionné** (command, skill, hook, script) → fix test-first +
test/eval de non-régression au corpus de l'artefact, jamais de règle prose ;
**comportement de session** pur → circuit règle ci-dessous.

**Flux 1 — porte de promotion globale** : leçon générique récurrente →
formulation candidate (test « quels cas rendraient cette règle fausse ? » —
prohibition sèche seulement si vraie sans exception) → fixture avec/sans au
corpus → campagne (protocole : README de `claude/evals/claude-md/`, driver
partagé) → verdict à 3 issues : échec sur un modèle de session en usage →
`## Global Do NOT` ; échec limité à une surface épinglée (command ou agent) →
relocalisation dans son prompt ; aucun échec → pas de règle, archivage avec
preuve. La promotion **projet** n'a pas de porte (récurrence seule — portée
locale, réversible).

**Flux 2 — éviction (event-driven, pipeline bidirectionnel)** : changement de
tier/modèle par défaut → rejeu du corpus avec/sans (même protocole), toute
règle que le nouveau modèle respecte sans elle est candidate au retrait ; cap
atteint → campagne d'éviction avant toute nouvelle entrée ; suspicion
documentée en usage réel → rejeu ciblé de la fixture. Pas d'audit périodique à
vide.

---

## Index des satellites

Documents satellites approfondissant un type de document spécifique :

| Satellite | Sujet | Statut |
|---|---|---|
| [`conventions/adr.md`](conventions/adr.md) | Cycle de vie ADR, vocabulaire des relations, règles pratiques | Actif |
| [`conventions/prd.md`](conventions/prd.md) | Canvas canonique du PRD (11 sections), tests de frontière | Actif |
| `conventions/plan.md` | Format et structure du PLAN | À créer si besoin |
| `conventions/progress.md` | Format de progress.md | À créer si besoin |
| `conventions/claude-md.md` | Format de CLAUDE.md | À créer si besoin |

**Critère de création d'un satellite** : approfondit *un seul* concept du maître, ET (contenu > 30-50 lignes OU évolue indépendamment du maître). Sinon, reste dans le maître.

**Principe d'émergence** : un satellite naît quand le besoin réel apparaît, pas par anticipation. *Build before automating* appliqué à la doc méthodologique.