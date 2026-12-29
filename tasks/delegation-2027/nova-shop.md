# Délégation par mandat — premier essai : `nova_shop`

> Ouvert le 2026-12-29 avec Greg. Projet : `~/Documents/de/nova_shop`, notes : `~/Documents/de/brief_nova_shop/notes/`.
> Rendu le **mercredi 6 janvier 2027**, sans soutenance orale.

## Finalité

1. **Livrer `nova_shop`.** C'est la priorité : en cas de conflit avec l'expérience, le rendu gagne.
2. **Préparer le projet final de Greg**, où le temps sera compté : savoir jusqu'où un travail peut être confié
   par objectif (*human near the loop*) sans perdre en robustesse.
3. Laisser un narratif pédagogique lisible après coup. C'est un point d'appui, pas le but : les skills
   d'apprentissage prennent le relais.

## Pourquoi un mandat

Depuis le 29/11, environ 31 % des messages de Greg (450 sur 1 452, tri par mots-clés) ne font qu'approuver une
étape. Ses interventions utiles portent sur le but, le budget et la méthode. Le mandat remplace la validation étape
par étape par un accord unique au départ : but, critères vérifiables, limites, cas de retour vers Greg, compte rendu.

## À régler dans le mandat (session de cadrage, dans `nova_shop`)

Fichier : `notes/04_mandat.md`, **deux pages au plus**. Les critères existent : les « C'est bon quand » de
`02_plan_execution.md`, phases 3 à 8. Ne pas les réécrire, y renvoyer.

- **Règle du « go »** : la lever pour les bases du projet (conteneur, port 5434), `docker compose` du projet, les
  branches `feat/*` et leurs PR. Amender `CLAUDE.md` du projet et `01_mode_de_travail.md`, qui l'exigent encore.
- **Restent interdits sans Greg** : fusion vers `main`, PostgreSQL local (5433), tout autre dépôt, lecture des secrets.
- **Effets sur le poste** à autoriser nommément : deux lignes dans la crontab (copie de l'ancienne avant), volume
  Docker du projet supprimé pour le rejeu depuis zéro.
- **Décisions ouvertes, en un seul tableau avec une recommandation chacune** : `adresse` dans `dim_client` ; clé de
  substitution ; noms des colonnes de validité ; suppressions dans la source ; déclenchement du DAG ; verrou ou
  tâches sérialisées pour `etl_log.csv` ; horloge unique ; périmètre de l'analyst ; noms des utilisateurs ;
  fréquences, format et conservation des sauvegardes ; indicateurs et cibles du SLA.
- **À fournir par Greg** : URL du webhook Discord dans `.env` ; commandes dbt hors enveloppe (`deps`,
  `docs generate`) ; définition SLA/SLO/SLI en 5 à 10 lignes, que le brief demande « avec ses mots ».
- **Retour vers Greg** seulement si : écart au brief, critère inatteignable, action hors périmètre, information que lui
  seul possède. Le point est noté et le reste avance. Après trois échecs sur un même critère : noter, passer à la suite.
- **PR empilées**, une par phase ; Greg fusionne dans l'ordre. `/code-review` avant chacune, comparée à la **branche de la
  phase précédente**, pas à `main`. Triage selon la règle globale (ADR-0019) : ses cas réservés à Greg le restent.
- **Narratif** : un chapitre par phase (`notes/narratif/`) : problème, notions, choix et compromis, erreurs
  rencontrées, 3 à 5 questions avec réponses repliées. Une décision va au journal, pas dans un ADR (track léger).

## Règles contraires à remplacer pendant le cadrage

Remplacer à la source, sans ajouter d'exception à côté : une seule règle en vigueur.

1. `CLAUDE.md` du projet : cycle tuteur/producteur, « go » obligatoire, merge et triage → renvoi au mandat.
2. `01_mode_de_travail.md` : statut « remplacé par `04_mandat.md` depuis la phase 3 », texte gardé comme historique.
3. `02_plan_execution.md` : le bilan de phase avec Greg devient un chapitre du narratif.
4. Mémoire de Claude pour le projet (`~/.claude/projects/-home-martin-Documents-de-nova-shop/memory/`) :
   `learning-over-deadline` et `greg-learning-pace` ne s'appliquent pas à `nova_shop` jusqu'au rendu, index
   `MEMORY.md` compris. Elles restent valables ailleurs.
5. `CLAUDE.md` global, **à ne pas modifier** : deux de ses règles imposent un arrêt. Le `CLAUDE.md` du projet y déroge
   nommément jusqu'au rendu : un test écrit d'abord n'attend pas la validation de Greg (« user validates it ») ; une
   exploration utile au mandat n'attend pas de feu vert (« wait for the go-ahead »). Le reste s'applique.
6. Contrôle : chercher « go », « valide », « triage », « tuteur » dans ces fichiers et dans `progress.md` ; aucune
   règle contraire au mandat ne reste.

## Déroulé

| Session neuve | Contenu | Date visée |
|---|---|---|
| 1 | Cadrage : mandat et tableau des décisions, validés une fois | 30/12 |
| 2 | Phase 3, entrepôt | 30-31/12 |
| 3 | Phase 4, Airflow (la plus risquée) | 31/12-01/01 |
| 4 | Phases 5 et 6, accès et sauvegardes | 02/01 |
| 5 | Phases 7 et 8, SLA et consolidation | 03/01 |
| — | Relecture de Greg, fusions, corrections | 04-05/01 |
| — | **Rendu** | **06/01** |

L'usage est doublé jusqu'au 3 janvier inclus. Si le retard s'accumule : les phases 3 à 6 d'abord, puis le SLA et la
consolidation réduits au minimum exigé par le brief (déjà prévu au plan, §3).

## Mesures (une ligne par session)

| Session | Arrêts vers Greg (cause) | Rattrapé par Greg | Défauts trouvés après coup | Critères tenus | Usage |
|---|---|---|---|---|---|

## Bilan, après le 6 janvier

- Quels arrêts étaient utiles, lesquels évitables ? Qu'a-t-il manqué au mandat ?
- Que reprendre pour le projet final, et que faut-il y ajouter ?
- Compte pour **un** cas sur les cinq de l'item 8 de `tasks/insights-actions.md`. Terrain très favorable (plan détaillé,
  valeurs attendues connues, aucune production) : un succès ici ne valide pas le mode autonome en général.
- D'ici là : ni nouvelle skill, ni nouvelle règle globale tirée de cet essai.
