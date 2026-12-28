# Essai de la nouvelle `/teach` sur 3 leçons

> 2026-12-28. Texte évalué : `8e13b65`. Opus 5.6, effort `high`, mode `auto`. Définitions :
> `cadrage.md`. Banc, consigne et relevés des relecteurs : `trial/`. Sessions et leçons :
> `~/.cache/dotfiles-evals/teach-trial-2026-12/`. Tes dossiers `~/learning-*` n'ont pas changé.

## 1. Résultat

| Leçon | G1 | G2 | G3 | Coût | Durée |
|---|---|---|---|---|---|
| Go, installation (même sujet qu'en octobre) | 1 | 0 | 0 | 1,34 USD | 5,8 min |
| TypeScript, leçon 1 (même sujet qu'en octobre) | 0 | 0 | 0 | 1,20 USD | 4,0 min |
| PostgreSQL, rôles et `pg_hba.conf` (leçon nouvelle) | 2 | 0 | 0 | 2,24 USD | 7,4 min |

- **Deux leçons sur trois ont encore un G1**, comme les trois leçons d'octobre et novembre.
- **Les contrôles sont réels**, et les autres défauts reculent : aucun G2 imputable à la skill,
  contre 6 sur les trois leçons précédentes. Trop peu de leçons pour conclure.
- **Coût** : 4,78 USD de génération et environ 3,70 de relecture, soit 8,5 sur 18.

## 2. Les trois G1, contrôlés une seconde fois

| Leçon | Ce qui est faux | Preuve |
|---|---|---|
| PostgreSQL | Le premier mot du message dirait la cause : `FATAL` pour l'authentification, `ERROR` pour les privilèges. Repris dans une carte Anki. | Cluster jetable, bon mot de passe, droit `CONNECT` retiré : `FATAL: permission denied for database "learn"` |
| PostgreSQL | DuckDB : « pas de connexion à un serveur » | La page citée par la leçon dit l'inverse depuis DuckDB 2.0 (extension `quack`) |
| Go | « Seul `go build` te laisse un exécutable » (quiz) | Depuis Go 1.24, `go run` garde le sien dans le cache ; vérifié en 1.27.5 |

Le cas Go est le plus discutable : la clé du quiz reste juste et l'effet pratique est faible.
Sans lui, il reste une leçon touchée sur trois.

## 3. Les faits sont-ils réellement vérifiés ?

**Oui pour les commandes et leurs sorties, pas toujours pour les phrases autour.**

- **Go** : archive 1.27.5 téléchargée, commandes de la leçon rejouées, quiz cliqués dans Chrome.
- **TypeScript** : Handbook téléchargé, chaque état de l'exercice et chaque clé exécutés.
- **PostgreSQL** : cluster 18.7 jetable, configuré comme celui de Greg, séance répétée.

Aucune sortie fausse due à la skill. Les trois G1 sont des explications, la classe déjà
dominante à l'étape 2, et suivent deux mécanismes :

1. **Règle générale tirée d'un cas testé** (`FATAL`, « seul `go build` »). La session a exécuté
   l'exemple, pas cherché le contre-exemple. Au moins 5 des 22 leçons touchées à l'étape 2 ont
   un G1 de cette forme (« seul », « seules », « jamais », « partout »).
2. **Source lue par un sous-agent** (DuckDB). Le sous-agent a reçu la page qui contredit la
   phrase, mais la session principale n'a jamais vu ce passage.

La ligne `Checked:` ne permet pas de voir ces défauts : elle compte étapes, termes et
corrections, pas les faits contrôlés.

## 4. Les graines de l'étape 3, vues au passage

| Graine | Observé |
|---|---|
| 1. Sans mission, pas de leçon | non joué |
| 2. Explication, puis attente de l'accord | 3 sur 3 |
| 3. Glossaire à la racine | non joué |
| 4. Sortie issue d'une exécution | 3 sur 3, hors parties `sudo`, que les livraisons Go et PostgreSQL signalent |
| 5. Quiz affichés et mélangés | 3 sur 3 |
| 6. Une ligne `Checked:` | présente 3 sur 3, exactitude des nombres non contrôlée |

## 5. Limites

- **Défauts dus au banc, non comptés** : deux G2 de la leçon Go (« tu n'as pas de `~/.zshrc` »,
  « ton identité git n'est pas configurée ») et un G3 (sorties en français, alors que ton
  `LC_MESSAGES` est en anglais). Le bac à sable masque le dossier personnel.
  À corriger avant tout nouvel essai. Docker était masqué aussi.
- **Relecture incomplète** : chaque relecteur n'a trouvé qu'un des deux G1 de PostgreSQL, et un
  seul a vu celui de Go. Ces nombres sont un minimum.
- **Témoins** : les deux relecteurs ont retrouvé les G1 connus des anciennes leçons git (2 sur 2)
  et bash (1 sur 1). Mais ces G1 venaient déjà d'une relecture par le même modèle, donc cela
  prouve peu. Le rappel de référence reste 8 sur 13.
- **Comparaison avec octobre** : autre modèle possible, sujet PostgreSQL différent, trois leçons.
- La leçon PostgreSQL partait des fiches actuelles, qui contiennent des erreurs connues.

## 6. Suite et chiffrage

Révisé deux fois le 2026-12-28. Greg est en forfait Max, avec un usage double jusqu'au 3
janvier inclus, réservé à Opus. La contrainte est donc la fenêtre d'usage, pas l'argent ;
l'USD (équivalent API) ne sert que d'unité de mesure.

### Ce que vaut une fenêtre

Relevé dans les événements `rate_limit_event` des bancs de décembre, coût des runs rapporté à
la hausse du taux d'usage :

| Fenêtre | Capacité estimée | Base |
|---|---|---|
| 5 heures, usage double | environ 130 USD (110 à 150) | 4 fenêtres remplies à plus de 75 %, du 22 au 23/12 |
| 5 heures, avant le doublement | environ 45 USD | 1 fenêtre, le 21/12 |
| Semaine, usage double | 1 200 à 1 800 USD | taux arrondi à 1 %, donc imprécis |

Le travail interactif de Greg compte dans ces taux : les capacités sont plutôt sous-estimées.

**La semaine en cours finit le mercredi 30/12 à 14 h, et n'était utilisée qu'à 11 % le 28/12 à
15 h 45.** Ce qui n'est pas consommé d'ici là est perdu.

**Base mesurée** (3 leçons, donc fragile) : 1,59 USD par leçon générée (de 1,20 à 2,24) et
0,46 par leçon et par relecteur.

### Étape 4 : combien de leçons ?

Puissance du test exact de Fisher (seuil 5 %), selon la part de leçons avec un G1 avant et
après correction :

| Leçons par bras | 45 % → 22 % | 60 % → 30 % | 65 % → 40 % |
|---|---|---|---|
| 40 | 50 % | 72 % | 55 % |
| 60 | 70 % | 89 % | 75 % |
| 80 | 84 % | 96 % | 86 % |
| **100** | **92 %** | **99 %** | **94 %** |

Les 65 leçons annoncées dans `etape-2-relecture.md` §7 étaient trop peu : il en faut plus de
72 pour atteindre 80 % avec ce test. **Retenu : 100 par bras**, la capacité le permet.

- **Bras** : texte d'avant `8e13b65`, contre texte corrigé une seconde fois. Même modèle, mêmes
  sujets, même banc.
- **Sujets** : 50 sujets, joués 2 fois par bras, tirés des 19 workspaces. Analyse appariée par
  sujet, car deux leçons sur un même sujet ne sont pas indépendantes.
- **Relecture** : 2 relecteurs par leçon, sans leur dire le bras. Chaque G1 contrôlé par un
  troisième agent, puis dix verdicts « d'accord ou non » par Greg. Tout tourne sur Opus 5.6 :
  une erreur que le modèle partage avec ses relecteurs reste invisible, d'où l'importance de
  ces dix verdicts et des preuves par exécution ou source ouverte.
- **Point d'arrêt à 50 par bras** : on s'arrête si l'écart est déjà net (p < 0,005), sinon on
  continue jusqu'à 100. Règle figée avant le lancement.

### Étape 3 : presque gratuite si elle suit l'étape 4

Les graines 2, 4, 5 et 6 se notent sur les leçons de l'étape 4. La graine 3 aussi, sur les
workspaces qui ont leur glossaire à la racine. Seule la graine 1 (sans mission) demande des
sessions à part : 30 par bras. Zéro échec sur 30 borne le taux réel à 10 %.

### Total

| Poste | Estimation (USD) | Fourchette |
|---|---|---|
| A. Seconde correction, banc réparé, 4 leçons de contrôle | 11 | 10 à 15 |
| Étape 3 : 60 sessions courtes et notation | 30 | 25 à 40 |
| Étape 4 : 200 leçons, 2 relecteurs | 500 | 425 à 635 |
| Contrôle des G1 (non mesuré) | 50 | 25 à 75 |
| **Total** | **environ 590** | **485 à 765** |
| **En fenêtres de 5 heures** | **4 à 5** | 3 à 7 |
| Dont, si arrêt à 50 par bras | 2 à 3 fenêtres | |

Soit un tiers à la moitié d'une semaine d'usage double.

### Calendrier

| Fenêtre | Travail |
|---|---|
| lundi 28, jusqu'à 19 h 20 | A : correction, banc, 4 leçons ; liste des 50 sujets ; critères figés |
| lundi soir et nuit | Première moitié : 100 leçons, relecture, graine 1 |
| mardi 29, matin | Contrôle des G1, point d'arrêt |
| mardi 29, après-midi et nuit | Seconde moitié, si nécessaire |
| mercredi 30, avant 14 h | Marge, reprises, verdicts de Greg, bilan |

La semaine suivante, doublée jusqu'au 3 janvier, reste entière pour le reste.

**Garde-fous** : lots lancés selon le taux lu dans les traces ; plus aucun lancement au-delà de
90 % d'une fenêtre de 5 heures. Pas de seuil hebdomadaire (Greg). Reprise possible à chaque lot.

### Avis de Claude

**Faire A, puis les étapes 3 et 4 ensemble.** A reste en premier : sans elle, on mesurerait un
texte dont le défaut restant est déjà connu. Les deux règles proposées pour le point « Facts »,
validées et appliquées le 2026-12-28 :

- toute règle générale (« seul », « toujours », « jamais », « X veut dire Y ») est confrontée à
  un contre-exemple cherché exprès, sinon elle est restreinte au cas testé ;
- une source lue par un sous-agent ne suffit pas : la session relit elle-même le passage qui
  appuie la phrase finale.
