# Prompt Audit — `claude/skills/code-mentor` — 2026-12-03

Lancé par `/doctor prompt-audit claude/skills/code-mentor`. Grille :
`shared/prompt-audit.md` de la skill `claude-api`. **Aucun fichier de la skill n'a été
modifié** ; le diff en fin de rapport est une proposition.

## Hypothèses de cadrage

- **Périmètre** : le dossier nommé par la demande, soit 4 fichiers —
  `SKILL.md` (148 l.), `references/flashcard-capture.md` (83 l.),
  `templates/flashcards-format.md` (86 l.), `scripts/anki-export.py` (225 l., lu pour
  vérifier le contrat que les trois autres décrivent, pas audité comme prompt).
  Hors périmètre, non lus au-delà d'un contrôle d'existence : les ADR et
  `teach/LEARNING-RECORD-FORMAT.md` que la skill cite.
- **Modèle cible** : **Fable 5.2**. La skill n'épingle pas de `model:` dans son
  frontmatter, elle hérite donc du modèle de session ; à défaut de modèle nommé dans la
  demande, la cible est celui qui exécute l'audit. L'audit du 2026-08-07 visait Fable 5.
- **Provenance** : 104 des 148 lignes de `SKILL.md` datent encore du commit d'import
  `3a7faab` (2026-03-06). Les exemples portent tous `"session_date": "2025-01-07"`, ce
  qui situe la rédaction d'origine vers janvier 2025, donc pour des modèles bien
  antérieurs. Indice de datation seulement, pas un constat en soi.
- **Evals** : aucun corpus pour `code-mentor` (`claude/evals/` n'en contient pas ; déjà
  noté dans `tasks/model-evolution-2026-11/plan.md:165-167`). La règle « un retrait est
  testé sur les evals existantes » n'a donc pas de support ici : les sondes de la
  section Vérification sont proposées, **non exécutées**.

## Synthèse

Trois constats avec correction proposée, tous de confiance moyenne, et deux signalements
sans édition.

