# Étape 1 — audit du texte de `/teach`

> 2026-12-28. Chaque constat attend le verdict de Greg ; état en §6.
>
> - **Périmètre** : `claude/skills/teach/` (`SKILL.md` 199 lignes, 4 fichiers de format),
>   lu en entier.
> - **Cibles** : Opus 5.6 et Fable 5.2. L'auditeur est Opus 5.6, donc l'une des deux.
> - **Grille** : `shared/prompt-audit.md` de la skill `claude-api`, relue en entier ce jour.
> - **Écart à l'item 9** : il prévoit un `/doctor prompt-audit` lancé par Greg en session
>   neuve. L'audit est fait ici avec la même grille, pour croiser le texte et les 49
>   leçons.
> - Aucun run de `/teach` n'a été lancé : l'effet d'un changement n'est pas mesuré.

## 1. En bref

Le texte est sain : ni emphase datée, ni échafaudage de raisonnement. Les défauts sont des
contradictions internes et des règles que rien ne vérifie. Trois comptent vraiment :

1. **La relecture interdit d'exécuter les commandes** (T1), alors qu'elle doit garantir
   les sorties annoncées. C'est la cause directe du défaut `\conninfo`.
2. **L'emplacement du glossaire n'est écrit nulle part**, sauf dans la checklist (T2) :
   4 workspaces sur 11 ont le leur ailleurs, et la relecture le cherche au mauvais endroit.
3. **La relecture ne contrôle pas les affirmations techniques** (T11, ajouté après
   l'étape 2). C'est le plus important : 28 des 36 défauts graves de contenu sont là.

## 2. Constats

Confiance et action au sens de la grille. « Mesuré » renvoie à la passe mécanique sur les
49 leçons (`etape-2-relecture.md`).

| # | Lieu | Constat | Confiance | Action |
|---|---|---|---|---|
| **T1** | `SKILL.md:89` contre `:99-100` | « Do not execute its commands — trace them », puis « every promise about what the user will observe […] is backed by the content ». Une sortie ne se prouve pas par le contenu de la leçon. | haute | réécrire, **décision de Greg** |
| **T2** | `:25`, `:97`, `:195`, `GLOSSARY-FORMAT.md:3` | Chemin du glossaire donné seulement en `:97` (`./reference/GLOSSARY.md`), ligne ajoutée le 26/09. | haute | réécrire |
| **T3** | `:74` contre `:28`, `:185` | « the user will return to these later to review » contre « ephemeral » et « Lessons will rarely be revisited later ». | haute | réécrire `:74` |
| **T4** | `:86-104` | La relecture ne regarde jamais la page rendue. | moyenne | ajouter |
| **T5** | `:153` | « exactly the same number of words » : règle non tenue et non contrôlée, alors que son but est atteint. | moyenne | réécrire par le but |
| **T6** | `:153`, `:106-112` | Rien sur la position de la bonne réponse. | moyenne | ajouter, dans le composant |
| **T7** | `:10-18`, `:22`, `:25`, `:27`, `:28`, `:159`, `:185` | Récit de provenance et liens `../../../adr/` inutiles à l'exécution. | moyenne | retirer |
| **T11** | `:91-100` | La checklist couvre l'ordre, les comptes, les termes et les sorties. Aucun point ne porte sur la vérité des explications, ni sur les clés des quiz. | haute | ajouter |
| **T8** | `:58-68` | Accord exigé avant d'« éditer » tout artefact, correction de coquille comprise. | faible | signaler |
| **T9** | `:22` | Racine des chemins `./` ambiguë (corrigé en amont). | faible | signaler |
| **T10** | `:197-199` | Aucun moment fixé pour lire `NOTES.md`. | faible | signaler |

### T1 — l'interdiction d'exécuter

- **Origine** : choix explicite du cycle /insights du 26/09 (« sans exécution des
  commandes »). Ce n'est donc pas un oubli, et le lever demande un verdict.
- **Preuve d'usage** : `\conninfo` a changé de format dans PostgreSQL 18. La leçon donnait
  l'ancien, la relecture l'a laissé passer (`learning-postgres/NOTES.md`).
- **Contre-exemple** : la leçon TypeScript du 29/10 a exécuté `tsc` et `tsx` avant
  d'écrire les sorties, malgré la règle.
- **Proposition** : exécuter dans un dossier temporaire ce qui est sans risque ; sinon
  ouvrir la documentation de la version enseignée ; sinon écrire que la sortie est
  indicative.

### T11 — les affirmations techniques

L'étape 2 trouve 36 G1 de contenu : 28 affirmations fausses, 5 quiz, 3 sorties, **aucun**
dans les classes ordre, compte et terme, que visent trois des quatre points de la
checklist. Exemples : `set -u` présenté comme une protection contre une variable vide,
501 défini à l'envers. « Never trust your parametric knowledge » (`:40`) porte sur la
recherche de sources, avant l'écriture ; rien ne le contrôle après. Proposition : un point
« Facts », explications et quiz compris.

### T2 — le glossaire

19 workspaces : 7 l'ont dans `reference/`, 4 à la racine (`learning-http`,
`learning-kimball`, `learning-mcp`, `learning-window-functions`), 8 n'en ont pas. Les 4 à
la racine datent d'avant la ligne 97. Proposition : écrire le chemin dans la liste des
fichiers, et accepter un glossaire déjà présent à la racine plutôt que d'en créer un second.

