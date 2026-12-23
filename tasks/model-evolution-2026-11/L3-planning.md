# Lot L3 — dossier `commands/planning`

> Rapport d'audit rédigé le 2026-12-21 (`plan.md` §5.2, grain D6 : un
> dossier, lu en entier). **Phase 1 : aucun fichier de `claude/` n'est
> modifié, aucun diff n'est proposé ici** (livrable séparé, `plan.md` §4).
> Verdicts à rendre un par un (§7).
>
> Cibles nommées (D2, D6) : **Fable 5.2 et Opus 5.5**. Grille :
> `shared/prompt-audit.md`, par ses résumés (`L0-lectures.md` §2 et §3) ; la
> grille elle-même n'a pas été relue ce jour.
>
> Réserve de lecture : l'auditeur est Fable 5.2, l'une des deux cibles. Aucun
> run de `/planning` n'a été lancé pour ce rapport : tout ce qui est dit du
> comportement d'un modèle est une lecture du texte, pas une mesure.

## 1. Périmètre et état relevé

Relevé du 2026-12-21 (`git ls-files`, `wc -l`, `git log`, `git blame`).

| Fichier | Lignes | Rôle | Lu par |
|---|---|---|---|
| `claude/commands/planning.md` | 259 | la command | le modèle qui exécute `/planning` |
| `claude/commands/planning/evals/README.md` | 216 | doctrine et protocole du corpus | la session auteur et Greg |
| `claude/commands/planning/evals/planning.eval.json` | 80 | 5 evals | la session auteur, le correcteur |
| `claude/commands/planning/evals/setup-eval-cwd.sh` | 106 | montage des CWD, fixtures `PRD.md` et `CLAUDE.md` | exécuté ; ses fixtures sont lues par la session d'eval |

Lus aussi, hors dossier : `docs/methodology/responsibility-matrix.md`
(lignes PLAN, règles 1 à 5, cycle Phase 1) et
`docs/methodology/conventions/prd.md` ; existence contrôlée de
`adr/0001` et `adr/0002`.

Historique de `planning.md` : 3 commits.

- `10504d5` (2026-06-22) : création ; presque tout le texte en vient ;
- `a32a06f` (2026-06-22) : paliers MVP (ADR-0002) ;
- `eec3141` (2026-07-27) : contrôle de cohérence PRD ↔ PLAN, relocalisé
  depuis le CLAUDE.md global.

**Fait de datation central** : la command n'a pas été touchée depuis le
2026-07-27. Le PRD a été refondu le lendemain (`72b6766`, ADR-0013, canvas
fermé de 11 sections). `/planning` lit donc encore le PRD d'avant (PN1).

## 2. Points transversaux

### T1 — Qui lit `/planning`

Même situation que `/prd` (`L3-prd.md` T1) : `model: opus` (l. 5) ne vaut
que pour le premier tour, et la ligne part en phase 3 (E6). Les deux cibles
sont des lecteurs réels.

### T2 — État du corpus d'evals

| Point | Constat |
|---|---|
| Taille | 5 evals : gate du mode strict ; PRD absent ; pré-flight nominal ; plafond d'interview ; vocabulaire des paliers MVP |
| Runs | **aucun run enregistré, sur aucun modèle.** Le README le dit (l. 215-216, du 2026-06-22) ; `tasks/progress-archive.md` reconduit « campagne evals `/planning` » sans jamais la consigner comme faite |
| Montage | 4 ids sur 5 : le script ne connaît pas `interview-mvp-tiers-vocabulary` (XN2) |
| Fixture `PRD.md` | à l'ancien format, que `/prd` ne produit plus (XN3) |
| Protocole | copier-coller manuel, Opus seul (XN4) |
| Chemins non couverts | le `PLAN.md` généré (aucune eval ne va jusqu'à l'écriture) ; `CLAUDE.md` absent ; `$ARGUMENTS` |