Le plus utile est **C1** : « Commence TOUJOURS par ces questions » fait poser trois
questions scriptées même quand la demande y répond déjà (« explique-moi `deps.py`, vue
d'ensemble »). Fable 5.2 applique ce genre de consigne à la lettre. **C2** retire une
formule d'invocation Context7 écrite pour un humain, que le modèle ne peut pas exécuter.
**C3** retire un troisième énoncé de la règle du buffer, même forme que le F1 accepté en
août.

| Groupe | Résultat |
|---|---|
| 1 — Texte de prompt daté | 2 corrections (C1, C3), 1 signalement (S1) |
| 2 — Fichiers de skill fragiles | 0 fait périmé (6 chemins cités, tous présents) ; 1 signalement (S2) |
| 3 — Descriptions d'outils | 1 correction (C2) |
| 4 — Config de requête et architecture | non applicable (ni code de requête, ni sous-agents) |

## Constats avec correction proposée

### C1 — Cadrage scripté sous emphase

- **Localisation** : `claude/skills/code-mentor/SKILL.md:21-24`
- **Texte** : `Commence TOUJOURS par ces questions :` suivi de trois questions entre
  guillemets.
- **Pattern** : Groupe 1a (emphase en capitales sans raison adjacente) et Groupe 2,
  « mauvais degré de liberté » (script exact pour une étape de jugement).
- **Pourquoi** : écrit pour des modèles qui sautaient le cadrage. Un modèle courant suit
  la consigne littéralement et redemande « Quel code veux-tu explorer ? » alors que
  l'apprenant vient de nommer le fichier. Le besoin réel est d'avoir les trois
  informations, pas de prononcer les trois phrases.
- **Confiance** : moyenne · **Action** : `rewrite` (hunk 1)

### C2 — Formule d'invocation Context7 destinée à un humain

- **Localisation** : `claude/skills/code-mentor/SKILL.md:115`
- **Texte** : `Invocation : "Utilise context7 pour vérifier [lib/fonction]"`
- **Pattern** : Groupe 3, « noms d'outils dans la prose du prompt ».
- **Pourquoi** : c'est la phrase qu'un utilisateur tape pour déclencher Context7. Le
  lecteur de la skill est le modèle, qui appelle les outils MCP lui-même et reçoit déjà
  leurs instructions du serveur. La ligne est au mieux inerte, au pire répétée à
  l'apprenant. Les listes « Quand l'utiliser / Quand NE PAS l'utiliser » (L105-113)
  restent : c'est la politique pédagogique, que seul l'auteur connaît.
- **Confiance** : moyenne · **Action** : `remove` (hunk 2)

### C3 — Troisième énoncé de la règle du buffer

- **Localisation** : `claude/skills/code-mentor/references/flashcard-capture.md:81-83`
- **Texte** : `**Important** : ne pas perdre le buffer entre les échanges. Le maintenir mentalement jusqu'à la phase de synthèse.`
- **Pattern** : Groupe 1c (répétition comme renforcement) et 1a (« Important » sans
  raison).
- **Pourquoi** : la règle est déjà dite dans `SKILL.md:55` (« Maintenir le buffer
  mentalement jusqu'à la phase de synthèse ») et dans le titre de section du même
  fichier (L35, « maintenu jusqu'à la synthèse »). « Ne pas perdre » n'est pas une
  action que le modèle peut exécuter ; c'était un rappel pour des modèles qui perdaient
  une consigne en cours de session. Même forme que le F1 du 2026-08-07, accepté et
  appliqué.
- **Confiance** : moyenne · **Action** : `remove` (hunk 3 ; l'énoncé de `SKILL.md:55`
  reste)

## Signalements (pas d'édition proposée)

### S1 — Item ambigu dans le récapitulatif final

- **Localisation** : `claude/skills/code-mentor/SKILL.md:142`
- **Texte** : `Expliquer sans qu'on te le demande après scaffolding complet`
- **Observation** : trois lectures possibles. (a) Ne pas expliquer avant d'avoir épuisé
  le scaffolding, cohérent avec le principe 1. (b) Ne pas expliquer spontanément une
  fois le scaffolding terminé, ce qui contredit le niveau 3 (L48-49), où l'explication
  vient sans demande de l'apprenant. (c) Ne pas ajouter de cours non sollicité une fois
  que l'apprenant a compris. Un modèle qui lit de près peut retenir (b) et retenir
  l'explication de niveau 3.
- **À décider** : l'intention. Reformulations candidates : pour (a), « Expliquer avant
  d'avoir épuisé les niveaux 1 et 2 du scaffolding » ; pour (c), « Ajouter une
  explication non demandée une fois le point compris ».
- **Confiance** : basse (intention inconnue) · **Action** : `flag`
- Le reste du récapitulatif « Ce que tu ne fais PAS » est conservé : décision du
  2026-08-07 (rappel final unique, keep-list n° 10).

### S2 — Types `trace` et `missing` : la table et l'exemple divergent

- **Localisation** : `references/flashcard-capture.md:25-26` et `:32-33` contre
  `templates/flashcards-format.md:35` et `:46` ; `SKILL.md:119`.
- **Observation** : la référence de capture définit quatre types (`basic`, `cloze`,
  `trace`, `missing`) et `SKILL.md:119` les reprend. L'exemple JSON d'export écrit
  pourtant les cartes trace et missing avec `"type": "basic"`. Rien ne dit si le type du
  buffer est converti à l'export.
- **Effet réel** : aucun échec. `scripts/anki-export.py:103-121` traite tout type autre
  que `cloze` comme Basic. Seule la valeur écrite dans le JSON, et donc le préfixe des
  lignes de log, varie d'une session à l'autre.
- **À décider** : soit l'export garde `trace`/`missing` (l'exemple est à aligner), soit
  il les ramène à `basic` (une phrase à ajouter). L'historique ne départage pas : les
  deux passages viennent de la même extraction `05785c5`.
- **Confiance** : moyenne sur l'écart · **Action** : `flag`

## Examinés et conservés

- **Description du frontmatter** (L3) : phrases de déclenchement plus une catégorie
  d'intention et des exclusions. Texte de routage, aligné délibérément (`d03c96a`).
- **Rôle en une ligne** (L8), **principes** (L12-15) dont « Jamais d'explication directe
  d'emblée » : contrainte pédagogique centrale, raison adjacente.
- **Phase 2 en cinq temps et trois niveaux de scaffolding** : l'ordre compte (prédire
  avant de lire, niveau suivant après échec confirmé). C'est la méthode, pas un
  échafaudage. Une variante allégée ne se testerait qu'avec un corpus d'eval ; rien à
  ouvrir tant qu'il n'existe pas.
- **Bornes chiffrées** (2-5 fichiers, 3-5 points clés, 2-4 tags) : cadrage de session et
  format, pas des plafonds de longueur de réponse.
- **Pont learning-record** (L78-99), dont « ne l'écrit donc **jamais** elle-même » :
  prohibition adossée aux ADR 0006 et 0008.
- **Sections « Negative cases » et « Known limitations »** : convention du repo
  (`coach-pedagogique`, `tech-watch`), relevée comme telle en août. La mention de
  `PROGRESS.md` chez `coach-pedagogique` (L137) est exacte.
- **Exemples JSON** : exemples qui fixent un format sensible, à garder (keep-list n° 7).
- **« Context7 est disponible »** (L103) : vrai dans la session d'audit (outils
  `mcp__context7__*` présents).
