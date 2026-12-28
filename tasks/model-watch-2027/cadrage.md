# Veille des modèles : mise à jour et dégradation — cadrage

> Ouvert le 2026-12-24. **Statut : directions envisagées, rien n'est décidé
> ni construit**, sauf la rétention des sessions (§4). À reprendre en janvier
> 2027. Suivi : `tasks/insights-actions.md`, « Ordre du jour reconduit »,
> item 12.

## 1. Ce que veut Greg

Suite de l'audit de novembre-décembre 2026 (`tasks/model-evolution-2026-11/`),
qui a rapproché le workflow des bonnes pratiques et d'un pilotage « near the
loop » : Greg garde les décisions de design et la prévention des actions
destructrices. Deux automatisations pour le début de 2027 :

- **D1 — Mise à jour du workflow** à chaque changement du modèle par défaut.
- **D2 — Détection des dégradations** : un outil de jugement lucide sur la
  qualité des productions. Trancher les polémiques n'est pas le but.

Greg a d'autres idées, non exprimées à cette date : à ajouter ici.

## 2. Faits établis le 2026-12-24

| Fait | Source |
|---|---|
| Opus 5.5 est resté le modèle par défaut 18 jours (04/12 → 22/12) | ADR-0018, contexte |
| La doc d'Opus 5.6 dit de garder les prompts d'Opus 5.5, sauf comportement observé | `L0-lectures-opus-5-6.md` §2 |
| L'effort `high` a été retenu pour Opus 5.5 ; les niveaux ne se valent plus tout à fait sur 5.6 | `L0-lectures-opus-5-6.md` §3, O1 |
| Presque tous les cas d'eval sont à 20/20 ou 10/10 : ils mesurent le respect de la procédure, pas la qualité du résultat | README des corpus |
| Un run coûte en général 0,10 à 0,60 USD | README des corpus |
| Le modèle de session est fixé par identifiant ; Claude Code se met à jour seul (canal `latest`) | `claude/settings.json` |
| Les trois dégradations d'avril 2026 venaient de Claude Code, pas de l'API ; l'une ne touchait que les sessions inactives depuis plus d'une heure | [compte rendu d'Anthropic](https://www.anthropic.com/engineering/april-23-postmortem) |

**Ce qu'un effectif permet de voir** (deux bras, 5 % de faux positifs, 80 % de
puissance) : passer de 90 à 80 % de réussite demande environ 200 runs par
bras ; avec 30 runs par bras, seul un écart d'environ 35 points se voit.

## 3. Proposition de Claude, à trancher

**Un seul banc, deux déclencheurs** : la sortie d'un modèle (D1), le temps ou
une alerte (D2). La mesure s'automatise, la décision reste à Greg.

### D1 — mise à jour

| Étape | Qui |
|---|---|
| Détecter la sortie d'un modèle | à trouver : la routine mensuelle ne suffit pas (ci-dessous) |
| Rejouer une douzaine de cas clés, ancien modèle contre nouveau | script, coût plafonné ; 20 à 30 USD, estimation hors juges |
| Résumer les écarts et les nouveautés de la doc | Claude |
| Changer le modèle, réécrire ou supprimer une règle | Greg |

**Détection** (2026-12-28) : la routine mensuelle peut prévenir avec presque un
mois de retard, or Opus 5.5 n'est resté le modèle par défaut que 18 jours.

**Quoi lire ce jour-là** : les cinq pages du §1 de
`tasks/model-evolution-2026-11/L0-lectures-opus-5-6.md`, adresses adaptées au
nouveau modèle.

Sans écart, seul l'identifiant change. Refaire un audit complet à chaque
sortie est exclu : il a duré près d'un mois.

### D2 — dégradation

1. **Passif** : version de Claude Code, modèle, tokens, appels d'outils,
   corrections de Greg, extraits des vraies sessions. Signale un changement,
   pas forcément une baisse.
2. **Sentinelle** : une dizaine de tâches difficiles tirées de vrais bugs,
   notées par des tests cachés. Claude ne doit pas être le seul juge.
3. **Confirmation** : grosse campagne, sur alerte seulement, avec l'ancien
   modèle et l'ancienne version de Claude Code comme témoins.

Candidat déjà vu : `cruft update` qui perd la mise à jour en silence (PR #5 du
template Python). Matière voisine : corpus de travail délégué (item 8).

### Ordre proposé

1. Janvier : la sentinelle, limitée à dix tâches.
2. Prochaine sortie de modèle : dérouler D1 à la main, avec une checklist.
3. Ensuite seulement, automatiser D1.

**Condition d'arrêt proposée** : la sentinelle n'a éclairé aucune décision en
trois mois → la supprimer.

## 4. Déjà fait

- `cleanupPeriodDays` passé de 30 (défaut) à 180 jours, décision de Greg du
  2026-12-24. Les sessions d'avant le 2026-11-24 sont perdues. Retour à
  30 jours quand l'étage passif conservera ses mesures à part.

## 5. Questions ouvertes

- **Q1 — Alias de modèle.** Les agents `dbt` et `tech-watch` portent
  `model: opus`, la command `/catchup` porte `model: haiku`. Un alias suit les
  nouvelles versions. E8 (2026-12-04) a gardé `opus` pour les deux agents,
  mais le modèle de session est passé à un identifiant fixe le 2026-12-22 :
  les deux choix ne sont plus alignés. Options : identifiant fixe partout, à
  changer lors de D1 (avis de Claude) ; ou alias assumé, donc bascule sans
  rejeu.
- **Q2 — Mises à jour de Claude Code.** Rester sur `latest` et noter la
  version, ou passer sur un canal plus lent ?
- **Q3 — Effort sur Opus 5.6.** Garder `high` par défaut, ou le comparer à
  `medium` sur des tâches qui les départagent ?
- **Q4 — Tâches de la sentinelle.** Lesquelles, et dans quels dépôts ?
- **Q5 — Budget** par sortie de modèle et par mois.