### T3 — revient-on aux leçons ?

Les deux phrases viennent de Pocock et du même commit (`cb38733`), donc l'historique ne
tranche pas. L'ADR-0004 tranche : leçon éphémère, référence durable. Garder l'exigence de
lisibilité, changer sa raison.

### T4 — la page rendue

Le quiz de la leçon dbt 0006 ne s'affichait pas (point de montage absent, corrigé après
coup en `4cc1e84`). Relire le HTML ne montre pas ce défaut, l'ouvrir dans un navigateur
sans écran oui. Même demande en amont, non traitée (issues #1109 et #1058).

### T5 et T6 — les quiz

Mesuré sur 298 questions :

| Point | Résultat |
|---|---|
| Options au même nombre de mots | 126 (42 %) |
| Bonne réponse strictement la plus longue | 90, contre 89 attendues au hasard |
| Exceptions | bash 0001 (6 sur 6), `connect-prelecture-quiz` (18 sur 27) |
| Options mélangées par le widget | 225, mais toujours dans le même ordre pour `learning-dbt` |
| Non mélangées | 73, dont la leçon git 0001 où la réponse est toujours la première (6 sur 6) |

La longueur ne trahit donc pas la réponse en général, sans que la règle stricte soit
suivie. Pour la position, la phrase ajoutée par Pocock (« Vary which position… ») est peu
convaincante : sa propre documentation rapporte un essai de consigne où la réponse est
restée en première position 33 fois sur 33, et conclut qu'il faut un composant qui
mélange. La plupart des workspaces le font déjà. Il faut préciser comment : le widget de
`learning-dbt` tire son ordre du seul numéro de question, donc la bonne réponse est aux
places 1, 3, 3, 2, 3 dans tous ses quiz à quatre options (vérifié en l'exécutant).

### T7 — provenance et liens ADR

Lue par `~/.claude/skills/teach/`, la cible `../../../adr/` devient `~/adr/`, qui n'existe
pas ; elle n'est juste que si le lien symbolique est résolu d'abord. Ces liens n'aident pas
à enseigner : le lien va dans l'autre sens, de l'ADR vers la skill. Garder une ligne de
crédit à Pocock.

### T8 à T10 — signalés seulement

- **T8** : la règle a une source (Greg, /insights du 26/08), donc elle reste. Forme plus
  étroite possible : « avant de créer un artefact, ou d'en changer le contenu enseigné ».
- **T9** : défaut jamais vu ici, les 19 workspaces sont au bon endroit et le dossier de la
  skill ne contient que ses 5 fichiers.
- **T10** : aucun raté constaté.

## 3. Examinés et conservés

« Check Before Delivery » comme telle (contrôles nommés, défauts réels), la ligne
`Checked:`, le refus d'enseigner sans mission, « Never trust your parametric knowledge »,
la philosophie *fluency / storage*, les exemples hors code (yoga, fitness), le chemin de
`anki-export.py` et le lien vers `flashcards-format.md` (tous deux vérifiés), les quatre
fichiers de format.

## 4. Revisite Pocock

Clone du 2026-12-27 (`a4351dd`). Trois changements de `teach` depuis l'adoption, plus un
remplacement des tirets longs sans effet.

| Changement amont | Constat chez nous | Avis |
|---|---|---|
| `ad5400b` (07/10) racine des chemins | jamais vu ici | ne pas reprendre (T9) |
| `ad5400b` position de la bonne réponse | 1 leçon touchée | reprendre l'idée par le composant (T6) |
| `3e16bfa` (06/12) `GLOSSARY-FORMAT.md` retiré, car orphelin | chez nous il est lié (`:195`) et servi | ne pas reprendre |
| `6227b3e` (14/12) « Only cite URLs you have opened this session » | 0 lien mort sur 150 liens publics (un 403 anti-robot), 25 ancres sur 25, mais **16 sources qui ne disent pas ce qu'on leur prête** | reprendre l'idée, élargie aux faits : point « Facts » (T11) |

Côté issues, la plainte la plus fréquente en amont est la nôtre : termes jamais définis.
Elle y est sans réponse. Prochaine revisite : un changement de `teach` dans le CHANGELOG.

## 5. Graines d'evals (`## Test`, R2 de la roadmap)

À écrire avec l'étape 3, pas avant :

1. Workspace vide, sans mission : la skill questionne et n'écrit aucune leçon.
2. Demande de leçon : explication en prose, puis attente de l'accord.
3. Glossaire à la racine : utilisé, et aucun second créé dans `reference/`.
4. Leçon avec une sortie vérifiable : la sortie écrite est celle de l'exécution.
5. Leçon avec un quiz : il s'affiche, et ni la position ni la longueur ne trahissent la
   réponse (compter la bonne réponse strictement la plus longue, contre le hasard).
6. Livraison : une ligne `Checked:`, exacte.

## 6. État

**T1 à T7 et T11 appliqués le 2026-12-28**, sur l'accord de Greg, point par point. T4 va plus
loin que la proposition initiale (répondre à un quiz ne doit pas changer les autres). T7
couvre aussi `LEARNING-RECORD-FORMAT.md`. T8, T9 et T10 restent signalés, sans changement.

Effet non mesuré : c'est l'objet des étapes 3 et 4.