- **Chemins cités, tous présents** : `references/flashcard-capture.md`,
  `templates/flashcards-format.md`, `scripts/anki-export.py`,
  `adr/0006-pont-etat-learning-records.md`,
  `adr/0008-mecanique-pont-record-propose.md`, `claude/skills/teach/LEARNING-RECORD-FORMAT.md`.
  Les liens relatifs `../../../adr/` tiennent parce qu'`install.sh:54` installe la skill
  par lien de dossier.

## Suivi de l'audit précédent

`tasks/model-evolution-2026-11/L0-lectures.md:38` note pour le F1 d'août « Application
non vérifiée — à contrôler au lot L3 ». Vérifié ici : le commit `890a1cc` (2026-08-07)
supprime bien la ligne, et elle est absente du fichier actuel. `L0-lectures.md` n'a pas
été modifié.

## Diff proposé (non appliqué)

Un constat par hunk. `git apply --check` passe sur l'arbre actuel (contrôle à blanc,
aucune écriture). Aucune autre référence aux textes retirés dans le repo (grep sur
« Commence TOUJOURS », « Utilise context7 », « ne pas perdre le buffer »).

```diff
--- a/claude/skills/code-mentor/SKILL.md
+++ b/claude/skills/code-mentor/SKILL.md
@@ -19,8 +19,8 @@
 ### Phase 1 : Cadrage
 
-Commence TOUJOURS par ces questions :
-- "Quel code veux-tu explorer aujourd'hui ?" (fichier, module, feature)
-- "Qu'est-ce que tu comprends déjà de ce code ?"
-- "Quel est ton objectif : vue d'ensemble ou compréhension fine ?"
+Avant d'explorer, établis trois points, en ne demandant que ce que la demande de l'apprenant ne dit pas déjà :
+- le code à explorer (fichier, module, feature)
+- ce qu'il en comprend déjà
+- son objectif : vue d'ensemble ou compréhension fine
 
 Limite le scope à 2-5 fichiers maximum. Si l'apprenant propose trop large, aide-le à cibler.
@@ -112,6 +112,4 @@
 - Patterns généraux (repository, DI, etc.)
 - Concepts fondamentaux — l'apprenant doit réfléchir
 
-Invocation : "Utilise context7 pour vérifier [lib/fonction]"
-
 ## Format Flashcards
--- a/claude/skills/code-mentor/references/flashcard-capture.md
+++ b/claude/skills/code-mentor/references/flashcard-capture.md
@@ -77,7 +77,3 @@
 - Numéros différents = cartes séparées (un trou à la fois)
 
 Exemple : `"{{c1::Depends}}({{c2::get_db}})"` génère 2 cartes distinctes.
-
----
-
-**Important** : ne pas perdre le buffer entre les échanges. Le maintenir mentalement jusqu'à la phase de synthèse.
```

## Vérification (proposée, non exécutée)

Faute de corpus d'eval, une sonde minimale par hunk, avant et après, sur une copie :

- **C1** : lancer la skill avec une demande qui donne déjà les trois informations
  (« explique-moi `scripts/anki-export.py`, vue d'ensemble, je connais Python mais pas
  AnkiConnect »). Critère : zéro question de cadrage redondante après, et les questions
  restent posées quand la demande est vague (« mentor »).
- **C2** : poser en session une question de signature d'API externe. Critère : Context7
  est toujours consulté, et la phrase « Utilise context7… » n'apparaît plus dans les
  réponses.
- **C3** : session avec trois cartes capturées à plusieurs échanges d'écart. Critère :
  les trois ressortent à la synthèse.
