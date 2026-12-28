# Étape 2 — relecture des 49 leçons

> 2026-12-28. Aucune leçon n'est modifiée. Données : `defauts.json` (176 défauts, avec
> citation, preuve, gravité du relecteur et gravité finale). Définitions et seuils :
> `cadrage.md`.

## 1. Résultat

| Mesure | Valeur |
|---|---|
| Leçons avec au moins un G1 de contenu | **22 sur 49 (45 %)** |
| Seuil le plus haut du cadrage | 13 : **étapes 3 et 4 justifiées** |
| Défauts retenus | 172 : 37 G1, 82 G2, 53 G3 |
| Leçons sans aucun défaut trouvé | 3 (dbt 0004, HTTP 0002, Docker 0002) |
| Rappel sur les défauts connus | 8 sur 13 : ces chiffres sont un **minimum** |

Le résultat ne tient pas aux cas limites : en retirant les 6 leçons les plus discutables, il
en reste 16.

## 2. Où sont les défauts

| Classe | G1 | G2 | G3 |
|---|---|---|---|
| `fait` | **28** | 39 | 9 |
| `quiz` | 5 | 14 | 2 |
| `sortie` | 3 | 10 | 8 |
| `lien` | 1 | 8 | 15 |
| `terme` | 0 | 8 | 11 |
| `compte` | 0 | 2 | 8 |
| `ordre` | 0 | 1 | 0 |

**Le défaut grave typique n'est pas une commande qui échoue, c'est une explication fausse
autour d'une commande qui marche.** L'étape réussit, donc rien n'alerte l'apprenant.
Trois des quatre points de « Check Before Delivery » visent des classes sans aucun G1.

## 3. Les 3 leçons postérieures à « Check Before Delivery »

| Leçon | G1 | G2 | G3 |
|---|---|---|---|
| Go 0001 | 2 | 2 | 1 |
| PostgreSQL 0001 | 2 | 4 | 2 |
| TypeScript 0001 | 0 | 0 | 1 |

Deux sur trois ont un G1. Trop peu pour chiffrer la skill actuelle, mais rien ne montre que
le problème soit réglé. La leçon TypeScript, la plus propre, est celle dont les sorties ont
été exécutées avant d'être écrites et les citations tirées d'un fichier local. C'est un
indice, pas une preuve (n = 1).

La fiche `check-before-delivery` avait été validée le 26/10 sur la leçon Go, faute de
correction de Greg. Cette leçon contenait pourtant deux faits faux : l'absence de
correction par l'apprenant ne prouve pas l'absence de défaut.

## 4. Les G1, leçon par leçon

