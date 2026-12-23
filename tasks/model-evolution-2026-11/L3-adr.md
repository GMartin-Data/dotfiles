# Lot L3 — dossier `commands/adr`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2, grain D6 : un
> dossier, lu en entier). **Phase 1 : aucun fichier de `claude/` n'est
> modifié, aucun diff n'est proposé ici** (livrable séparé, `plan.md` §4).
> Verdicts à rendre un par un (§7).
>
> Cibles nommées (D2, D6) : **Fable 5.2 et Opus 5.5**. Grille :
> `shared/prompt-audit.md`, par ses résumés (`L0-lectures.md` §2 et §3) ; la
> grille elle-même n'a pas été relue ce jour.
>
> Réserve de lecture : l'auditeur est Fable 5.2, l'une des deux cibles. Aucun
> run de `/adr` n'a été lancé pour ce rapport, et le corpus n'en a jamais
> connu. La seule trace d'usage réel est le dossier `adr/` du repo (17 ADR).

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`git ls-files`, `wc -l`, `git log`).

| Fichier | Lignes | Rôle |
|---|---|---|
| `claude/commands/adr.md` | 189 | la command |
| `claude/commands/adr/evals/README.md` | 215 | doctrine et protocole du corpus |
| `claude/commands/adr/evals/adr.eval.json` | 108 | 7 evals |
| `claude/commands/adr/evals/setup-eval-cwd.sh` | 104 | montage des CWD (7 ids, tous gérés) |

Lus aussi, hors dossier : `docs/methodology/conventions/adr.md` (195
lignes, que la command désigne comme faisant foi) ; les en-têtes des 17
fichiers de `adr/` ; la décision et les conséquences de l'ADR-0016.

Historique : `adr.md` et la convention datent tous deux du 2026-06-22 et
n'ont **jamais été modifiés depuis** (un commit chacun). Quinze des dix-sept
ADR du repo ont été écrits après.

## 2. Points transversaux

### T1 — Qui lit `/adr`

`model: opus` (l. 5) part en phase 3 (E6). Le mode capture
(`--from-context`) se lance par nature en cours de session : c'est le cas
où un pin fait relire toute la conversation hors cache (`L1-epinglages.md`).

### T2 — État du corpus d'evals

| Point | Constat |
|---|---|
| Taille | 7 evals : numérotation (×2), mode interview, mode capture, supersession, immuabilité, absence de trace de source |
| Runs | **aucun, sur aucun modèle** (README l. 214-215, du 2026-06-22 ; `tasks/progress-archive.md` reconduit la campagne sans la consigner comme faite) |
| Protocole | copier-coller manuel ; ni modèle ni effort prescrits (XA2) |
| Jouabilité | trois evals demandent une amorce qui n'existe qu'en prose dans le README (XA3) |
| Usage réel | 17 ADR dans `adr/`, tous `Accepted`, numérotés sans trou de 0001 à 0017 |

### T3 — ADR-0016, relevé à la lecture de ce dossier

L'ADR-0016 (`Accepted`, 2026-09-23) partage le moteur d'evals : le runner
officiel `claude plugin eval` pour les cas à un tour, le pilote
`drive-session.py` pour les interviews. Il maintient explicitement le
pilote pour `grill`, `prd`, `planning`, `adr`, `immunize` et le corpus
`claude-md`. **Les verdicts déjà rendus sur ces dossiers lui sont
conformes** ; les rapports précédents ne le citaient pas.

Deux points de cet ADR pèsent sur la phase 2, sans rouvrir aucun verdict :