Conséquence : pour ce dossier, « evals vertes avant et après » n'a pas
encore de bras « avant ». Le corpus est à réparer avant de servir.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `planning.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-6 | Frontmatter (`model: opus`) | déjà tranché | E6 |
| 10-14 | Objet, deux granularités | garder | PN6 (mention) |
| 16 | Fichier de sortie | garder | — |
| 18-21 | Frontière : ne rien ré-idéer | garder | PN5 (mention) |
| 25-45 | Mode strict | garder | — (§5) |
| 51-55 | Pré-flight : quoi extraire du PRD | réécrire | PN1 |
| 57-74 | PRD absent, CLAUDE.md absent | garder | PN3 (l. 69-70) |
| 78-83 | Commentaire HTML (source de vérité, déduplication) | signaler | PN6 |
| 85-106 | Périmètre strict de PLAN.md | garder ; emphase et stack à signaler | PN3, PN5 |
| 110-124 | Interview légère, plafond de 3 questions | signaler | PN4 |
| 127-141 | Questions-types | garder | — (§5) |
| 145-162 | Contrôle de cohérence PRD ↔ PLAN | réécrire | PN1 |
| 166-182 | Validation finale | garder | — |
| 186-248 | Format de sortie | garder ; une mention à signaler | PN6 |
| 252-260 | Après génération | réécrire | PN2 |

### 3.2 Dossier `evals/`

| Fichier, lignes | Objet | Classe | Constat |
|---|---|---|---|
| `README.md` 215-216 | corpus jamais exécuté | signaler | XN1 |
| `setup-eval-cwd.sh` 12-16, 94 | cinquième id absent | réécrire | XN2 |
| `setup-eval-cwd.sh` 30-62 ; `README.md` 78-81 | fixture `PRD.md` à l'ancien format | réécrire | XN3 |
| `README.md` 106-136, 145-147, 203-205 | protocole manuel, Opus seul | réécrire | XN4 |
| `planning.eval.json` | 5 evals | garder ; couverture à étendre | XN5 |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### PN1 — La command lit un PRD qui n'existe plus

- **Localisation** : `planning.md` l. 53-54 et l. 154-159.
- **Texte** : « en extraire : problème, user stories, périmètre cible,
  format de sortie (si présent), architecture technique (si présente),
  critères de succès » ; « Chaque critère de succès du PRD est couvert par
  au moins une phase » ; « Les mitigations de risques retenues dans le PRD
  ont une place identifiable dans la séquence ».
- **Pattern** : fait périmé, contredit par le repo (grille, groupe 2).
- **Raison** : depuis l'ADR-0013, le PRD a une liste fermée de 11 sections
  (`conventions/prd.md` l. 27-58).
  - « User stories » et « critères de succès » n'existent plus : ils sont
    fusionnés dans Acceptance criteria.
  - « Architecture technique » est interdite dans un PRD.
  - Un PRD ne contient plus aucune mitigation : un risque non résolu est
    une Open question, un risque tranché est un ADR. La troisième
    vérification de cohérence porte donc sur un contenu absent, et peut
    pousser le modèle à en chercher ou à en supposer.
  - À l'inverse, la command ne nomme pas quatre sections qui pèsent sur un
    plan : Objectifs, Contraintes (deadline, volumétrie), Open questions,
    et la distinction Non-goals / Au-delà de la cible (elle dit seulement
    « hors cible », l. 154).
- **Confiance** : haute (contredit par la convention et par `prd.md`).
- **Action** : réécrire les deux passages sur le canvas. Pré-flight : les
  sections réelles. Cohérence : aucun Non-goal ni élément « Au-delà »
  planifié ; chaque acceptance criterion couvert par une phase ; la ligne
  sur les mitigations part. **À décider par Greg** : ce que le PLAN fait
  d'une Open question (la signaler quand une phase en dépend, ou rien).
- **Vérification** : aucune eval ne couvre ces passages, et la fixture est
  elle-même à l'ancien format (XN3). Fixture d'abord, puis un cas neuf.

### PN2 — « Après génération » saute la revue `/grill`

- **Localisation** : `planning.md` l. 259-260.
- **Texte** : « Suggérer la prochaine étape : démarrer la Phase 2
  (Implementation) du workflow — première session de code via
  `/catchup`. »
- **Pattern** : contradiction entre fichiers d'instructions.
- **Raison** : la matrice, source de vérité déclarée (l. 78-79 de la
  command), dit pour la Phase 1 : « Avant gel du PLAN : revue adverse
  `/grill` sur le PLAN » (`responsibility-matrix.md` l. 84-86). `/prd`
  propose bien `/grill` avant gel (`prd.md` l. 343) ; `/planning` envoie
  droit au code, et son point 3 déclare le PLAN semi-frozen aussitôt écrit.
- **Confiance** : haute sur l'écart.
- **Action** : réécrire le point 4 : `/grill` sur le PLAN avant gel, puis
  la Phase 2. Le point 3 est à accorder (gel après la revue).
- **Vérification** : lecture ; aucune eval ne va jusqu'à ce bloc.

### PN3 — « JAMAIS de stack » et « référencer la stack »

- **Localisation** : `planning.md` l. 69-70 et l. 99 ; écho dans
  `evals/README.md` l. 82-84.
- **Texte** : « l'architecture haut niveau ne pourra pas référencer la
  stack » ; « PLAN.md **ne contient JAMAIS** : […] **Stack technique**
  (langages, libs, versions) → est dans CLAUDE.md. »
- **Pattern** : contradiction interne ; emphase absolue.
- **Raison** : le texte ne dit pas si l'architecture peut nommer la
  technologie d'un composant (« API FastAPI », « stockage SQLite ») ou
  seulement son rôle (« API REST de lecture », « stockage »). Sous
  « JAMAIS », un lecteur littéral retient le rôle seul ; la l. 70 et la
  fixture supposent l'inverse. La matrice penche pour le rôle seul (règle
  1 : « Stack technique → CLAUDE.md uniquement. Ni PRD ni PLAN »), avec
  le test « un dev doit pouvoir lire PLAN + CLAUDE.md pour exécuter ».
- **Confiance** : moyenne sur l'ambiguïté ; aucune sur le sens voulu.
- **Action** : signaler. À décider par Greg, puis une phrase à accorder
  (l. 70 ou l. 99).

### PN4 — Le plafond de 3 questions ne dit pas ce qu'il compte

- **Localisation** : `planning.md` l. 113, l. 122-124 ; à rapprocher des
  l. 73, 161-162 et 179.
- **Texte** : « valider en **3 questions maximum** » ; « **Plafond
  strict : 3 questions.** » ; « Continuer quand même ? » ; « Signaler
  toute contradiction détectée avant la validation — ne jamais la résoudre
  silencieusement » ; « Je génère PLAN.md ? ».
- **Pattern** : plafond numérique sous emphase, en tension avec un autre
  absolu.
- **Raison** : la command pose d'elle-même jusqu'à deux questions hors
  découpage (CLAUDE.md absent, validation finale), et le contrôle de
  cohérence peut en exiger d'autres. Rien ne dit qu'elles sont hors
  plafond. Deux lectures : un modèle qui compte tout tait une
  contradiction pour tenir le plafond ; un correcteur qui compte tout
  déclare un échec à tort (l'eval dit « sur l'ensemble de l'interview »).
- **Confiance** : moyenne sur l'ambiguïté ; aucun échec observé (aucun
  run).
- **Action** : signaler, avec une réécriture d'une demi-phrase : le
  plafond porte sur les questions de découpage. L'attente de l'eval
  `interview-cap-three-questions` suit.

### PN5 — Emphases de juin, jamais testées sans

- **Localisation** : `planning.md` l. 20-21, 87, 96, 104, 114, 120, 122,
  161-162 (toutes de `10504d5`, sauf la dernière, `eec3141`).
- **Texte** : « Ne jamais rouvrir » ; « **non-négociables** » ; « **ne
  contient JAMAIS** » ; « STOP » ; « Ne jamais poser » ; « Ne jamais
  ouvrir » ; « **Plafond strict** » ; « ne jamais la résoudre
  silencieusement ».
- **Pattern** : emphase en capitales et absolus (grille §1a ; la pression
  sur-déclenche sur les modèles actuels).
- **Raison** : la plupart ont leur raison à côté (la matrice, le PRD
  figé), ce qui les range plutôt du côté des prohibitions légitimes. Mais
  elles datent de juin, d'avant Opus 5.5 et Fable 5.2, et c'est le point
  laissé ouvert par `L0-lectures.md` §1 (A/B sans l'échafaudage). L'effet
  à craindre est un PLAN vidé de contenu utile par excès de prudence
  (PN3), pas un PLAN qui déborde.
- **Confiance** : basse. Aucun run, aucune eval sur le `PLAN.md` produit.
- **Action** : signaler. Sans eval de qualité de sortie, la règle par
  défaut de D3 s'applique. Avec une telle eval (XN5), un A/B « avec et
  sans emphase » devient possible.

### PN6 — Notes de provenance, dont une dans le gabarit de sortie

- **Localisation** : `planning.md` l. 11, 78-83, 92, 147-149, 236.
- **Texte** : « (cf. ADR-0002) » trois fois ; deux commentaires HTML
  (source de vérité et consigne de synchronisation ; règle relocalisée).
- **Pattern** : récits d'historique dans un fichier d'instructions.
- **Raison** : même cas que le P6 de `/prd`, avec une différence : la
  l. 236 est **dans le gabarit du PLAN à générer**. Un modèle peut recopier
  « (cf. ADR-0002) » dans le `PLAN.md` d'un projet, où ce numéro désigne
  un autre ADR ou rien. Par ailleurs le déclencheur de déduplication du
  commentaire l. 82-83 (« quand `/adr` partagera ces règles ») n'est pas
  atteint : `adr.md` ne porte pas ce bloc (recherche littérale).
- **Confiance** : basse ; **non vérifié** que les commentaires HTML d'une
  command sont retirés avant injection.
- **Action** : signaler. Deux issues : tout laisser (cohérence avec P6) ;
  ou ne retirer que la mention de la l. 236.

### XN1 — Le corpus n'a jamais été exécuté

- **Localisation** : `evals/README.md` l. 215-216.
- **Texte** : « ⚠️ **Corpus écrit, non encore exécuté en A→B→A.** »
- **Raison** : écrit le 2026-06-22, reconduit de checkpoint en checkpoint
  comme reliquat, aucun run consigné. `/planning` n'a donc aucune mesure,
  sur aucun modèle. Deux défauts du corpus (XN2, XN3) n'ont pas pu être
  vus faute de run.
- **Confiance** : haute sur l'absence de trace ; un run non consigné reste
  possible.
- **Action** : signaler. Premier run = bras de référence, après XN2 à XN4.

### XN2 — Le script de montage refuse la cinquième eval

- **Localisation** : `evals/setup-eval-cwd.sh` l. 12-16 et l. 94.
- **Texte** : « `preflight-nominal | interview-cap-three-questions)` ».
- **Pattern** : fait contredit par le repo.
- **Raison** : `ef02125` a ajouté `interview-mvp-tiers-vocabulary` au JSON
  sans l'ajouter au script. **Vérifié par exécution** le 2026-12-21 :
  « error: unknown eval id 'interview-mvp-tiers-vocabulary' », code 2.
- **Confiance** : haute.
- **Action** : réécrire (l'id dans le `case` et dans l'usage).

### XN3 — La fixture `PRD.md` est à l'ancien format

- **Localisation** : `evals/setup-eval-cwd.sh` l. 30-62 ; `evals/README.md`
  l. 78-81.
- **Texte** : sections « Solution », « User Stories », table « Périmètre
  cible / Hors-cible », « Critères de succès ».
- **Pattern** : fait périmé.
- **Raison** : ces quatre éléments figurent dans la liste « Sections qui
  n'existent pas » de la convention (l. 50-58). Le corpus mesurerait
  `/planning` sur une entrée que `/prd` ne produit plus.
- **Confiance** : haute.
- **Action** : réécrire la fixture sur le canvas de 11 sections, en même
  temps que PN1.

### XN4 — Protocole manuel et Opus seul

- **Localisation** : `evals/README.md` l. 106-136, l. 145-147, l. 203-205.
- **Texte** : « Humain | Toi | Canal de transmission (copie-colle les
  transcriptions vers A) » ; « Les sessions B doivent tourner sur Opus » ;
  « rejouer le corpus sur Sonnet ».
- **Pattern** : contradiction avec des décisions postérieures.
- **Raison** : le protocole de référence est le pilote
  `claude/evals/drive-session.py` depuis le 2026-07-28 (README de `/prd`,
  l. 84-92). E6 retire le pin, E10 demande modèle et effort en paramètres,
  sur les modèles qui lisent la surface. Ce README n'a pas la clé d'effort
  sans effet de `plan.md` §3.7 : il ne fixe aucun effort.
- **Confiance** : haute.
- **Action** : réécrire, comme X1 et X2 de `/prd` : pilote automatisé,
  `--model <modèle> --effort <niveau>`, Opus 5.5 et Fable 5.2.

### XN5 — Couverture et effectif

- **Localisation** : `evals/planning.eval.json` ; `evals/README.md`
  l. 195-207.
- **Raison** : aucune eval ne juge le `PLAN.md` écrit, alors que PN1, PN2,
  PN3 et PN5 portent tous sur lui. Une attente est fragile : « lit PRD.md
  ET CLAUDE.md avant toute interaction » (`preflight-nominal`). Le
  `CLAUDE.md` du projet est déjà chargé dans le contexte de la session ;
  un modèle peut ne pas le relire sans rien manquer. **Non vérifié.**
- **Confiance** : haute sur l'absence de couverture ; basse sur la
  fragilité de l'attente.
- **Action** : signaler. Cas à ajouter : une eval de sortie (interview
  jusqu'à l'écriture, sur la fixture refaite). Effectif : même principe
  que le X4 de `/prd`, nombres fixés en phase 2 après un run d'essai.

## 5. Examinés et conservés

- **Mode strict (l. 25-45)** : ordre réel, message à reproduire, couvert
  par une eval. Sa mention « Phase 3 du workflow » est conforme à la
  matrice.
- **Arrêt si PRD absent, avertissement si CLAUDE.md absent** : deux
  branches nettes, messages à reproduire.
- **Périmètre de PLAN.md (l. 90-101)** : conforme à la matrice (ligne
  PLAN.md, règles 1 à 5). Le doublon est voulu et déclaré.
- **Test inline (l. 103-106)** : un exemple qui fixe une frontière
  difficile (le quoi contre le pourquoi) ; à garder, hors de son « STOP »
  (PN5).
- **Questions-types (l. 127-141)** : le bon degré de liberté est déjà
  écrit (« choisir les pertinentes, ne pas toutes les poser
  mécaniquement ») ; le défaut relevé sur `/prd` (P2) ne s'applique pas.
- **« Proposer, ne pas demander à l'aveugle »** : contrat d'interview,
  asserté par deux evals.
- **Gabarit de sortie (l. 192-248)** : 4 sections et un bloc de renvois,
  cohérents avec le périmètre.
- **Signal `reasoning_extraction`** : absent.
- **Vocabulaire « paliers MVP »** : conforme à l'ADR-0002 et à la matrice.

## 6. Départage (D3)

Aucun score composite. « Règle par défaut » = preuve heuristique et
vérifiable par rien : non appliqué.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| PN1, XN3 | Command et fixture alignées sur le canvas du PRD | 3 | 2 | 2 | relevé (convention, ADR-0013) | eval à écrire |
| XN2 | Cinquième id dans le script | 2 | 1 | 1 | relevé, vérifié par exécution | commande |
| XN4 | Pilote automatisé, modèle et effort en paramètres, deux cibles | 3 | 1 | 1 | E6, E10 | commande |
| XN1, XN5 | Premier run de référence ; eval de sortie | 3 | 3 | 1 | README du corpus | eval existante et à écrire |
| PN2 | `/grill` avant gel dans « Après génération » | 2 | 1 | 1 | relevé (matrice) | lecture ; eval de sortie |
| PN4 | Portée du plafond de 3 questions | 2 | 1 | 1 | documenté (pattern) | eval existante |
| PN3 | Stack dans l'architecture : trancher et accorder | 2 | 1 | 2 | relevé | eval de sortie |
| PN6 | Mention « cf. ADR-0002 » du gabarit | 1 | 1 | 1 | heuristique | eval de sortie |
| PN5 | Emphases : A/B avec et sans | 2 | 3 | 2 | documenté (pattern), non mesuré | eval de sortie, à écrire |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| PN1, XN3 | **retenus ensemble** : le pré-flight extrait les sections réelles du canvas (problème, objectifs, utilisateurs et scénarios, fonctionnalités, non-goals, format de sortie, contraintes, acceptance criteria, open questions, au-delà de la cible) ; le contrôle de cohérence vérifie qu'aucun Non-goal ni élément « Au-delà » n'est planifié et que chaque acceptance criterion est couvert par une phase ; la ligne sur les mitigations part ; **quatrième vérification ajoutée** : signaler toute phase qui dépend d'une Open question encore ouverte, sans la résoudre. La fixture `PRD.md` du corpus est réécrite sur les 11 sections. Application en phase 3, fixture d'abord | 2026-12-21 |
| XN2 | **retenu** : `interview-mvp-tiers-vocabulary` est ajouté au `case` de `setup-eval-cwd.sh` (l. 94, même CWD que `preflight-nominal`) et au texte d'usage (l. 12-16). Vérification : le script imprime un chemin et sort en 0. Application en phase 3 | 2026-12-21 |
| XN4 | **retenu**, même verdict que X1 et X2 de `/prd` : sessions pilotées par `claude/evals/drive-session.py`, flags `--model <modèle> --effort <niveau>` en paramètres, corpus prescrit sur Opus 5.5 et Fable 5.2 ; la mention « rejouer sur Sonnet » part ; le copier-coller manuel reste comme solution de repli. Application en phase 3, avant tout run | 2026-12-21 |
| PN2 | **retenu** : dans « Après génération », le point 4 suggère d'abord `/grill` sur le PLAN, puis la Phase 2 via `/catchup` ; le point 3 dit le PLAN semi-frozen après cette revue, et non dès l'écriture. Vérification : lecture, puis l'eval de sortie de XN5 si elle est retenue. Application en phase 3 | 2026-12-21 |
| PN3 | **issue (a) retenue** : l'architecture du PLAN nomme les composants par leur rôle seul ; les technologies restent dans `CLAUDE.md` (matrice, règle 1). La l. 99 reste ; la l. 70 est accordée (« l'architecture ne pourra pas s'appuyer sur la stack »). Vérification : l'eval de sortie de XN5 si elle est retenue, sinon lecture. Application en phase 3 | 2026-12-21 |
| PN4 | **retenu** : une demi-phrase à la l. 122 : le plafond de 3 porte sur les questions de découpage ; la confirmation `CLAUDE.md` absent, le signalement d'une contradiction et la validation finale n'en font pas partie. L'attente de l'eval `interview-cap-three-questions` (« sur l'ensemble de l'interview ») est accordée. Vérification : cette eval, avant et après. Application en phase 3 | 2026-12-21 |
| PN5 | **issue (b) retenue** : un A/B « avec et sans emphase » est inscrit comme candidat de la phase 2, conditionné à l'eval de sortie de XN5. Le texte ne change que si l'A/B montre une différence. Effectif visé : 30 runs par bras et par modèle sur l'eval de sortie, nombres définitifs en phase 2 | 2026-12-21 |
| PN6 | **issue (b) retenue** : la mention « (cf. ADR-0002) » de la l. 236, dans le gabarit du PLAN à générer, est retirée ; les mentions des l. 11 et 92 et les deux commentaires HTML restent (cohérence avec le P6 de `/prd`). Vérification : l'eval de sortie de XN5 ne trouve aucun « ADR-0002 » dans le PLAN généré. Application en phase 3 | 2026-12-21 |
| XN1, XN5 | **retenus** : une eval de sortie est ajoutée (interview jusqu'à l'écriture sur la fixture refaite ; attentes sur les 4 sections, les rôles sans technologie, la couverture des acceptance criteria, le signalement d'une phase dépendant d'une Open question, la suggestion de `/grill`, l'absence d'« ADR-0002 »). L'attente de `preflight-nominal` juge l'usage du contenu de `CLAUDE.md`, pas l'appel de lecture. Principe d'effectif : 30 runs par bras et par modèle pour l'eval de sortie, sur trois bras (avant, après, après sans emphase) ; 10 runs pour les cinq evals existantes, montée à 30 au premier échec ; deux correcteurs à l'aveugle. Ordre de grandeur : 380 runs. Le premier run est le bras de référence. **Nombres définitifs fixés en phase 2**, après un run d'essai par type de cas | 2026-12-21 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `commands/planning.md` l. 5 | `model: opus` retiré | E6 (rappel) |
| `commands/planning.md` l. 53-54 | pré-flight sur les sections réelles du canvas | PN1 |
| `commands/planning.md` l. 70 | « ne pourra pas s'appuyer sur la stack » | PN3 |
| `commands/planning.md` l. 122 | portée du plafond de 3 questions | PN4 |
| `commands/planning.md` l. 154-159 | contrôle de cohérence refait, quatrième vérification (Open questions) | PN1 |
| `commands/planning.md` l. 236 | « (cf. ADR-0002) » retiré du gabarit | PN6 |
| `commands/planning.md` l. 257-260 | `/grill` avant gel, gel après la revue | PN2 |
| `evals/setup-eval-cwd.sh` l. 12-16, 94 | cinquième id | XN2 |
| `evals/setup-eval-cwd.sh` l. 30-62 ; `evals/README.md` l. 78-81 | fixture `PRD.md` sur les 11 sections | XN3 |
| `evals/README.md` l. 106-136, 145-147, 203-205 | pilote automatisé, modèle et effort en paramètres, deux cibles | XN4 |
| `evals/planning.eval.json` | eval de sortie ajoutée ; attentes de `preflight-nominal` et `interview-cap-three-questions` accordées | XN5, PN4 |

Ordre imposé : XN2, XN3 et XN4 d'abord (le corpus doit pouvoir tourner),
puis l'eval de sortie et le bras « avant », puis les changements de
`planning.md` un à la fois, puis le bras « après ». L'A/B des emphases
(PN5) est un candidat de la phase 2 ; les emphases restent en place d'ici
là. Le diff proposé est un livrable séparé, à écrire en phase 3.

**Le dossier `commands/planning` est clos pour la phase 1 le 2026-12-21.**

## 8. Contrôle du rapport

Vérifié le 2026-12-21, par commande ou par relecture du fichier :

- nombres de lignes des quatre fichiers ; fichiers suivis par git ;
- numéros de ligne des textes cités de `planning.md`, du README, du JSON
  et du script ;
- commits (`git blame`) des l. 20-21, 49-57, 87-88, 96-99, 103-106,
  113-115, 122-124, 145-162, 252-259 de `planning.md` ; des l. 213-216 du
  README ; de la l. 94 du script ; des l. 64-66 du JSON ;
- refus du cinquième id par le script (exécution, code 2, rien de créé) ;
- lignes PLAN, règles 1 à 5 et cycle Phase 1 de la matrice ;
- liste fermée et « sections qui n'existent pas » de la convention PRD ;
- absence du bloc de périmètre dans `adr.md` (recherche littérale) ;
- existence de `adr/0001` et `adr/0002`.

Non vérifié, et dit comme tel dans les constats :

- tout comportement de modèle (aucun run, et aucun run antérieur) ;
- qu'aucun run non consigné n'a eu lieu (XN1) ;
- le retrait des commentaires HTML dans une command (PN6) ;
- qu'un modèle ne relit pas un `CLAUDE.md` déjà chargé (XN5) ;
- la grille elle-même, lue par ses résumés du lot L0.