| Leçon | Ce qui est faux |
|---|---|
| Airflow 0001 | seul le DAG processor lirait les fichiers ; seule la task instance aurait un état ; les logs passeraient par l'API server |
| Airflow 0002 | `docker run … dbt --version` échoue (entrypoint) ; le worker n'aurait pas besoin de Postgres ; logs par l'Execution API |
| bash 0001 | `set -u` protégerait d'une variable vide |
| boucle agentique 0001 | `content[0].text` plante si le premier bloc est du *thinking* |
| coréen 0001 | [슴니다] partout, alors que les formes courantes donnent [씀니다] ; terminaisons « presque toutes » vocaliques ; les deux quiz captent le même clavier |
| dbt 0003 | `duckdb.cli()` n'existe pas (corrigé) |
| dbt 0006 | `group by` perdrait les NULL ; `FILTER` existerait dans BigQuery ; quiz invisible (corrigé) |
| dbt 0008 | « ×2 à chaque sync » : la croissance est linéaire |
| Docker 0001 | `depends_on` rendrait le nom `db` résoluble |
| git 0001 | `restore` et `reset --hard` « seules » pertes définitives ; reflog à 90 jours pour un commit abandonné (30 par défaut) |
| Go 0001 | constante « typée par sa valeur » ; binaire nommé d'après le dossier |
| HTTP 0001 | 501 défini à l'envers |
| kimball 0002 | un total recalculable depuis agent × jour (compte double les transferts) |
| kimball 0007 | l'audit compte comme propre une clé qui vient du CRM |
| kimball 0010 | la performance « jamais » un argument des surrogate keys |
| MCP 0001 | `stateless_http=True` activerait le mode 2026-07-28 ; les curls ne sont pas des requêtes 2026-07-28 |
| PostgreSQL 0001 | `pg_wrapper` choisirait `psql` selon le cluster ; la locale viendrait de la session |
| réseau 0001 | la première marche qui échoue « est » le diagnostic (faux si ICMP est filtré) ; mauvaise interface = silence (c'est un refus) |
| REST 0002 | champs perdus par `response_model` (corrigé) |
| REST 0003 | sans `refresh`, pas d'`id` |
| REST 0004 | teardown après la réponse même en cas d'exception |
| window functions 0002 | Oracle n'aurait pas `QUALIFY` (présent depuis 26ai) |

Le 37e G1 est de classe `lien`, donc hors décompte : REST 0002 attribue à Zalando #248 une
enveloppe `{items, total, limit, offset}` que la règle ne décrit pas.

## 5. À corriger chez toi, indépendamment de la skill

**33 des 37 G1 sont encore dans les leçons actuelles**, et certains ont été recopiés là où
tu révises :

- **Cartes Anki fausses** : HTTP « Que signifie un statut 501 ? » ; REST « Pourquoi
  `session.refresh(model)` » ; réseau, la cloze « jetés en route ». La carte MCP « Que
  répond le SDK v2 en mode par défaut » n'est vraie que sans l'en-tête
  `MCP-Protocol-Version`. Vérifié dans les fichiers JSON, pas dans Anki.
- **Fiches et glossaires** : dbt (`snapshots-scd2.md`, `marts.md`), git (`trois-zones.md`,
  `GLOSSARY.md`), MCP (`sdk-python-v2.md`), réseau, HTTP, Go, bash, glossaires Airflow et
  PostgreSQL. Recherche par mots-clés, donc liste sans doute incomplète.

## 6. Fiabilité

- **Rappel, 8 sur 13.** Retrouvés : `freshness`, `duckdb.cli()`, quiz dbt 0006, `-i` manquant,
  warm-up REST, « ordre », renvoi vers 0004, `agent_id`. Manqués : SLA non défini,
  `data_tests` ou `tests`, jointure asymétrique, dossier `snapshots/` à créer, chemin
  `~/learning`. Ce sont surtout des gênes d'apprenant : **les classes `terme` et `ordre`
  sont donc sous-mesurées**, et leurs zéros en G1 sont à prendre avec réserve.
- **Précision.** Les 37 G1 finaux ont été contrôlés une seconde fois : par exécution, par
  source primaire, ou par relecture du passage et de la preuve pour quatre d'entre eux
  (kimball 0007, les deux points de coréen sur la prononciation et le clavier, la boucle
  agentique). Aucun n'était inventé. 4 G1 ont été abaissés en G2 et 2 G2 relevés en G1.
- **Écarts au cadrage.** Le reclassement des G2 n'était pas prévu : il corrige une gravité
  mal appliquée, sans changer les définitions. Les G2 et G3 n'ont pas eu de contrôle par
  échantillon systématique : leurs nombres sont ceux des relecteurs.
- **4 défauts écartés** : liens vers des fichiers livrés quelques heures après la leçon,
  donc un effet de ma façon de copier les leçons.
- **Non contrôlé** : dbt exécuté, conteneurs, données du fil rouge, sons du coréen.
- **Relecteurs et contrôle sur le même modèle** (Opus 5.6) : une erreur partagée resterait
  invisible.

## 7. Suite proposée

1. **Corriger la skill d'abord** : fait le 2026-12-28 (`etape-1-audit.md` §6). Évaluer un
   texte dont le défaut est déjà connu aurait coûté deux fois.
2. **Étape 3**, sur les six graines de l'audit.
3. **Étape 4, moins chère que prévu** : la relecture de cette étape sert déjà d'instrument,
   à 0,31 USD par leçon. Le protocole serait de générer des leçons avec l'ancien et le
   nouveau texte, puis de compter les G1. Pour voir une baisse de 45 % à 22 % des leçons
   touchées, il faut environ 65 leçons par bras (puissance 80 %, seuil 5 %). Le coût dépend
   de celui d'une génération, inconnu : le mesurer sur 3 leçons avant d'annoncer un total.
4. L'étalonnage par Greg peut porter sur une dizaine de G1 de `defauts.json` (« d'accord ou
   non ») plutôt que sur dix leçons à noter en entier.