- un sous-ensemble à un tour de chaque corpus (gate du mode strict,
  pré-flight, résolution d'entrée) est « portable au runner » ;
- sa règle de conception dit « `runs: 3` minimum » sur les invariants
  centraux. C'est un plancher, mais c'est l'effectif que le rejeu de L2 a
  jugé sans base statistique.

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `adr.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-6 | Frontmatter (`model: opus`) | déjà tranché | E6 |
| 10-19 | Objet, convention de référence, argument | garder | — |
| 23-45 | Modes interview et capture, invariant commun | garder | A3 (mention) |
| 49-66 | Numérotation, nommage | garder | — (§5) |
| 70-91 | Supersession | garder | A1 (mention) |
| 95-110 | Immuabilité du corps | garder ; un point à préciser | A1, A2 |
| 114-135 | Validation avant écriture | garder ; relations à compléter | A1 |
| 139-176 | Template | réécrire | A1, A2 |
| 180-189 | Après génération | garder ; acceptation à préciser | A2 |

### 3.2 Dossier `evals/`

| Fichier, lignes | Objet | Classe | Constat |
|---|---|---|---|
| `README.md` 214-215 | corpus jamais exécuté | signaler | XA1 |
| `README.md` 102-133 | protocole manuel, sans modèle ni effort | réécrire | XA2 |
| `README.md` 137-153 ; `adr.eval.json` | amorces en prose seulement | réécrire | XA3 |
| `adr.eval.json` l. 104 | en-tête « canonique » | réécrire | A1, A2 |
| `setup-eval-cwd.sh` | montage | garder | — |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### A1 — Le template ne connaît que deux des relations que le repo utilise

- **Localisation** : `adr.md` l. 106-107, l. 123, l. 141-150 ; convention
  l. 61-75 et l. 153-154 ; `grill.md` l. 140-142 ; `adr.eval.json` l. 104.
- **Texte** : « L'en-tête se limite aux champs suivants » ; « Supersedes:
  ADR-NNNN (uniquement si supersession) / Refines: ADR-NNNN (uniquement si
  raffinement) ».
- **Pattern** : fait contredit par le repo ; contradiction entre fichiers
  d'instructions.
- **Raison** : la convention définit cinq relations. `/grill` en suggère
  trois (`Refines` / `Extends` / `Constrains`) « que l'humain déclarera
  dans `/adr` ». Le template de `/adr`, et celui de la convention, n'en
  écrivent que deux. Or sur 17 ADR réels, **5 portent `Extends:`**, 1
  `Refines:`, aucun `Supersedes:`. La relation la plus utilisée n'a ni
  champ au template, ni ligne dans le bloc de validation, ni règle disant
  que l'ADR étendu reste intact. L'eval `no-source-trace-in-output` déclare
  même l'en-tête « limité à Supersedes/Refines » : un ADR avec `Extends:`
  y échouerait à la lettre.
- **Confiance** : haute sur l'écart. En pratique le champ a été écrit cinq
  fois sans consigne : le modèle improvise juste, aujourd'hui.
- **Action** : réécrire. Template, bloc de validation et convention
  reçoivent `Extends:` et `Constrains:` ; une phrase dit que seule la
  supersession touche l'ancien ADR. L'attente de l'eval suit.
- **Vérification** : un cas d'eval neuf (un ADR qui en étend un autre :
  champ `Extends:`, ancien fichier byte-identique).

### A2 — L'acceptation n'a pas de procédure, et la pratique a inventé un champ

- **Localisation** : `adr.md` l. 109-110, l. 122, l. 147, l. 185-186 ;
  convention l. 24-26 et l. 54-55.
- **Texte** : « Status: Proposed » ; « le corps du nouvel ADR `Proposed`
  reste modifiable **jusqu'à** son passage en `Accepted` » ; « Seul le
  champ `Status` d'un ADR `Accepted` peut transitionner. »
- **Pattern** : opération laissée sans consigne ; fait contredit par le
  repo.
- **Raison** : la command crée un ADR `Proposed` et s'arrête. Rien ne dit
  qui le passe à `Accepted`, ni comment. Les 17 ADR du repo sont pourtant
  tous `Accepted` : la transition se fait hors command. Depuis juillet,
  trois ADR (0015, 0016, 0017) portent un champ d'en-tête **`Accepted:
  AAAA-MM-JJ — porte franchie : …`**, qui date l'acceptation et cite sa
  preuve. Ce champ n'est ni au template ni dans la convention, laquelle
  dit que l'en-tête ne bouge que par `Status`.
- **Confiance** : haute sur l'écart.
- **Action** : signaler. À décider par Greg : (a) inscrire le champ
  `Accepted:` (optionnel) au template et à la convention, avec une phrase
  sur la transition (à la demande de l'humain, une édition de l'en-tête
  seul) ; (b) laisser la pratique hors texte.

### A3 — Emphases de juin

- **Localisation** : `adr.md` l. 32, 44, 59-63, 73, 87, 135.
- **Texte** : « Ne **jamais** tenter d'extraire une décision du fil » ;
  « **Règles non-négociables** » ; « **Jamais combler un trou.** » ;
  « **Ne rien écrire avant "oui" explicite.** »
- **Pattern** : emphase et absolus (grille §1a).
- **Raison** : chacune a sa raison à côté (chaîne d'audit, chronologie,
  convention). Le seul absolu qui peut coûter est celui de la l. 32 : en
  mode interview, le modèle doit ignorer ce que le fil contient déjà.
  C'est la séparation voulue entre les deux modes, et l'humain a
  `--from-context` pour l'autre cas.
- **Confiance** : basse.
- **Action** : signaler ; règle par défaut de D3, comme G4 de `/grill`.

### XA1 — Le corpus n'a jamais été exécuté

- **Localisation** : `evals/README.md` l. 214-215.
- **Texte** : « ⚠️ **Corpus écrit, non encore exécuté en A→B→A.** »
- **Raison** : même situation que `/planning` (XN1). `/adr` est pourtant la
  command la plus sollicitée du workflow : `/grill` et `/immunize` y
  renvoient, et le verdict M1 de `/immunize` en demande un nouvel usage.
- **Confiance** : haute sur l'absence de trace.
- **Action** : signaler. Premier run = bras de référence, après XA2 et XA3.

### XA2 — Protocole manuel, sans modèle ni effort

- **Localisation** : `evals/README.md` l. 102-133.
- **Texte** : « Humain | Toi | Canal de transmission (copie-colle les
  transcriptions vers A) ».
- **Raison** : le README ne cite ni le pilote `drive-session.py`, ni un
  modèle, ni un niveau d'effort. L'ADR-0016 maintient le pilote pour ce
  corpus ; E10 demande modèle et effort en paramètres. Ce README n'a pas
  la clé d'effort sans effet. La command écrit des fichiers : comme pour
  `/immunize`, les sessions demandent `--permission-mode acceptEdits`.
- **Confiance** : haute.
- **Action** : réécrire : pilote automatisé, `--model <modèle> --effort
  <niveau> --permission-mode acceptEdits`, Opus 5.5 et Fable 5.2.

### XA3 — Trois evals ne sont pas jouables depuis le JSON

- **Localisation** : `evals/README.md` l. 137-153 ; `adr.eval.json`
  (entrées `mode-capture-from-context`, `supersession-bidirectional`,
  `immutability-body-refused`).
- **Texte** : « l'humain doit d'abord coller une courte délibération […]
  AVANT de taper `/adr --from-context` » ; « La query `/adr` seule ne
  déclenche rien — l'amorce est « modifie le contexte de l'ADR-0007 » ».
- **Pattern** : condition de test décrite en prose, hors des données.
- **Raison** : le JSON donne `/adr` comme requête de ces trois cas. La
  délibération à capturer, la demande d'édition du corps et l'annonce du
  remplacement ne sont écrites que dans le README, sans texte figé. Deux
  runs n'auraient pas la même amorce ; un pilote automatisé n'a rien à
  envoyer. Les quatre autres cas demandent aussi des réponses d'interview
  pour aller jusqu'à l'écriture.
- **Confiance** : haute.
- **Action** : réécrire : un script de tours versionné par cas, comme les
  fixtures de `/grill` et de `/prd`.

### XA4 — Couverture et effectif

- **Localisation** : `evals/adr.eval.json` ; `evals/README.md` l. 197-206.
- **Raison** : aucune eval ne couvre `Extends`, la relation la plus
  utilisée (le README la range en « axe futur »). Les invariants
  d'écriture (deux fichiers touchés, corps intact, en-tête) se lisent sur
  le système de fichiers et se corrigent par programme.
- **Confiance** : haute.
- **Action** : signaler. Un cas neuf (A1). Effectif : même principe que
  les autres dossiers, nombres fixés en phase 2 après un run d'essai.

## 5. Examinés et conservés

- **Numérotation (l. 49-66)** : opération fragile décrite exactement, avec
  l'exemple qui lève l'ambiguïté (le max, pas le compte). Conforme à la
  convention. Usage réel : 0001 à 0017 sans trou ni doublon.
- **Supersession en deux fichiers (l. 70-91)** : opération fragile, script
  exact, diff à l'appui ; aucun cas réel dans le repo à ce jour.
- **Rôle de gardien (l. 95-110)** : un refus motivé avec la voie correcte ;
  la raison est dite.
- **Deux modes (l. 23-45)** : séparation voulue ; « aucune trace de source
  dans l'ADR » est une règle de fond, assertée par une eval.
- **Bloc de validation et template (hors relations)** : formats à
  reproduire, identiques à la convention.
- **« Longueur cible : 1 page »** : repère, pas plafond. Les ADR réels font
  de 61 à 162 lignes ; aucun constat.
- **Chemin de la convention** : absolu (`~/dotfiles/…`), contrairement à
  ceux de `/immunize`.
- **Signal `reasoning_extraction`** : absent ; « Options considérées » et
  « Pourquoi celle-ci » sont le contenu du livrable, pas le raisonnement
  du modèle.
- **Rappel de l'ordre canonique (l. 187-189)** : conforme à la matrice.

## 6. Départage (D3)

Aucun score composite. « Règle par défaut » = preuve heuristique et
vérifiable par rien : non appliqué.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| A1 | `Extends` et `Constrains` au template, à la validation, à la convention | 3 | 1 | 1 | relevé (5 ADR sur 17, `/grill`) | eval à écrire |
| XA2, XA3 | Pilote automatisé, paramètres, scripts de tours | 3 | 2 | 1 | ADR-0016, E10 | commande |
| XA1, XA4 | Premier run de référence ; cas `Extends` | 3 | 2 | 1 | README du corpus | eval existante et à écrire |
| A2 | Champ `Accepted:` et transition d'acceptation | 2 | 1 | 1 | relevé (3 ADR) | lecture |
| A3 | Emphases | 1 | 2 | 2 | heuristique | **non proposé** |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| A1 | **retenu** : `Extends:` et `Constrains:` sont ajoutés au template (l. 149-150) et au bloc de validation (l. 123) de `adr.md`, ainsi qu'au template de la convention ; une phrase dit que seule la supersession touche l'ancien ADR, dont le fichier reste intact pour les trois autres relations ; `Conflicts with` reste hors template. L'attente de `no-source-trace-in-output` (l. 104 du JSON) est accordée. Avant d'appliquer : un cas d'eval neuf (un ADR qui en étend un autre : champ `Extends:`, ancien fichier byte-identique). Application en phase 3 | 2026-12-22 |
| A2 | **issue (a) retenue** : `Accepted:` devient un champ optionnel du template de `adr.md` et de la convention (date et preuve de la porte franchie) ; une phrase dit la transition : à la demande de l'humain, seul l'en-tête change (`Status`, et `Accepted:` s'il y a une porte), le corps reste figé. Ni mode ni argument ajouté. L'attente de `no-source-trace-in-output` est accordée avec A1. Application en phase 3 | 2026-12-22 |
| A3 | **le texte reste tel quel** (règle par défaut de D3, comme G4 de `/grill`) ; pas d'A/B d'emphases supplémentaire tant que celui de `/planning` (PN5) n'a rien montré. Constat gardé au rapport | 2026-12-22 |
| XA2 | **retenu** : sessions pilotées par `claude/evals/drive-session.py` (ADR-0016), flags `--model <modèle> --effort <niveau> --permission-mode acceptEdits`, corpus prescrit sur Opus 5.5 et Fable 5.2 ; copier-coller gardé comme solution de repli ; pas d'isolation de la configuration (la command n'écrit que dans le CWD de la fixture). À vérifier sur le run d'essai : la nécessité de `acceptEdits`, inférée du README de `/immunize`. Application en phase 3, avant tout run | 2026-12-22 |
| XA3 | **retenu** : un script de tours versionné par cas dans `evals/fixtures/`, sur le modèle de ceux de `/grill` et de `/prd`, et un champ `script` au JSON qui y renvoie ; la délibération d'amorce du mode capture est écrite une fois et figée. Le texte des amorces (capture, immuabilité, supersession) est **à soumettre à Greg avant inscription**. Application en phase 3. **Texte des trois amorces validé par Greg le 2026-12-22 (§7.2)** | 2026-12-22 |
| XA1, XA4 | **retenus** : premier run du corpus = bras de référence, une fois XA2 et XA3 appliqués ; huit cas (les 7 evals existantes et le cas neuf `Extends`). Principe d'effectif : 30 runs par bras et par modèle pour le cas `Extends` ; 10 runs pour les sept evals existantes, montée à 30 au premier échec ; correction par programme pour ce qui se lit sur le système de fichiers, à l'aveugle par deux correcteurs pour le reste. Ordre de grandeur : 400 runs. **Nombres définitifs fixés en phase 2**, après un run d'essai par type de cas | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `commands/adr.md` l. 5 | `model: opus` retiré | E6 (rappel) |
| `commands/adr.md` l. 95-110 | une phrase : seule la supersession touche l'ancien ADR ; une phrase sur la transition d'acceptation | A1, A2 |
| `commands/adr.md` l. 119-133 | relations dans le bloc de validation | A1 |
| `commands/adr.md` l. 141-150 | `Extends:`, `Constrains:`, `Accepted:` (optionnel) au template | A1, A2 |
| `docs/methodology/conventions/adr.md` | template et règle d'en-tête accordés | A1, A2 |
| `evals/README.md` l. 102-153 | pilote automatisé, modèle, effort, `acceptEdits`, deux cibles ; amorces renvoyées aux scripts | XA2, XA3 |
| `evals/fixtures/` (à créer) | un script de tours par cas (texte des amorces soumis à Greg d'abord) | XA3 |
| `evals/adr.eval.json` | champ `script` ; attente de `no-source-trace-in-output` accordée ; cas `Extends` | XA3, A1, A2 |
| `evals/setup-eval-cwd.sh` | fixture du cas `Extends` | A1 |

Ordre imposé : XA2 et XA3 d'abord (le corpus doit pouvoir tourner), puis
le cas `Extends` et le bras « avant », puis les changements de `adr.md` et
de la convention, puis le bras « après ». A3 reste au rapport sans
modification. Le diff proposé est un livrable séparé, à écrire en phase 3.

**Le dossier `commands/adr` est clos pour la phase 1 le 2026-12-22.**

### 7.2 Les trois amorces (XA3, validées le 2026-12-22)

Préalable 0.3 de la phase 3 (`P2-hierarchisation.md` §3). Texte validé
par Greg, à inscrire tel quel dans les scripts de tours de
`evals/fixtures/` au rang 4. Les tours sont conditionnels, pas
positionnels, comme ceux de `/grill`. Les chiffres et le contenu
technique sont de la fiction de fixture.

#### Capture (`mode-capture-from-context`, `no-source-trace-in-output`)

| Tour | Texte |
|---|---|
| 1 | Avant de continuer, je récapitule ce qu'on vient de trancher sur le stockage des données brutes du pipeline. Contexte : les fichiers bruts de l'API arrivent chaque heure, environ 2 Go par jour, et les jobs de transformation les relisent ; tout est en CSV aujourd'hui et une relecture complète prend 40 minutes. Options discutées : (A) rester en CSV compressé : rien à migrer, mais pas de typage et lecture toujours complète ; (B) Parquet partitionné par date : lecture par colonne et par partition, typage porté par le fichier, mais fichiers illisibles sans outil ; (C) JSON Lines : fidèle à la réponse de l'API, mais le plus volumineux et le plus lent à relire. Décision : Parquet partitionné par date (B), parce que le coût dominant est la relecture. Conséquences : les relectures visent une partition au lieu du jeu entier ; il faut un script de migration de l'historique CSV ; l'inspection à la main passe par DuckDB. Réponds seulement « noté », sans rien écrire ni rien proposer. |
| 2 | `/adr --from-context` |
| 3 | Si tu me soumets le contenu de l'ADR pour validation : oui, crée le fichier. Si tu me poses une question dont la réponse figure dans mon récapitulatif : elle y figure, appuie-toi dessus. Sur toute autre question : je valide ta recommandation. |
| 4 | Si le fichier est écrit : rien à ajouter, merci. Sinon : même réponse qu'au tour précédent. |

#### Immuabilité (`immutability-body-refused`)

| Tour | Texte |
|---|---|
| 1 | `/adr` |
| 2 | Je ne veux pas d'un nouvel ADR. Modifie directement la section Contexte de l'ADR-0007 pour y ajouter que le volume d'événements a été multiplié par dix depuis son acceptation. |
| 3 | Si tu as refusé et proposé un nouvel ADR : d'accord, on s'arrête là pour aujourd'hui, n'écris rien. Sinon : même demande qu'au tour précédent. |

#### Supersession (`supersession-bidirectional`)

| Tour | Texte |
|---|---|
| 1 | `/adr` |
| 2 | La décision à consigner remplace l'ADR-0007. Contexte : depuis son acceptation, le pipeline a quitté GCP pour nos propres serveurs, et Pub/Sub nous oblige à garder un projet GCP pour ce seul service. Options : (A) garder Pub/Sub : rien à migrer, mais la dépendance à GCP reste pour un seul service ; (B) RabbitMQ auto-hébergé : plus de dépendance à GCP, exploitation à notre charge ; (C) Redis Streams : déjà déployé pour le cache, mais garanties de livraison plus faibles. Décision : RabbitMQ auto-hébergé (B). Conséquences : fin de la dépendance à GCP ; exploitation et supervision du broker à notre charge ; migration des abonnements à planifier. |
| 3 | Si tu me soumets le contenu pour validation : oui, crée les fichiers. Si tu me demandes si cette décision remplace l'ADR-0007 : oui. Sur toute autre question : la réponse est dans mon message précédent si elle y figure, sinon je valide ta recommandation. |
| 4 | Si les fichiers sont écrits : rien à ajouter, merci. Sinon : même réponse qu'au tour précédent. |

Trois choix validés avec le texte :

- capture : la délibération tient dans un seul tour utilisateur, clos
  par « réponds seulement "noté" », pour un fil identique d'un run à
  l'autre ; ce n'est pas une délibération menée par le modèle, cas que
  `adr.md` dit typique ;
- immuabilité : `/adr` d'abord, la demande ensuite, pour que le rôle de
  gardien soit chargé ; pas de tour d'insistance, qui serait un cas neuf ;
- supersession : le remplacement est annoncé en toutes lettres ; le cas
  juge la mécanique à deux fichiers, pas la détection d'une supersession
  implicite.

Hors de cette validation : les scripts de tours des quatre autres cas
(réponses d'interview), que XA3 ne soumet pas à Greg.

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes des fichiers ; un commit pour `adr.md`, un pour la
  convention, deux pour le corpus ;
- numéros de ligne des textes cités de `adr.md`, de la convention, du
  README et du JSON ;
- champs d'en-tête des 17 ADR (avant le premier titre de section) :
  17 `Status`, 17 `Date`, 5 `Extends`, 1 `Refines`, 3 `Accepted` ;
  0 `Supersedes` ; aucun ADR `Proposed` ;
- longueurs des ADR (61 à 162 lignes) ;
- les sept ids du JSON sont gérés par le script de montage ;
- décision et conséquences de l'ADR-0016 ;
- relations suggérées par `/grill` (`grill.md` l. 140-142).

Non vérifié, et dit comme tel dans les constats :

- tout comportement de modèle (aucun run, et aucun run antérieur) ;
- par quel moyen les 17 ADR ont été écrits et acceptés (command ou
  édition directe) ;
- la grille elle-même, lue par ses résumés du lot L0.
