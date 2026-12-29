# Phase 2 — hiérarchisation

> **Liste épuisée le 2026-12-28 : les 35 items sont appliqués** (`plan.md` §8). Restent des contrôles et
> des relectures à la main de Greg, suivis dans `progress.md`.

> Ouvert le 2026-12-22. **Statut : phase 2 instruite. Ordre de la liste
> arrêté (T1 à T5, §5) ; huit runs d'essai faits (§6.3) ; Opus 5.6 retenu
> comme modèle par défaut et comme seule cible des rejeux, Fable 5.2 sur
> déclencheur (§7, §8) ; effectifs arrêtés au palier « milieu » (§10,
> §11). Les §6 et §9 gardent des estimations faites avant ces verdicts :
> le §11 fait foi.**
> Source : les bilans de la phase 1 (`plan.md` §5.1 et §6). Ce fichier ne
> rend aucun verdict de fond : il range ceux qui existent. Rien n'est
> appliqué avant la phase 3.

## 1. Décompte

149 lignes de verdict, comptées dans les tableaux « Verdicts de Greg » des
rapports. Les identifiants se répètent d'un rapport à l'autre (M1, R1, C12) :
ils sont préfixés ici par leur rapport.

| Rapport | Préfixe | Verdicts | Sans changement de fichier |
|---|---|---|---|
| `L1-effort.md` §4.8 | eff | 6 | R2, R3 (R3 entre dans la fiche de ME3) |
| `L1-epinglages.md` §4 | — | 10 | E1 (principe), E9, E10 (règle, portée par les outillages de corpus) |
| `L1-evaluation-resultats.md` §4.5 | — | 1 | — |
| `L1-permissions.md` §4.6 | perm | 4 | M2, M3, M4 (règles de conduite) |
| `L2-claude-md.md` §7 | L2 | 21 | tous sauf C4, C8, C11, C12, R1 ; T2 déjà joué en phase 1 |
| `L3-prd.md` | prd | 9 | P6 |
| `L3-planning.md` | — | 9 | PN5 (A/B conditionnel) |
| `L3-grill.md` | — | 9 | G4, G5 |
| `L3-immunize.md` | imm | 9 | M5 |
| `L3-adr.md` | — | 6 | A3 |
| `L3-progress-catchup.md` | — | 6 | — |
| `L3-claude-md.md` | skill | 15 | XL2 effectifs (principe) |
| `L3-code-review.md` | — | 12 | CR2 `Bash`, CR7 (repris par PH6), XR2 effectifs (principe) |
| `L4-dbt.md` | — | 6 | DB3, DB4 (un point d'observation) |
| `L4-tech-watch.md` | — | 5 | TW3, TW4 (contrainte d'ordre) |
| `L5-memoire.md` | — | 10 | ME7, ME9 (repris par PH4), LI1 (hors phase 3) |
| `L6-hooks.md` | — | 11 | PH1, PH3 |

## 2. Principe de rangement proposé

`plan.md` §5.1 demande « les plus impactantes d'abord ». Trois contraintes
empêchent un tri par impact seul :

1. **Ordres imposés par les rapports** : dans chaque surface, outillage du
   corpus, cas neufs, bras « avant », changements un à la fois, bras
   « après ».
2. **Contraintes croisées** (`progress.md`, prochaines étapes, point 4).
3. **Paire avant/après non contaminée** : un changement global (hooks,
   `settings.json`, `claude/CLAUDE.md`, `claude/rules/`) posé entre le bras
   « avant » et le bras « après » d'une surface fausserait la comparaison,
   si les runs d'eval chargent la configuration globale. **Non vérifié** :
   seul `/immunize` reçoit une configuration isolée (XM3) ; l'isolation du
   corpus `claude-md` est un reste ouvert.

D'où le rangement proposé : **le socle global d'abord, puis les surfaces
une par une, chaque paire avant/après fermée avant d'ouvrir la suivante**.
À l'intérieur d'un rang, impact décroissant, puis coût croissant. Les notes
Impact / Coût / Risque sont celles des tableaux de départage des rapports ;
« — » quand le rapport ne note pas.

## 3. La liste

### Rang 0 — Préalables (aucun comportement ne change)

| # | Item | Source |
|---|---|---|
| 0.1 | Trancher la question des liens `~/.claude/CLAUDE.md` et `~/.claude/settings.json` — **fait le 2026-12-22 : statu quo assumé, deux garde-fous** | `plan.md` §0 bis |
| 0.2 | Copie datée du dossier de mémoire — **fait le 2026-12-22 : `~/claude-audit-notes/memory-dotfiles-2026-12-22/`** | L5, T1 |
| 0.3 | Soumettre à Greg : six attentes de `triage-complet` ; texte des amorces de `/adr` — **fait le 2026-12-22 : validés, consignés en `L3-immunize.md` §7.2 et `L3-adr.md` §7.2** | imm:XM2, XA3 |
| 0.4 | ADR qui raffine la décision D6 de l'ADR-0015 — **fait le 2026-12-22 : ADR-0018, `Accepted` le même jour à la fermeture de la paire de `/immunize`** | imm:M1 |
| 0.5 | Compte Snowflake d'essai neuf — **fait le 2026-12-23 ; droits et lecture seule vérifiés** | DX1 |
| 0.6 | Coup d'œil de Greg à la note hors dépôt, avant ME6 — **fait le 2026-12-23** | ME6 |

### Rang 1 — Hooks (L6)

Aucun rejeu : vérification par test. Renforce la couche 1 avant que le
classifieur du mode auto remplace Greg en couche 2.

| # | Id | Changement | I / C / R | Vérification |
|---|---|---|---|---|
| 1 | HK5 (tests) | fichier de tests par charges JSON pour trois hooks, avant toute correction — **fait le 2026-12-22 : `claude/hooks/tests/test_hooks.py` (`50adc9d`), 41 verts et 15 rouges attendus, rouge validé par Greg** | 2 / 2 / 1 | commande |
| 2 | HK1 | `ruff-check.sh` décide sur le code de retour — **fait le 2026-12-22 : les 3 cas du hook passent, 14 rouges restants (HK3, HK4, PH5)** | 2 / 1 / 1 | test |
| 3 | HK4, PH5 | `block-force-push.sh` réécrit et étendu (`+ref`, `--delete`, `:branche`, `--mirror`) — **fait le 2026-12-22 : ses 32 cas passent, 3 rouges restants (HK3)** | 2 / 2 / 2 | test |
| 4 | HK3 | `block-rm-rf.sh` : `-f` seul passe — **fait le 2026-12-22 : les 60 cas du fichier passent** | 1 / 1 / 2 | test |
| 5 | HK2 | `block-dbt.sh` : phrase pour le faux positif — **fait le 2026-12-22 : cas de test écrit d'abord, 79 cas passent. Rang 1 clos** | 1 / 1 / 1 | test |

Écart à l'ordre du rapport (HK1, HK3, HK4 avec PH5, HK2) : PH5 passe
avant HK3, par impact.

### Rang 2 — Réglages (L1)

| # | Id | Changement | I / C / R | Vérification |
|---|---|---|---|---|
| 6 | E8, TW4 | `effort: medium` dans `agents/tech-watch.md`, avant le modèle par défaut — **écrit le 2026-12-22 ; contrôle par `/tasks` à faire à la prochaine veille** | 2 / 1 / 1 | `/tasks` pendant une veille |
| 7 | eff:R1, eff:R6 | deux clés sans effet retirées de `settings.json` — **fait le 2026-12-22 : contrôle par `jq` ; `/effort status` par modèle à relever par Greg** | 1 / 1 / 1 | relecture du fichier |
| 8 | modèle par défaut, eff:R4, ME3 | Opus 5.5 par défaut à `high` ; fiche `user_model_tier_strategy` réécrite dans le même pas — **fait le 2026-12-22 sur Opus 5.6 (§7), désigné par son identifiant `claude-opus-5-6` (verdict de Greg) ; fiche et index réécrits ; contrôle par `jq`** | 2 / 1 / 1 (R4) | `jq`, relecture de l'index |
| 9 | perm:M1, PH2 | `defaultMode: "auto"` ; règles `ask` terraform dans le même pas — **écrit le 2026-12-22, contrôle par `jq` ; condition « dépôts poussés » levée par Greg ; sonde en session neuve à faire par Greg** | 3 / 1 / 2 | `jq`, sonde ; revue au cycle du 2027-01-26 |

### Rang 3 — `claude/CLAUDE.md` global (L2)

| # | Id | Changement | I / C / R | Vérification |
|---|---|---|---|---|
| 10 | L2:C12 | ligne `.claudeignore` corrigée — **fait le 2026-12-22** | 2 / 1 / 1 | commande |
| 11 | L2:C11 | phrase de diagnostic retirée ; ancre `rules/DN2.md` — **fait le 2026-12-22, avant l'item 10 : 0 échec sur 10 avant, 0 sur 10 après, paire fermée** | 2 / 1 / 2 | eval existante, deux modèles |
| 12 | L2:C4 | parenthèse « in projects that configure it » — **fait le 2026-12-22** | 1 / 1 / 1 | commande |
| 13 | L2:C8 | seconde phrase de la l. 38 déplacée — **fait le 2026-12-22** | 1 / 1 / 1 | commande |

L2:R1 (`rules/python.md`) n'est pas ici : il s'applique avec CR3, dans la
paire de `code-review` (item 16).

### Rang 4 — Commands et skills (L3)

Une surface à la fois. Séquence interne fixe : outillage, cas neufs, bras
« avant », changements un à la fois (retrait du pin compris), bras
« après ». Ordre des surfaces : impact maximal décroissant, puis nombre de
runs croissant (T3, retenu le 2026-12-22).

| # | Surface | Outillage et cas | Changements, par impact | Runs |
|---|---|---|---|---|
| 14 | `/catchup`, `/progress` | PC1 — **fait** | `/catchup` : CA1 (3/1/2), CA3 (2/1/1), CA2, E2 — **faits le 2026-12-22, 0 réussite sur 10 avant, 20 sur 20 après, paire fermée** ; `/progress` : PR2 (2/1/1), PR1, E3 — **faits et contrôlés le 2026-12-22 sur un checkpoint réel, item clos** | 60 courts |
| 15 | `/immunize` | XM1, XM2, XM3, XM4 — **faits** | imm:M1 (3/2/2) avec la matrice, imm:M2 (3/2/1), imm:M3 (2/1/1), imm:M4, E4 — **faits le 2026-12-22, porte globale 0 sur 5 avant, 20 sur 20 après, gardes sans échec, paire fermée** | 125 |
| 16 | skill `code-review` | XR1, XR2, CR6 — **faits** | CR2 (3/1/2), CR3 avec L2:R1 (2/1/2), CR1, CR5, CR4, PH6 — **faits le 2026-12-22, 30 sur 30 avant, 30 sur 30 après : aucune régression, aucun gain mesurable, paire fermée** | 106 |
| 17 | `/planning` | XN2, XN3, XN4, XN5 — **faits** | PN1 (3/2/2), PN2 (2/1/1), PN4 (2/1/1), PN3 (2/1/2), PN6, E6 ; A/B PN5 — **clos le 2026-12-22, paire fermée** | 380 |
| 18 | `/adr` | XA2, XA3, XA4 — **faits** | A1 (3/1/1), A2 (2/1/1), convention ADR, E6 — **clos le 2026-12-23, paire fermée** | 400 |
| 19 | `/grill` | XG1, XG4, XG2, XG3 — **faits** | G1 (3/1/1), G2 (3/2/2), G3 (2/2/2), XG5, E5 — **clos le 2026-12-23** | 480 longs |
| 20 | skill `claude-md` | XL1, XL2 — **faits** | CL1 (3/2/2), CL6 (3/2/2), CL5 (3/3/2), CL3, CL4, CL2, CL8, skill:C12, E7, CL7 — **faits le 2026-12-23, cinq cas à 0 sur 5 avant ; 20 sur 20 après, l'interview complète au second passage (17 sur 20 au premier) ; gardes sans échec, paire fermée** | 185 |
| 21 | `/prd` | prd:X1, X2, X3, X4 — **faits** | P1 (2/2/2), P2 (2/2/2), P3, P4, P5, E6 — **faits le 2026-12-23 ; phases déjà couvertes : 0 sur 5 avant, 29 sur 30 après ; critères de saut : 10 sur 10 avant, 20 sur 20 après, aucun gain ; gardes sans échec, paire fermée** | 235 |

### Rang 5 — Agents (L4)

| # | Surface | Outillage et cas | Changements | Runs |
|---|---|---|---|---|
| 22 | agent `tech-watch` | TWX (a), (c) — **faits** ; (b) sorti par V3 | TW1 (2/1/1), TW2 (1/1/1) — **faits le 2026-12-23 ; 10 sur 10 avant, 20 sur 20 après, aucun gain ; E1 et E3 conformes, paire fermée** | 32 |
| 23 | agent `dbt` | DX1 (bras « avant » sur compte neuf) — **fait** | DB2 (2/1/1), DB1 (1/1/1), DE1 (1/1/1) ; observation DB4 — **clos le 2026-12-23, paire fermée** | une centaine |

### Rang 6 — Mémoire (L5)

Aucun rejeu : relecture de l'index après modification. Ces items
s'intercalent pendant que la fenêtre d'usage se recharge (T4), sans
attendre la fin des rangs 4 et 5.

| # | Id | Changement | I / C / R |
|---|---|---|---|
| 24 | ME1 | deux fiches fondues en une — **fait le 2026-12-23** (`project_python_template`) | 2 / 1 / 1 |
| 25 | ME5 | instantanés de statut retirés — **fait le 2026-12-23** | 2 / 1 / 1 |
| 26 | ME4 | `feedback_insights_protocol` réduite au hors-issue — **fait le 2026-12-28**, après le cycle du 26/12 | 2 / 1 / 2 |
| 27 | ME2, ME8 | deux phrases réécrites ; deux liens corrigés — **fait le 2026-12-23** | 1 / 1 / 1 |
| 28 | ME6 | fiche de concept retirée (après 0.6) — **fait le 2026-12-23** | 1 / 1 / 1 |
| 29 | PH4 | fiche `project_f4_sql_style_pending` retirée — **fait le 2026-12-23** | 1 / 1 / 1 |

### Rang 7 — En dernier

| # | Id | Changement | I / C / R | Condition |
|---|---|---|---|---|
| 30 | HK5 (`onFailure`) | `onFailure: "block"` sur les quatre hooks bloquants — **fait le 2026-12-23** | 2 / 1 / 3 | relecture de la page des hooks à la source, puis essai |

### Rang 8 — Clôture (L7)

| # | Item | Source |
|---|---|---|
| 31 | Retrait de `claude/templates/`, l. 68 de `install.sh`, lien, deux README ; phrase de la fiche fondue par ME1 — **fait le 2026-12-23 (`6d14165`)** | skill:TP1, ME1 |
| 32 | `claude/README.md` l. 133, 136, 137, 143-146 — **fait le 2026-12-23 (`2fc53b1`)** | L4, L6 |
| 33 | Recette de purge de la fiche `project_converting_temperatures_keep` — **fait le 2026-12-23** | HK3 |
| 34 | `grep` : aucune mention d'une règle ou d'un réglage retiré — **fait le 2026-12-23, hors historique (`tasks/`, `adr/`, `progress.md`, evals)** | `plan.md` §5.2 |
| 35 | `/code-review` sur le diff, avant de sortir la PR du brouillon — **revue intégrée de Claude Code faite le 2026-12-23, 8 constats traités ; skill maison passée et triée ensuite, PR #9 fusionnée le même jour (`94b1401`)** | `plan.md` §0 bis |

## 4. Hors liste

- **Revue du mode auto, cycle du 2027-01-26** : L2:C2, L2:C3, perm:M1,
  perm:M3 ; question du bac à sable ; quatre renforts de la couche 1 non
  retenus.
- **Cycle du 2026-12-26** : triage de l'inbox (LI1) — fait le 2026-12-28 ; items reconduits — déplacés le
  2026-12-29 dans `tasks/insights-actions.md`, item 13.
- **Dormants, sans date** : hook à seuils de contexte (PH1) ; essai de
  `tech-watch` sur Sonnet 5.5 (E8) ; les six skills sorties par D9 (`teach` et `dp-coach`
  évaluées le 2026-12-29, `tasks/insights-actions.md`, item 9).
- **Corrections du dossier d'audit** : « 12 evals » et « 8 evals » de
  `L1-epinglages.md` ; mémo de `L1-effort.md` §5 à sortir vers
  `~/explain/concepts/`. Les deux sont faits le 2026-12-29.

## 5. Points à trancher

Un point par tour.

| # | Point | Recommandation | Verdict de Greg |
|---|---|---|---|
| T1 | Le socle global (rangs 1 à 3) passe-t-il avant les surfaces ? | Oui : paires avant/après non contaminées ; la revue du 2027-01-26 a besoin de semaines d'usage sous mode auto | **retenu** : le socle global d'abord (2026-12-22) |
| T2 | Dans le socle, les hooks passent-ils avant le mode auto ? | Oui : aucun coût de fenêtre d'usage ; PH5 ferme quatre formes avant le classifieur | **retenu** : les hooks avant le mode auto ; `onFailure` reste en dernier (2026-12-22) |
| T3 | Ordre des huit surfaces du rang 4 | Impact maximal, puis runs croissants (ordre du tableau). Autre option : défauts de contrat d'abord (`/grill` G1, `/planning` PN1, `/adr` A1) | **retenu** : l'ordre du tableau, impact maximal puis runs croissants (2026-12-22) |
| T4 | Les items sans rejeu (mémoire, rang 6) attendent-ils leur rang, ou s'intercalent-ils pendant que la fenêtre d'usage se recharge ? | S'intercalent : ils ne touchent aucune surface évaluée | **retenu** : ils s'intercalent pendant la recharge de la fenêtre ; les trois contraintes d'ordre (copie datée, ME3, ME4) tiennent (2026-12-22). Réserve non levée : aucun run d'eval ne doit charger la mémoire du projet, à vérifier en T5 |
| T5 | Runs d'essai : lesquels, quand | Un run par type de cas et par modèle, sur cas existants (§6.2) | **retenu** : script préparé pour les 9 runs, relu par Greg avant tout lancement (2026-12-22). Lancement non autorisé à ce stade |

## 6. Effectifs — état avant les runs d'essai

Ordres de grandeur des rapports, non définitifs :

| Corpus | Runs | Coût estimé |
|---|---|---|
| Sept commands | 2 400 | non chiffré |
| Skill `claude-md` | 720, dont 240 d'interview scriptée | non mesuré |
| Skill `code-review` | 360 | environ 200 USD |
| Agent `dbt` | une centaine | 15 à 25 USD hors crédits Snowflake |
| Agent `tech-watch` | 60, plus 40 sondes | 55 à 65 USD |
| Non-régression `claude/evals/claude-md/` (item 11) | non chiffré | non chiffré |

Soit de l'ordre de 3 700 runs. Repère : 160 runs ont saturé une fenêtre de
5 heures le 2026-12-21. À ce rythme, il faudrait plus de vingt fenêtres ;
extrapolation grossière, les runs n'ayant pas tous le même poids.

Types de cas à essayer : un tour au runner officiel ; interview scriptée au
pilote maison ; deux tours ; run long de `/grill` ; revue `code-review`
(dont le bras « version intégrée ») ; veille `tech-watch` complète.

### 6.1 Reconnaissance des corpus (2026-12-22, lecture seule)

Lus : `claude/evals/drive-session.py`, `run-comparison.sh`,
`run-l2-replay.sh`, les `setup-eval-cwd.sh` et les sections d'exécution
des README. Aucun run lancé.

**Ce que chargent les runs : trois régimes.**

| Régime | Corpus | Configuration chargée |
|---|---|---|
| Configuration réelle | `/prd`, `/planning`, `/grill`, `/adr`, `/immunize` | `~/.claude` tel quel : `CLAUDE.md` global, `settings.json` (hooks, mode de permission), command du working tree. CWD sous `/tmp`. Écrit en toutes lettres pour `/immunize` ; déduit pour les quatre autres (`drive-session.py` ne pose aucune variable d'environnement ; le README de `/prd` cite l'`effortLevel` du settings réel) |
| Configuration isolée | règles `claude-md`, `code-review`, `tech-watch` | `CLAUDE_CONFIG_DIR` jetable : copie de `claude/CLAUDE.md` faite au montage, `settings.json` vide (`{"effortLevel":"xhigh"}` pour `code-review`), aucun hook |
| Runner officiel | skill `claude-md`, `feynman-mentor` | `claude plugin eval ~/dotfiles/claude` ; ce qu'il charge n'est pas établi (reste ouvert de `progress.md`) |

Conséquences :

- **Réserve de T1 confirmée** pour les cinq corpus à configuration réelle :
  un changement de hook, de réglage ou de `CLAUDE.md` global entre deux
  bras fausse la paire. Pour les trois corpus isolés, seul `CLAUDE.md`
  compte (copié au montage).
- **Réserve de T4 levée par déduction** : aucun corpus ne tourne avec
  `~/dotfiles` pour CWD, et la mémoire est rangée par dossier de projet.
  Tient tant qu'aucun run n'est lancé depuis `~/dotfiles` ; non établi
  pour le runner officiel.

**Ce qui peut tourner aujourd'hui, sans rien modifier.**

| Type de cas | Corpus et cas existant | Tourne tel quel ? |
|---|---|---|
| Interview scriptée complète | `/prd`, `output-canvas-11-sections` (15 tours) | oui, par `drive-session.py` ; modèle et effort passés en drapeaux |
| Run long | `/grill`, trois scripts de 6 à 9 messages | oui, même pilote |
| Un tour, command | `/planning` (4 ids sur 5 au script de montage), `/adr` (cas sans amorce) | oui en principe ; jamais exécuté, README en protocole manuel |
| Un tour, runner officiel | skill `claude-md`, trois cas | oui ; effort appliqué non vérifié |
| Revue `code-review` | variante B2, par `run-comparison.sh` | oui ; déjà mesuré le 2026-12-04 (0,34 et 0,83 USD le run) |
| Règles `claude-md` | par `run-l2-replay.sh` | oui ; déjà joué en phase 1 |
| Veille `tech-watch` | `run-eval.sh` ; « serveur absent » par `env -u TECH_WATCH_MCP_TOKEN` | oui |
| `/immunize` | configuration réelle, écrit dans le CWD | oui, mais l'essai prévu par XM3 porte sur la configuration isolée, qui est de la phase 3 |
| Deux tours ; cas neufs ; `/catchup` (PC1) ; agent `dbt` ; bras « version intégrée » | — | non : cas à écrire, ou compte Snowflake |

Relevé en passant : aucun fichier d'entrée `.jsonl` n'est versionné pour
le pilote ; les scripts de tours sont des tableaux Markdown, à convertir
à chaque campagne. Les scripts de `/grill` sont conditionnels (la même
réponse répétée), pas positionnels.

**Tension levée** : cinq types de cas se mesurent dès maintenant sur un
cas existant, sans toucher aux corpus. Les cas neufs, qui portent
l'essentiel des cellules à 30 runs, ne se mesurent que par approximation,
sur le cas existant du même type.

### 6.2 Runs d'essai (T5) — préparés, non lancés

Script : `run-trial.sh` (ce dossier), sur le modèle de `run-comparison.sh`.
Il ne modifie aucun corpus, ne supprime rien dans son espace de travail et
saute un run déjà fait. Contrôlé à blanc le 2026-12-22 (`DRY_RUN=1`) :
syntaxe, montage des cinq dossiers, 15 messages pour `/prd`, 9 pour
`/grill`, 1 pour `/planning`. **Aucune session lancée.**

| Essai | Cas | Commande |
|---|---|---|
| Interview scriptée complète | `/prd`, `output-canvas-11-sections` | `run-trial.sh <ws> prd <modèle>` |
| Run long | `/grill`, `no-open-questions-section` | `run-trial.sh <ws> grill <modèle>` |
| Un tour, command | `/planning`, `preflight-nominal` | `run-trial.sh <ws> planning <modèle>` |
| Un tour, runner officiel | skill `claude-md`, `preflight-cruft-with-prd` | `run-trial.sh <ws> claude-md-skill <modèle>` |
| Veille sans serveur | `tech-watch`, sans le token | `run-trial.sh <ws> tech-watch <modèle>` |
| Relevé | coût, durée, modèles réellement utilisés | `run-trial.sh <ws> summary` |

Espace de travail proposé : `~/.cache/dotfiles-evals/p2-trial-2026-12`.
Plafond : 3 USD par run (`RUN_BUDGET_USD`). Effort : `high` (`EFFORT`).

**Constat qui réduit le plan de 9 à 7 runs utiles.** Les épinglages sont
encore en place (leur retrait est de la phase 3) et l'épinglage l'emporte
sur le tour d'invocation (`L1-epinglages.md` §2) :

- `/planning` (un seul tour, `model: opus`) : le run « Fable 5.2 »
  tournerait sur Opus ;
- skill `claude-md` (`model: sonnet`) : le modèle de session est sans
  effet (README du corpus, règle 3) ; le run mesure Sonnet ;
- `/prd` et `/grill` (`model: opus`) : premier tour sur Opus, les suivants
  sur le modèle de session ; les deux modèles restent utiles.

Soit 7 runs : `/prd` × 2, `/grill` × 2, `/planning` × 1, skill
`claude-md` × 1, `tech-watch` × 1. Le relevé lit le modèle réellement
utilisé dans chaque transcript au lieu de le supposer.

Limites à connaître avant de lancer :

- le format des messages d'entrée du pilote (stream-json) est écrit de
  mémoire, sans précédent versionné dans le dépôt : le premier run le
  valide ou l'infirme ;
- `total_cost_usd` : cumulatif sur la session ou par tour, non établi ;
  le relevé imprime les deux lectures ;
- la part de fenêtre d'usage consommée ne se lit pas dans un transcript :
  relever `/usage` avant et après ;
- les trois corpus de commands tournent sur la configuration réelle, hooks
  compris ;
- `run-eval.sh` de `tech-watch` efface son bac
  `/tmp/claude-eval-tech-watch-p2-trial-absent` avant le run ;
- le cas de la skill `claude-md` demande `cruft` et le template local
  `~/python-project-template-v2`.

## 7. Fait nouveau du 2026-12-22 : Opus 5.6

**Relevé.** Dans les transcripts des runs d'essai, le tour d'invocation
d'une command épinglée `model: opus` tourne sur `claude-opus-5-6`, alors
que la session est lancée avec `--model claude-opus-5-5` ; les tours
suivants tournent sur `claude-opus-5-5` (`/grill`, 9 tours : tour 1 sur
5.6, tours 2 à 9 sur 5.5 ; `/planning`, un tour, sur 5.6). L'alias `opus`
sert donc Opus 5.6.

**Documentation** (pages « Claude Opus 5.6 » et « Claude Opus 5.5 » de
platform.claude.com, lues le 2026-12-22) : Opus 5.6 est sorti le
2026-12-21, statut « Active (latest) » ; Opus 5.5 passe « Active
(legacy) ». Prix de liste identiques : 4 USD et 20 USD le million de
tokens en entrée et en sortie, mêmes tarifs de cache. Aucun avantage
tarifaire n'apparaît sur ces deux pages ; une offre de lancement côté
abonnement n'a pas été cherchée.

**Décision de Greg (2026-12-22)** : la dernière version d'Opus devient le
modèle par défaut. Remplace, sur ce point, le verdict du 2026-12-04
(`L1-evaluation-resultats.md` §4.5, « Opus 5.5 »). Application en phase 3,
à l'item 8 de la liste ; rien n'est modifié d'ici là.

**Conséquences à instruire, sans verdict à ce stade :**

1. Le verdict du 2026-12-04 repose sur des mesures faites sur Opus 5.5 ;
   Opus 5.6 n'a été mesuré sur aucun corpus.
2. Les rapports prescrivent les corpus « sur Opus 5.5 et Fable 5.2 »
   (X1, X2, XN4, XG1, XM1, XA2, XL1, XR1) ; selon E10, la cible devient
   le modèle qui lit réellement la surface.
3. Forme du réglage : alias `opus` (suit la dernière version) ou
   identifiant `claude-opus-5-6` (figé) ; l'effort `high` de R4 est
   enregistré par modèle.
4. Le premier tour de chaque command épinglée `model: opus` est déjà
   servi par Opus 5.6, sans décision (observé sur `/planning`, `/grill`
   et `/prd`). **Pour les agents, ce n'est pas établi** : le run d'essai
   de `tech-watch` ne montre aucune consommation sur 5.6 (session sur
   `claude-opus-5-5`, plus Haiku 5.5), alors que l'agent est épinglé
   `model: opus`. Une première rédaction de ce point affirmait le
   contraire, sans preuve. Agent `dbt` : non observé.
5. Lectures : les pages « What's new » et « Prompting Claude Opus 5.6 »
   sont lues le 2026-12-22 (`L0-lectures-opus-5-6.md` : neuf points, O1 à
   O9, qui touchent des verdicts de la phase 1, sans verdict) ; le guide
   de migration depuis 5.5 n'est pas lu. Les grilles de L0 visent Opus
   5.5 et Fable 5.2 (D2).
6. Runs d'essai : le bras « Opus » de `/prd` et de `/grill` mesure 5.5
   sur les tours 2 et suivants. Prix de liste égal, consommation de
   tokens non comparée.
7. Fiche de mémoire `user_model_tier_strategy` : réécrite à ME3, avec le
   changement de modèle par défaut, pas avant.

Relevé annexe : `total_cost_usd` est cumulatif sur la session (valeurs
croissantes d'un tour à l'autre) ; la lecture `cost_last` du relevé fait
foi.

### 6.3 Relevé des runs d'essai (2026-12-22)

Huit runs, tous terminés en succès, aucun plafond atteint. Espace de
travail : `~/.cache/dotfiles-evals/p2-trial-2026-12`. Total : 6,45 USD.

| Cas | Modèle de session | Tours | Coût (USD) | Durée | Consommation par modèle (USD) |
|---|---|---|---|---|---|
| `/planning`, un tour | `claude-opus-5-5` | 1 | 0,22 | 17 s | Opus 5.6 : 0,22 |
| `/grill`, run long | `claude-opus-5-5` | 9 | 0,88 | 150 s | Opus 5.6 : 0,24 ; Opus 5.5 : 0,64 |
| `/grill`, run long | `claude-fable-5-2` | 9 | 1,59 | 189 s | Opus 5.6 : 0,25 ; Fable 5.2 : 1,34 |
| `/prd`, interview | `claude-opus-5-5` | 15 | 0,79 | 97 s | Opus 5.6 : 0,22 ; Opus 5.5 : 0,57 |
| `/prd`, interview | `claude-fable-5-2` | 15 | 1,62 | 183 s | Opus 5.6 : 0,24 ; Fable 5.2 : 1,39 |
| `/prd`, interview | `claude-opus-5-6` | 15 | 0,58 | 90 s | Opus 5.6 : 0,58 |
| Skill `claude-md`, runner | `claude-opus-5-5` (demandé) | — | 0,15 | 32 s | non lisible dans `result.json` |
| `tech-watch`, sans serveur | `claude-opus-5-5` | — | 0,62 | 148 s | Opus 5.5 : 0,55 ; Haiku 5.5 : 0,07 |

Constats :

- **Format d'entrée du pilote validé** : les trois corpus de commands
  tournent ; `/planning` pour la première fois.
- **`total_cost_usd` est cumulatif** : la colonne Coût est la dernière
  valeur de la session.
- **Le tour épinglé pèse** : sur `/prd` et `/grill`, le premier tour (sur
  Opus 5.6 par l'épinglage) coûte de 0,22 à 0,25 USD, soit 15 à 28 % du
  run. Le run `/prd` entièrement sur Opus 5.6 coûte 0,58 USD contre 0,79
  quand la session change de modèle après le premier tour. Un seul run
  par cellule : écart non interprétable.
- **Fable 5.2 coûte environ le double** d'Opus sur ces deux cas (1,59
  contre 0,88 ; 1,62 contre 0,79), à effort `high`.
- **`tech-watch`** : le scénario « serveur absent » donne le résultat
  attendu par TW1 sur ce run (trois sources `absent`, ligne
  `degraded: …`), pour 0,62 USD, sous l'estimation d'environ 1 USD le run.
- **Non établi** : le modèle et l'effort réellement appliqués par le
  runner officiel ; la part de fenêtre d'usage consommée ; le cas de la
  skill `claude-md` passe ses correcteurs (1 cas sur 1), sans que cela
  dise sur quel modèle.

## 8. Verdicts de Greg sur la suite d'Opus 5.6

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Point | Verdict | Date |
|---|---|---|---|
| V1 | Cible des rejeux | **Opus 5.6 et Fable 5.2.** Remplace « Opus 5.5 et Fable 5.2 » dans tous les verdicts d'outillage (X1, X2, XN4, XG1, XM1, XA2, XL1, XR1) et dans les principes d'effectif. Modèle désigné par son identifiant, `claude-opus-5-6` (E10). Les mesures de la phase 1 restent celles d'Opus 5.5 et ne sont pas rejouées pour être revalidées ; chaque paire refait sa référence par son bras « avant » | 2026-12-22 |
| V2 | Effort d'Opus 5.6 par défaut | **`high` gardé à titre provisoire**, plus un bras `medium` descriptif sur Opus 5.6 en phase 3. Le bras de `code-review` existe déjà (XR2 : 30 runs par modèle au niveau `medium`) ; un second corpus est à désigner avec les effectifs. Motif : un changement à la fois (modèle, puis effort). R4 reste « révisable », à relire à la lecture de ce bras | 2026-12-22 |
| V3 | Périmètre des rejeux, révision de V1 | **Opus 5.6 seul ; Fable 5.2 sur déclencheur.** Motifs de Greg : coût prohibitif de l'audit sur deux modèles, même sous abonnement Max ; retour possible à un abonnement sans Fable. Les verdicts de fond de la phase 1 ne changent pas (chaque fichier a été lu pour les deux modèles) ; seule la vérification par rejeu se restreint. Risque accepté : un changement vérifié sur Opus peut régresser sur Fable sans être vu. Déclencheur : un comportement fautif d'une surface observé en session Fable ; ce jour-là, les seuls cas de cette surface sont rejoués sur Fable (`tasks/insights-actions.md`, « Ordre du jour reconduit », point 10). Sortent du plan : les sondes de `tech-watch` sur Fable (TWX b), la question de la part de Fable dans `code-review` (XR2) | 2026-12-22 |
| V4 | Niveau des effectifs | **Palier « milieu » retenu** (§10.2 et §10.3). Cas qui juge une réécriture : 5 runs « avant » (montée à 10 s'ils n'échouent pas tous), 20 runs « après » (montée à 30 à 1 échec ; examen du changement à 2 échecs ou plus). Gardes : 10 par bras, montée à 30 au premier échec ; 5 « avant » et 10 « après » pour les runs longs de `/grill`. Remplace le principe « 30 runs par cas, par bras et par modèle » des verdicts d'effectif de la phase 1 (X4, XN1 et XN5, XG2 et XG4, XM4, XA1 et XA4, PC1, XL2, XR2, DX1, TWX). Ordre de grandeur : 1 250 runs, 500 USD en équivalent API, sur Opus 5.6 seul. Restent à trancher : les quatre cas du §10.4 | 2026-12-22 |
| V5 | A/B des emphases de `/planning` (PN5) | **Bras conditionnel.** Le bras « après sans emphase » ne tourne que si le bras « après », avec emphases, montre au moins un échec qu'une emphase peut expliquer ; dans ce cas, 20 runs. Sinon il ne tourne pas et le texte reste. La règle de PN5 est gardée : le texte ne change que si une différence est montrée. L'eval de sortie de `/planning` passe de trois bras à deux. G4 de `/grill` et A3 de `/adr` restent suspendus à ce résultat | 2026-12-22 |
| V6 | Bras « version intégrée » de `code-review` (CR6) | **20 runs au niveau `high`, sur Opus 5.6, avec garde-fou** : le premier run tourne seul ; si son coût dépasse 1 USD (trois fois le coût mesuré de la skill maison, 0,34 USD), retour vers Greg avant de continuer. Effectif égal au bras « après » de la skill maison, même fixture, même table de vérité. Sans engagement sur l'ADR-0010, comme en CR6 | 2026-12-22 |
| V7 | Bras d'effort `medium` d'Opus 5.6 (V2) | **Deux corpus : `/grill` et `/planning`.** `/grill` : cas neuf de la contradiction plantée entre PLAN et PRD (G2) ; `/planning` : eval de sortie (XN5). Dans chacun, le bras « après » est rejoué à effort `medium`, 20 runs, et comparé au bras « après » à `high` du même cas. 40 runs, environ 26 USD. Règle de lecture fixée avant le lancement : si `medium` passe 20 fois sur 20 dans les deux corpus pour un coût nettement plus bas, R4 revient devant Greg pour un nouveau verdict ; rien ne change automatiquement | 2026-12-22 |
| V8 | Interviews des cas neufs de `/prd` (E-d) | **Interviews complètes, pas de troncature.** Mesure du 2026-12-22 sur Opus 5.6 : le premier tour coûte 0,22 USD, chacun des 14 suivants 0,02 à 0,03 USD ; tronquer n'économiserait qu'environ 20 USD et ferait perdre les attentes de fin d'interview (section omise du PRD écrit, ligne « Workflow nominal » du Bloc 1). Constat annexe, non instruit : ce coût fixe de premier tour, retrouvé sur `/planning` et `/grill`, pèse plus de la moitié du plan | 2026-12-22 |

**Correction à V2 (2026-12-22).** V2 dit que le bras `medium` « existe
déjà » dans `code-review`. C'est faux : le niveau `medium` de XR2 est
l'argument de niveau de la skill, qui règle la profondeur de la revue ;
l'effort du modèle y reste celui du frontmatter, `high` (CR1). Ce bras ne
mesure donc pas l'effort `medium` d'Opus 5.6. Le bras d'effort de V2 est
à désigner sur des surfaces sans champ `effort`, où l'effort de session
s'applique.

## 9. Effectifs — estimation chiffrée (projet, aucun verdict)

Application des principes retenus en phase 1 (30 runs par cas, par bras et
par modèle pour un cas qui juge une réécriture ; 10 pour une garde, montée
à 30 au premier échec), sur Opus 5.6 et Fable 5.2 (V1), à effort `high`
(V2). Coûts en équivalent API (`total_cost_usd` des transcripts).

### 9.1 Coûts unitaires

| Type de run | Opus | Fable 5.2 | Base |
|---|---|---|---|
| Un tour, court | 0,17 à 0,22 | 0,37 | mesuré : rejeu L2 (160 et 120 runs, Opus 5.5) ; `/planning` (1 run, Opus 5.6) |
| Interview complète, 15 tours | 0,58 | 1,62 | mesuré : 1 run par modèle (`/prd`) |
| Run long de `/grill`, 9 tours | 0,88 | 1,59 | mesuré : 1 run par modèle (session Opus 5.5) |
| Revue `code-review` | 0,34 | 0,83 | mesuré : 2 runs par modèle, Opus 5.5 (2026-12-04) |
| Un tour au runner officiel | 0,15 | — | mesuré : 1 run, modèle non établi |
| Veille `tech-watch` sans serveur | 0,62 | — | mesuré : 1 run |
| Interview courte (`/planning`, `/adr`, `/immunize`, deux tours) | 0,3 à 0,4 | 0,6 à 1,0 | **supposé**, non mesuré |

Le rapport Fable sur Opus est de 2,1 sur les runs courts (mesuré sur 280
runs) et de 1,8 à 2,8 sur les runs longs (un run par cellule).

### 9.2 Estimation par corpus

| Corpus | Runs | Coût estimé (USD) | Ce qui pèse |
|---|---|---|---|
| `/prd` | 760 | environ 740 | 600 runs d'interview complète pour les cinq cas neufs |
| `/grill` | 480 | 560 à 600 | runs longs sur toutes les cellules |
| Skill `claude-md` | 720 | environ 400 | 240 interviews scriptées |
| Skill `code-review` | 360 | environ 210 | Fable 5.2 |
| `/planning` | 380 | environ 185 | eval de sortie, trois bras |
| `/adr` | 400 | environ 180 | coût unitaire supposé |
| `/immunize` | 320 | environ 145 | coût unitaire supposé |
| Agent `tech-watch` | 100 | environ 45 | — |
| Agent `dbt` | 100 | 15 à 25, hors crédits Snowflake | estimation du rapport |
| Bras `medium` sur un second corpus (V2) | 30 | moins de 20 | à désigner |
| `claude/CLAUDE.md`, C11 | 40 | environ 10 | — |
| `/catchup` | 60 | moins de 5 | Haiku 5.5, non mesuré |
| **Total** | **environ 3 750** | **de l'ordre de 2 500** | |

Lecture :

- Fable 5.2 porte environ les deux tiers du coût pour la moitié des runs.
- Les cellules à 30 runs d'interview complète ou de run long (`/prd`,
  `/grill`, skill `claude-md`) portent environ 60 % du coût.
- Durée : de 17 s à 190 s par run ; de l'ordre de 70 à 90 heures de runs
  enchaînés, hors correction.
- **Non compté** : la correction (deux correcteurs à l'aveugle pour ce qui
  ne se lit pas par programme) ; la part de fenêtre d'usage, non mesurée.
- **Fragilité** : un seul run par cellule pour les types longs ; trois
  coûts unitaires supposés ; les cas neufs approchés par un cas existant.

### 9.3 Leviers relevés, sans verdict

| # | Levier | Source |
|---|---|---|
| E-a | Bras « avant » réduit quand l'échec est acquis par construction | `L3-claude-md.md` (cas 3 à 5), `L3-code-review.md` (fixture à diff bénin sur Fable 5.2) |
| E-b | Part des runs sur Fable 5.2 | `L3-code-review.md` (XR2, effectifs) |
| E-c | Effectif du scénario « serveur absent » de `tech-watch` | `L4-tech-watch.md` (TWX) |
| E-d | Interviews tronquées après la phase jugée, pour les cas neufs de `/prd` | proposition de Claude, non instruite |
| E-e | Second corpus du bras `medium` (V2) | à désigner |

## 10. Compromis frugalité / robustesse (V4, projet, aucun verdict)

Sur Opus 5.6 seul (V3). Les nombres de cette section sont calculés (loi
binomiale, test exact de Fisher unilatéral, seuil 0,05), pas estimés.

### 10.1 Ce qu'un effectif achète

Deux questions distinctes se posent à chaque cas.

**Question 1 : le comportement « après » est-il fiable ?** Avec 0 échec
sur n runs, le taux d'échec réel est borné, à 95 % de confiance, par :

| n | 3 | 5 | 10 | 15 | 20 | 30 |
|---|---|---|---|---|---|---|
| Borne | 63 % | 45 % | 26 % | 18 % | 14 % | 9,5 % |

Le rendement décroît : de 10 à 20 runs la borne gagne 12 points, de 20 à
30 elle n'en gagne que 4,5.

**Question 2 : le changement a-t-il un effet ?** Probabilité de le
démontrer (puissance), selon le taux d'échec du bras « avant », le bras
« après » échouant 5 % du temps. Effectifs notés avant/après :

| Échec « avant » | 3/3 | 5/20 | 10/10 | 10/20 | 20/20 | 30/30 |
|---|---|---|---|---|---|---|
| 90 % (échec par construction) | 0 | 0,99 | 1,00 | 1,00 | 1,00 | 1,00 |
| 50 % | 0 | 0,59 | 0,63 | 0,80 | 0,94 | 0,99 |
| 30 % | 0 | 0,26 | 0,23 | 0,39 | 0,54 | 0,75 |
| 20 % | 0 | 0,13 | 0,07 | 0,17 | 0,21 | 0,36 |

Lecture :

- **3 runs par bras ne démontrent rien** : même 3 échecs contre 0, le
  test donne p = 0,05, pas en dessous.
- **Un échec acquis par construction se démontre avec 5 runs « avant »** :
  les 25 autres du bras à 30 n'apportent rien.
- **Un petit effet (20 à 30 % d'échecs « avant ») reste hors de portée
  même à 30 par bras** (puissance de 0,36 à 0,75).

### 10.2 Principe proposé : bras asymétriques et montée par paliers

1. **Bras « avant » d'un cas qui juge une réécriture** : 5 runs. S'ils
   échouent tous, l'échec est acquis, on s'arrête. Sinon, l'échec n'est pas
   « par construction » : le bras monte à 10.
2. **Bras « après »** : 20 runs. 0 échec : on s'arrête (borne 14 %).
   1 échec : montée à 30 (borne 15 % avec 1 échec sur 30). 2 échecs ou
   plus : le changement est jugé non fiable, on l'examine au lieu
   d'ajouter des runs.
3. **Gardes** (cas existants, non-régression) : 10 par bras, montée à 30
   au premier échec, comme en phase 1. Pour les runs longs (`/grill`),
   5 « avant » et 10 « après ».

Une garde à 10 runs ne voit qu'une régression grossière : elle a 95 % de
chances de montrer au moins un échec si le changement casse le cas plus
d'une fois sur quatre.

### 10.3 Trois paliers

| Palier | « Avant » | « Après » | Gardes | Borne à 0 échec | Runs | Coût estimé (USD) |
|---|---|---|---|---|---|---|
| Phase 1, tel quel | 30 | 30 | 10 / 10 | 9,5 % | environ 2 000 | environ 850 |
| **Milieu (proposé)** | 5, puis 10 | 20, puis 30 | 10 / 10 ; 5 / 10 en run long | 14 % | environ 1 250 | environ 500 |
| Frugal | 5 | 15 | 5 / 10 | 18 % | environ 1 000 | environ 400 |

Les montées par paliers ne sont pas comptées : elles n'ont lieu que sur
les cas ambigus. Mêmes fragilités que le §9 (coûts unitaires à un run
par cellule, trois coûts supposés, correction non comptée).

Ce que le palier « milieu » perd par rapport à la phase 1 :

- la borne de fiabilité passe de 9,5 % à 14 % ;
- pour un cas dont le bras « avant » n'échoue que la moitié du temps, la
  puissance passe de 0,99 à 0,80 (bras « avant » monté à 10) ;
- pour un petit effet, rien n'est perdu qui était acquis : la phase 1 ne
  le voyait déjà pas de façon fiable.

Du palier « milieu » au palier « frugal », le gain est d'une centaine de
dollars pour une borne qui passe de 14 % à 18 % et des gardes dont le
bras « avant » tombe à 5.

### 10.4 Cas qui ne rentrent pas dans le principe

| Cas | Pourquoi | À trancher |
|---|---|---|
| A/B des emphases de `/planning` (PN5) | comparaison de deux variantes sans échec par construction ; effet attendu petit, hors de portée à 30 par bras | le garder comme mesure descriptive, ou le retirer |
| Bras « version intégrée » de `code-review` (CR6) | une vingtaine de runs, mesure descriptive déjà bornée | inchangé |
| Bras `medium` (V2) | mesure descriptive | 20 runs, second corpus à désigner |
| Cas neufs de `/prd` | 15 tours par run, coût le plus élevé du plan | interviews tronquées après la phase jugée (E-d), non instruit |

## 11. Effectifs arrêtés (V3 à V8)

Sur Opus 5.6 seul, effort `high`, sauf mention. Un cas qui juge une
réécriture : 5 runs « avant » et 20 « après », soit 25. Une garde : 10 par
bras, soit 20 ; 15 pour les runs longs de `/grill`. Surfaces dans l'ordre
d'application (T3). Les nombres de runs sont arrêtés ; les coûts restent
des estimations en équivalent API (§9.1).

| # | Surface | Cas qui jugent une réécriture | Gardes | Bras à part | Runs | Coût estimé (USD) |
|---|---|---|---|---|---|---|
| 11 | `claude/CLAUDE.md`, C11 | — | 1 (DN2) | — | 20 | 3 |
| 14 | `/catchup` | 1 (PC1, sur Haiku 5.5) | — | — | 25 | moins de 5 |
| 15 | `/immunize` | 1 (porte globale) | 5 | — | 125 | 38 |
| 16 | Skill `code-review` | 2 (fixture enrichie, diff bénin) | 1 (`--fix`) | niveau `medium` de la skill : 20 ; version intégrée : 20 (V6) | 110 | 38 |
| 17 | `/planning` | 1 (eval de sortie) | 5 | effort `medium` : 20 (V7) | 145 | 38 |
| 18 | `/adr` | 1 (`Extends`) | 7 | — | 165 | 50 |
| 19 | `/grill` | 2 (`PRD.md` en majuscules, contradiction plantée) | 6, runs longs | effort `medium` : 20 (V7) | 160 | 144 |
| 20 | Skill `claude-md` | 5 | 3 | — | 185 | 54 |
| 21 | `/prd` | 5, interviews complètes (V8) | 4 | — | 205 | 99 |
| 22 | Agent `tech-watch` | 1 (« serveur absent ») | — | — | 25 | 16 |
| 23 | Agent `dbt` | 1 (demande D) | 2 (B séquencé, H) | — | 65 | 13, hors crédits Snowflake |
| | **Total** | | | | **1 230** | **environ 500** |

Hors total, déclenchés seulement par un résultat :

- montée d'un bras « avant » de 5 à 10, d'un bras « après » de 20 à 30,
  d'une garde de 10 à 30 (V4) ;
- bras « après sans emphase » de `/planning`, 20 runs (V5) ;
- arrêt du bras « version intégrée » après son premier run si le coût
  dépasse 1 USD (V6) ;
- tout rejeu sur Fable 5.2 (V3).

Non compté : la correction par deux correcteurs à l'aveugle ; la part de
fenêtre d'usage, à relever au premier corpus rejoué (`/catchup`, puis
`/immunize`).

À recaler au premier bras « avant » de chaque corpus : les coûts
unitaires supposés (`/adr`, `/immunize`, cas à deux tours) et ceux des
cas neufs, approchés ici par un cas existant du même type.
