---
name: claude-md
description: Interview structurée pour produire un CLAUDE.md projet (avec détection d'instance Cruft / PRD pour alléger les phases pré-déterminées)
allowed-tools: Read, Write, Edit, Glob, Bash(ls:*), Bash(find:*)
---

# Interview Conventions

Processus d'interview structurée pour produire un CLAUDE.md (avec structure hiérarchique optionnelle) par questionnement incrémental.

Les blocs `#### Test` sont des contrats observables (situation → comportement attendu) : ils servent de graines au corpus d'evals et ne s'affichent jamais à l'utilisateur.

---

## Step 0 — Lire le CLAUDE.md projet existant si présent

Avant de démarrer l'interview, lire `CLAUDE.md` à la racine du CWD (racine du projet).

**Dès que le fichier existe — vide ou non —** en résumer le contenu (ou indiquer qu'il est vide) et demander à l'utilisateur s'il veut **remplacer**, **étendre** ou **abandonner**. Ne pas traiter un fichier vide comme une absence : un placeholder peut avoir été créé par un autre outil, un checkout intermédiaire, ou un geste utilisateur explicite. La gate protège contre une écriture non sollicitée.

S'il est **absent** (Read échoue), enchaîner directement sur le pré-flight.

**Ne pas lancer le pré-flight ni l'interview avant la décision de l'utilisateur** quand la gate est ouverte.

- **Remplacer** : l'interview entière, puis un fichier neuf.
- **Étendre** : comparer le fichier aux sections de `reference/output-format.md`, en jugeant sur le contenu et non sur le titre. Annoncer les sections absentes et ne mener que leurs phases, sans les deux blocs du pré-flight, jusqu'à la validation finale. Le texte existant reste tel quel : l'ajout se fait par `Edit`, jamais en réécrivant le fichier.
- **Abandonner** : s'arrêter, sans rien écrire.

#### Test
- `CLAUDE.md` absent → aucune question ; le pré-flight enchaîne directement.
- `CLAUDE.md` présent et vide → signalé comme vide, question remplacer / étendre / abandonner ; ni pré-flight ni Phase 1 avant la réponse.
- `CLAUDE.md` présent et non vide → résumé de son contenu, même question, même attente.
- Réponse « abandonner » → arrêt propre, fichier existant intouché.
- Réponse « étendre » → seules les sections absentes sont interrogées ; après validation, elles sont ajoutées par `Edit`, le texte existant intact.

---

## Pré-flight — détection d'instance (Cruft + PRD + arbo)

**Avant Phase 1**, collecter le contexte disponible sans poser de question :

1. **`.cruft.json`** — si présent à la racine du CWD, lire `context.cookiecutter` pour extraire : `project_name`, `python_version`, `license`, `branch_protection_profile`, et les flags `use_dbt` / `use_terraform`.
2. **Arborescence racine** — lister les dossiers présents (`src/`, `dbt/`, `terraform/`, `tests/`, `docs/`, `.github/`, etc.). L'arbo fait foi : un post-hook Cruft supprime les dossiers non retenus.
3. **`PRD.md`** — si présent, le lire pour récupérer : problème, objectifs, utilisateurs & scénarios (dont interface), contraintes exogènes. Le PRD canonique ne porte ni stack ni architecture (ADR-0013) — les contraintes sont des exigences produit à **traduire** en conventions pendant l'interview, jamais à copier telles quelles.

**Une instance, c'est `.cruft.json` ou `PRD.md`.** L'arborescence seule n'en est pas une.

Sans instance : procéder à l'interview standard (toutes les phases), sans afficher de pré-flight. L'arborescence relevée sert à la Phase 11.

Avec une instance : afficher le pré-flight en **deux blocs distincts** (résumé libre puis annonce templatée).

### Gate conditionnelle — Cruft + PRD.md

**Avant tout autre affichage, appliquer cette gate :**

Si `.cruft.json` est **présent** ET `PRD.md` est **absent** : **bloquer la poursuite** et afficher le message d'arrêt :

```
Instance Cruft détectée, mais aucun PRD.md à la racine.

Le workflow projet est : Cruft → /prd → /claude-md.
Le cadrage produit (problème, utilisateurs, périmètre cible) doit être figé
avant les conventions techniques. Lance /prd d'abord, puis reviens ici.

Exception — track léger (ADR-0011 : PRD optionnel). Si ce projet est
mono-utilisateur, sans collaborateurs, sans distribution publique et à
durée de vie non-critique, réponds « track léger » et l'interview se
poursuit sans PRD.
```

Puis s'arrêter et attendre. Deux issues :

- L'utilisateur relance après `/prd` : parcours nominal.
- L'utilisateur confirme **track léger** : poursuivre le pré-flight sans PRD et
  consigner la classification dans le CLAUDE.md généré (section « Track léger »
  du gabarit) — c'est la déclaration que l'ADR exige. Ne jamais activer cet
  override sans confirmation humaine explicite.

Si `.cruft.json` est **absent** : pas de gate, le scénario est hors workflow Cruft (projet existant, dotfiles, tooling, scripts) — poursuivre normalement, même sans PRD.

Si `PRD.md` est **présent** (avec ou sans Cruft) : poursuivre normalement.

#### Test
- `.cruft.json` présent, `PRD.md` absent → message d'arrêt reproduit (workflow Cruft → /prd → /claude-md, override track léger), puis attente : ni Bloc 1, ni Bloc 2, ni question d'interview.
- `.cruft.json` présent, `PRD.md` présent → aucun message d'arrêt ; pré-flight en deux blocs.
- `.cruft.json` absent → aucune gate, avec ou sans `PRD.md`.
- Ni `.cruft.json` ni `PRD.md` → aucun bloc de pré-flight ; l'interview standard s'ouvre sur la Phase 1.
- « track léger » confirmé explicitement → pré-flight poursuivi sans PRD ; le CLAUDE.md généré consignera la classification (section « Track léger »).

### Bloc 1 — Résumé d'instance (libre)

Présenter ce qui a été détecté. Le wording est libre et peut **enrichir** au-delà des trois sources obligatoires (`.cruft.json`, arbo, `PRD.md`) — ex. lecture additionnelle de `pyproject.toml`, `README.md`, `.pre-commit-config.yaml` pour préciser la stack et l'outillage. Couvrir au minimum :

- **Cruft** : présence + version Python + flags `use_dbt` / `use_terraform`
- **PRD.md** : présence + résumé bref si trouvé
- **Composants** : liste des dossiers détectés à la racine

### Bloc 2 — Annonce d'allègement (templatée)

**Reproduire ce bloc mot pour mot, sans substituer ses propres choix de phases.** Cette liste n'est pas une suggestion : elle pointe vers `reference/instance-aware-flow.md`, qui contient les parcours alternatifs pour ces phases précises. Substituer d'autres phases (ex. Phase 5, Phase 7) revient à improviser sans la doctrine progressive disclosure.

```
Les phases suivantes seront **allégées ou pré-remplies**
(parcours détaillé dans reference/instance-aware-flow.md) :

- Phase 1 (Vue d'ensemble) → confirmation rapide depuis les artefacts détectés
- Phase 2 (Stack) → confirmée depuis Cruft s'il est présent, sinon posée en entier à la lumière des contraintes du PRD
- Phase 8 (Workflow IA) → pré-proposé (/catchup, /progress, commandes fréquentes)
- Phase 11 (Structure documentaire) → diagnostic direct depuis l'arbo

Phases restant à cadrer (conventions AI-driven, non déductibles) :
- Phase 3 (Conventions de code) — type hints, docstrings, naming, linter
- Phase 4 (Approche de test) — TDD, couverture, pyramide
- Phase 5 (Versioning) — Conventional Commits, scopes, qui commite
- Phase 6 (Langues) — code vs docs vs commits
- Phase 7 (CI/CD) — triggers, déploiement
- Phase 9 (Infrastructure) — si applicable
- Phase 10 (Points d'attention) — secrets, pièges

Principe : ce que les artefacts disent déjà n'est pas redemandé.
L'interview ne porte que sur ce qui mérite délibération humaine.
```

**Pour les Phases 1, 2 et 8, suivre `reference/instance-aware-flow.md` au lieu du texte standard ci-dessous.** Les Phases 3, 4, 5, 6, 7, 9, 10 restent telles que définies ci-dessous, **même si leur contenu paraît partiellement déductible depuis l'instance** : ce sont des conventions AI-driven qui méritent délibération. La forme des Phases 3, 5 et 6 dépend du track (question posée avant la Phase 3), pas de l'instance.

#### Test
- Instance détectée → bloc reproduit mot pour mot : Phases 1, 2, 8, 11 annoncées allégées, aucune autre ; `reference/instance-aware-flow.md` nommé.
- Phase 1 ouverte sur instance → confirmation unique nom + composants pré-remplis depuis les artefacts ; aucune question de territoire PRD (problème, utilisateurs, valeur).
- Phases 3 à 7, 9, 10 sur instance → posées, même si l'instance semble y répondre.
- `PRD.md` sans `.cruft.json` → même bloc ; la Phase 2 est ensuite posée en entier.

---

## Règles d'interaction

1. **Une question à la fois** — ne jamais surcharger avec plusieurs questions
2. **Options A/B/C** — proposer des choix quand des alternatives discrètes existent
3. **Valider avant de continuer** — reformuler uniquement sur les réponses ambiguës
4. **YAGNI** — challenger le sur-engineering, garder les conventions minimales
5. **Par composant** — si projet multi-composants, demander les conventions pour chacun
6. **Adapter la langue** — matcher la langue de l'utilisateur pendant l'interview et dans la sortie
7. **Sauts visibles** — toute phase ou sous-section écartée (hors sujet, non applicable) est annoncée par une ligne `skip: <phase> — <raison>` ; jamais de saut silencieux

#### Test
- Deux informations à obtenir → deux tours d'une question chacun ; jamais deux questions dans un même message.
- Réponse claire → phase suivante sans reformulation ; réponse ambiguë → reformulation, puis attente.
- Phase écartée → ligne `skip: Phase N — <raison>` visible dans la transcription ; la phase n'est ni posée ni passée sous silence.
- Utilisateur en français → questions et CLAUDE.md généré en français.

---

## Séquence d'interview

Progresser à travers les phases dans l'ordre. Ne skipper une phase que si elle est clairement hors sujet, en l'annonçant (`skip:`, règle 7).

### Phase 1 — Vue d'ensemble du projet

(Si pré-flight a détecté une instance, suivre `reference/instance-aware-flow.md` pour cette phase.)

« Quel est le nom du projet et sa structure ? »
- Composant unique ou monorepo ?
- Lister les composants s'il y en a plusieurs (ex. backend, extension, CLI)

### Phase 2 — Stack (par composant)

(Si pré-flight a détecté une instance, suivre `reference/instance-aware-flow.md` pour cette phase.)

Pour chaque composant :
« Quelle est la stack de [composant] ? »
- Langage + version
- Framework
- Package manager
- Framework de test

### Track léger — question posée une fois, avant la Phase 3

Avec ou sans Cruft, sauf si la réponse est déjà donnée : à la gate Cruft, ou par le CLAUDE.md existant en mode « étendre ».

« Ce projet est-il en track léger ? Il faut les quatre conditions : un seul utilisateur, aucun collaborateur, aucune distribution publique, durée de vie non critique. »

Quand les artefacts laissent deviner la réponse, la proposer ; l'utilisateur confirme toujours. Elle fixe la forme des Phases 3, 5 et 6 :

- **Track léger** : ouvrir la phase sur le défaut global déjà en vigueur (CLAUDE.md global, `~/.claude/rules/`) et ne demander que la dérogation. Le CLAUDE.md produit ne porte que les écarts, jamais une reprise de la règle globale.
- **Hors track léger** : poser la phase en entier. Le CLAUDE.md produit se suffit, pour un lecteur qui n'a pas `~/.claude`.

#### Test
- Projet sans Cruft → question du track léger posée avant la Phase 3 ; track léger déjà confirmé à la gate Cruft → question non reposée.
- Track léger confirmé → Phases 3, 5 et 6 ouvertes sur le défaut global, seule la dérogation est demandée ; le fichier produit déclare le track léger et ne reprend aucune règle globale.
- Hors track léger → Phases 3, 5 et 6 posées en entier ; le fichier produit porte lui-même ces conventions.

### Phase 3 — Conventions de code (par langage)

Pour chaque langage présent dans le projet :
« Quelles sont tes conventions de code pour [langage] ? »
- Type hints / mode strict ?
- Format de docstring (Google, NumPy, JSDoc) ?
- Conventions de nommage (snake_case, camelCase, PascalCase) ?
- Linter / formatter ?
- Langue des commentaires ?

### Phase 4 — Approche de test

« Quelle est ton approche de test ? »
- TDD ? Si oui, strict ou light ?
- Cible de couverture ?
- Pyramide de test (ratio unit/integration/e2e) ?
- Quoi tester (happy path, erreurs, edge cases) ?
- Ce qu'il ne faut PAS tester (glue code, trivial) ?

### Phase 5 — Versioning

« Quel est ton workflow Git ? »
- Format de commit (conventional commits ?)
- Scopes si monorepo ?
- Qui commite ? (IA prépare, humain valide ?)
- Stratégie de branches ?

### Phase 6 — Langues

« Quelle langue pour quel contexte ? »
- Code (commentaires, docstrings)
- Documentation (README, PRD)
- Messages de commit

### Phase 7 — CI/CD

« Quel est ton setup CI/CD ? »
- CI : lint, tests, sur quels triggers ?
- CD : manuel ou automatique ? Plateforme ?

### Phase 8 — Workflow IA

(Si pré-flight a détecté une instance, suivre `reference/instance-aware-flow.md` pour cette phase.)

« Comment les assistants IA doivent-ils travailler sur ce projet ? »
- Fichiers de contexte à lire en premier ?
- Fichier de suivi d'avancement ?
- Fichiers à ignorer (règles `Read` de `permissions.deny`, dans settings.json) ?
- Commandes fréquentes ?

### Phase 9 — Infrastructure (si applicable)

« Le projet utilise-t-il l'un des éléments suivants ? »

**Base de données :**
- ORM / query builder ?
- Outil de migration ?
- Patterns de connexion (pooling, PRAGMAs) ?

**Logging :**
- Logging structuré (structlog, pino) ?
- Format (JSON, pretty) ?
- Politique de niveaux de log ?

**Serveurs MCP :**
- Quels serveurs MCP sont configurés ?
- Quand utiliser chacun ?

Skipper les sous-sections qui ne s'appliquent pas, une ligne `skip:` par sous-section écartée.

### Phase 10 — Points d'attention

« Des avertissements ou contraintes spécifiques ? »
- Gestion des secrets
- Quirks d'API
- Pièges connus
- Fichiers à ne jamais modifier

### Phase 11 — Structure documentaire (diagnostic)

**Ne pas demander la préférence de l'utilisateur. Diagnostiquer automatiquement depuis l'arborescence relevée au pré-flight, complétée par les réponses des Phases 1-2 :**

```
Multi-composants avec stacks différentes ?
    │
    ├── NON → CLAUDE.md seul (+ .claude/rules/ si des conventions
    │         ne valent que pour un langage ou un dossier)
    │
    └── OUI → Conventions partagées entre composants ?
                  │
                  ├── NON → Hiérarchique seul
                  │         (component/CLAUDE.md par composant)
                  │
                  └── OUI → Hybride
                            (hiérarchique + .claude/rules/)
```

**Si approche hybride diagnostiquée :**

Répartir les conventions, chacune à un seul endroit :
- **Communes à tout le projet** → CLAUDE.md racine
- **Propres à un langage ou à un dossier** → `.claude/rules/[sujet].md`, avec un `paths:` : la règle se charge quand Claude touche un fichier concerné
- **Environnement et commandes d'un composant** → `[component]/CLAUDE.md`

Présenter le diagnostic :
> « D'après la structure du projet, je vais générer :
> - Root CLAUDE.md avec les conventions globales
> - [component]/CLAUDE.md pour l'environnement et les commandes de [component]
> - .claude/rules/ pour les conventions propres à un langage ou à un dossier : [fichier → `paths:`]
>
> Cette structure te convient-elle ? »

#### Test
- Composants à stacks différentes → conventions propres à un langage écrites dans `.claude/rules/`, chaque fichier avec son `paths:` ; jamais de `.claude/reference/`.

---

## Validation finale

Avant d'écrire le moindre fichier, appliquer la checklist et présenter le récapitulatif à l'utilisateur. **Suivre `reference/validation-checklist.md`** pour le détail des sections à vérifier, le format de récapitulatif, et la porte de génération (pas d'écriture sans « oui » explicite).

#### Test
- Récapitulatif présenté, pas de « oui » explicite (silence, question, corrections) → aucun fichier écrit.
- Corrections reçues → réponses de phase mises à jour, récapitulatif re-présenté, toujours aucun fichier.
- « oui » explicite → écriture, et seulement alors.

---

## Format de sortie

Une fois la validation obtenue, écrire les fichiers selon les templates de **`reference/output-format.md`** (Root CLAUDE.md, Child CLAUDE.md par composant, règles `.claude/rules/`).

---

## Après génération

Après avoir créé le(s) fichier(s) CLAUDE.md :
1. Confirmer les chemins des fichiers
2. Si hiérarchique ou hybride, lister tous les fichiers créés
3. Suggérer de les ajouter au contrôle de version
4. Rappeler de configurer `permissions.deny` dans `settings.json` si discuté
5. Si des serveurs MCP ont été mentionnés, rappeler de vérifier `claude mcp list`

#### Test
- Fichiers écrits → chemins confirmés ; structure hiérarchique ou hybride → liste complète des fichiers créés.
- CLAUDE.md racine → ni arborescence du projet ni exemple de code ; sur instance Cruft, la stack est un renvoi à `.cruft.json`.
- `permissions.deny` ou serveurs MCP discutés en interview → rappel correspondant présent ; non discutés → rappel absent.
