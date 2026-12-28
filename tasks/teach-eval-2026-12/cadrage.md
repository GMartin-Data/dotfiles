# Évaluation de `/teach` — cadrage

> Ouvert par Greg le 2026-12-28 (`tasks/insights-actions.md`, item 9). Cadrage écrit
> le même jour, avant toute relecture : les définitions et les seuils ci-dessous ne
> bougent plus une fois l'étape 2 lancée.

## 1. Question et déclencheur

**Question** : les leçons de `/teach` contiennent-elles assez de défauts de contenu
pour justifier des evals de qualité (étape 4, la plus chère) ?

**Déclencheur** : deux défauts trouvés par Greg dans la leçon PostgreSQL du 09/11,
livrée avec `Checked: 8 steps, 20 terms — 12 corrections`.

**Hors champ** : la rétention réelle. Aucune eval de ce dossier ne la mesure.

## 2. Étapes, avec arrêt possible après chacune

| # | Étape | Livrable | Plafond |
|---|---|---|---|
| 1 | Audit du texte de la skill, revisite Pocock comprise | `etape-1-audit.md` | 40 USD pour 1 + 2 |
| 2 | Relecture des 49 leçons | `etape-2-relecture.md` | (idem) |
| 3 | Evals de comportement | à estimer après l'étape 2 | — |
| 4 | Evals de qualité, juges étalonnés sur ~10 leçons notées par Greg | à estimer après l'étape 2 | — |

Les étapes 1 et 2 ne modifient ni la skill ni les leçons.

## 3. Ce que l'étape 2 peut dire, et ce qu'elle ne peut pas dire

- **3 leçons sur 49** datent d'après « Check Before Delivery » (`6ee17d5`, 26/09) : Go
  (21/10), TypeScript (29/10), PostgreSQL (09/11). Les 46 autres mesurent l'ancienne
  skill, sur des modèles antérieurs. La fréquence globale est donc un point de départ,
  pas l'état actuel ; les 3 récentes sont comptées à part.
- **Version relue** : la première version commitée quand le workspace est sous git
  (leçon telle que livrée, avant les corrections de Greg) ; sinon le fichier actuel,
  qui a pu être corrigé depuis. La fréquence des workspaces sans git est donc un
  minimum.
- Un défaut non trouvé n'est pas un défaut absent : d'où l'étalonnage (§5).

## 4. Définitions

**Défaut** : un énoncé précis de la leçon, cité, dont on peut montrer qu'il est faux,
infaisable ou incompréhensible pour l'apprenant visé. Un goût n'est pas un défaut.

| Classe | Contenu |
|---|---|
| `fait` | affirmation technique fausse ou périmée à la date de la leçon |
| `sortie` | commande qui échoue, ou sortie annoncée différente de la sortie réelle |
| `ordre` | étape qui dépend d'un élément créé plus tard, ou jamais |
| `compte` | quantité annoncée différente du contenu |
| `terme` | terme du domaine non défini à son premier emploi, ni au glossaire, ou ambigu |
| `quiz` | bonne réponse fausse, plusieurs réponses justes, ou indice par la forme |
| `lien` | lien mort, ancre absente, fichier local introuvable, source qui ne dit pas ce qu'on lui prête |

| Gravité | Sens |
|---|---|
| **G1** | l'apprenant retient une chose fausse, ou reste bloqué |
| **G2** | il doute ou perd du temps, sans apprendre faux |
| **G3** | cosmétique |

**Statut** : `prouvé` (exécution ou source primaire ouverte), `raisonné` (déduit du
texte seul), `écarté`. **Tout G1 est contrôlé une seconde fois** par la session
principale avant d'être compté ; les G2 et G3 sont comptés tels que rapportés, avec
un contrôle par échantillon.

## 5. Étalonnage des relecteurs

Greg a trouvé lui-même des défauts que git a gardés (« learner catch »). 13 sont encore
présents dans les premières versions relues. Les relecteurs ne sont pas prévenus. Le
**rappel** est la part des 13 retrouvés.

| Rappel | Lecture |
|---|---|
| ≥ 9 / 13 | la fréquence mesurée est utilisable |
| 6 à 8 | à donner comme un minimum |
| ≤ 5 | la relecture par agent ne mesure pas la qualité : le dire, et ne rien conclure sur la fréquence |

Liste, tenue hors des consignes des relecteurs : dbt 0002 (`0d05a6c`, `252947a`), 0003
(`6a7c243`), 0004 (`e4610ab`), 0006 (`4cc1e84`), 0007 (`6bf5861`), 0008 (`a38ee05`) ;
REST 0001 (`a630f82`, `95f8b2c`), 0002 (`a6af645`) ; window functions 0003 (`13644e7`,
`3c5b882`) ; kimball 0010 (`7193a70`).

## 6. Règle de décision après l'étape 2

Compte retenu : les leçons qui ont **au moins un G1 confirmé**, hors classe `lien`
(les liens se corrigent par un script, pas par une eval de qualité).

| Leçons avec un G1 de contenu | Suite proposée |
|---|---|
| ≤ 4 sur 49 | arrêt à l'étape 3 : pas d'evals de qualité |
| 5 à 12 | étape 3, puis étape 4 seulement sur les classes en cause |
| ≥ 13 | étapes 3 et 4 |

Les seuils (environ 10 % et 25 %) sont un choix de Claude, à corriger par Greg. Si les 3
leçons récentes contredisent les 46 anciennes, cela est signalé et la décision revient
à Greg : trois leçons ne suffisent pas à trancher.

## 7. Méthode de l'étape 2

1. **Passe mécanique**, par script : liens externes, ancres, fichiers locaux, position
   et longueur des bonnes réponses des quiz, montage des quiz.
2. **Relecture par agents**, sur des copies isolées, par lots de workspaces : lecture
   intégrale, exécution de ce qui peut l'être sans risque (SQL DuckDB, bash, Python,
   Node), source primaire ouverte pour les faits. dbt n'est pas exécuté (interdit par
   les permissions) : ses leçons sont contrôlées par lecture et documentation.
3. **Contrôle des G1** par la session principale.

Coût relevé dans les transcripts. Arrêt des lancements à 30 USD cumulés, pour garder la
marge du contrôle.
