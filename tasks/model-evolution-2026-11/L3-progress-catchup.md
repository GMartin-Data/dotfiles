# Lot L3 — `commands/progress` et `commands/catchup`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2, grain D6). Deux
> fichiers uniques, sans corpus, lus ensemble parce qu'ils forment une
> paire : l'un écrit `progress.md`, l'autre le relit. **Phase 1 : aucun
> fichier de `claude/` n'est modifié, aucun diff n'est proposé ici.**
> Verdicts à rendre un par un (§7).
>
> Cibles (D2) : `/progress` sera lue par le modèle de session, **Opus 5.5 ou
> Fable 5.2** (E3 retire son pin) ; `/catchup` reste épinglée sur
> **Haiku 5.5** (E2). Grille : `shared/prompt-audit.md`, par ses résumés
> (`L0-lectures.md` §2 et §3).
>
> Réserve de lecture : l'auditeur est Fable 5.2. Aucune sonde n'a été
> lancée. Les seuls faits d'usage cités viennent de l'historique git de
> `progress.md` et de `tasks/progress-archive.md`.

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`wc -l`, `git log`, `git blame`, `git show --numstat`).

| Fichier | Lignes | Dernière modification | Evals |
|---|---|---|---|
| `claude/commands/progress.md` | 59 | 2026-10-04 (fenêtre glissante, items reconduits) | aucune |
| `claude/commands/catchup.md` | 25 | 2026-03-09 | aucune |

(`wc -l` donne 58 et 24 : la dernière ligne de chaque fichier n'a pas de
saut final.)

Fichiers que la paire manipule : `progress.md` (413 lignes, 3 checkpoints)
et `tasks/progress-archive.md` (6 009 lignes).

`/catchup` n'a pas été touchée depuis mars : elle précède la matrice de
responsabilité, les ADR-0001 et 0013 sur le PRD, la fenêtre glissante de
`/progress` et les quatre modèles en service.

## 2. Points transversaux

### T1 — Modèle et effort

| Command | Aujourd'hui | Après la phase 3 |
|---|---|---|
| `/progress` | `model: sonnet`, pas d'`effort` | pin retiré, `effort: medium` écrit (E3) |
| `/catchup` | `model: haiku`, pas d'`effort` | pin gardé, `effort: medium` écrit (E2) |

Aucun constat nouveau sur ces lignes.

### T2 — Aucune eval, mais une trace d'usage

Les deux commands sont parmi les sept surfaces sans corpus (`plan.md`
§3.7). `/progress` laisse pourtant une trace vérifiable à chaque usage :

| Contrôle sur les 8 derniers checkpoints (2026-10-26 au 2026-12-21) | Résultat |
|---|---|
| `tasks/progress-archive.md` : lignes supprimées | **0 sur les 8** (insertions seules, de 66 à 153 lignes) |
| Lignes ajoutées à l'archive contre lignes retirées de `progress.md` | égales à une ligne près, les 8 fois |
| Heure du checkpoint contre heure du commit (4 contrôlés) | 1 à 12 minutes d'écart |

La mécanique de la fenêtre glissante tient donc en pratique. Par quel outil
elle s'exécute n'est pas connu (PR2).

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **signaler**. « — » = aucun constat.

### 3.1 `progress.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-5 | Frontmatter | déjà tranché ; outils à compléter | E3, PR1, PR2 |
| 7-13 | État git injecté, identifiant de session | garder ; date à ajouter | PR1 |
| 17-19 | Lectures préalables | garder | — |
| 20-43 | Gabarit du checkpoint | garder | CA2 (mention) |
| 45-46 | Montrer avant d'écrire | garder | — (§5) |
| 48-53 | Fenêtre glissante, archive | garder ; outil à signaler | PR2 |
| 55-59 | Corollaire : le checkpoint de tête se suffit | garder | — (§5) |

### 3.2 `catchup.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-5 | Frontmatter | déjà tranché | E2 |
| 7-11 | État git injecté | garder | — |
| 13-17 | Fichiers à lire | réécrire | CA1, CA3 |
| 19-23 | Résumé en 3 parties | garder ; partie 3 à accorder | CA2 |
| 25 | Concision | garder | — |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### PR1 — Le gabarit demande une heure que rien ne fournit

- **Localisation** : `progress.md` l. 3, l. 7-13, l. 23.
- **Texte** : « Date : [YYYY-MM-DD HH:MM] » ; `allowed-tools: Read, Write,
  Bash(git status:*), Bash(git diff:*), Bash(git branch:*)`.
- **Pattern** : opération fragile laissée sans moyen.
- **Raison** : la command injecte l'état git et l'identifiant de session,
  pas la date. `date` n'est pas dans les outils accordés. Les heures
  relevées sont pourtant justes (T2) : le modèle les obtient autrement,
  au prix d'un appel ou d'une demande d'autorisation, non vérifié. Trois
  erreurs de date ont par ailleurs été corrigées dans cet audit
  (`progress.md`, « erreurs corrigées » des trois checkpoints).
- **Confiance** : haute sur l'écart ; basse sur un tort.
- **Action** : réécrire : une ligne « Date : » injectée comme les lignes
  git (`date '+%F %H:%M'`), et `Bash(date:*)` aux outils accordés.

### PR2 — La fenêtre glissante se fait sans l'outil qui l'insère

- **Localisation** : `progress.md` l. 3 et l. 48-53.
- **Texte** : « Déplace tout ce qui dépasse, tel quel, en tête de
  `tasks/progress-archive.md` […]. Jamais de résumé ni de réécriture — on
  coupe, on ne condense pas. »
- **Pattern** : opération fragile ; outils accordés incomplets.
- **Raison** : les outils accordés sont `Read` et `Write`. Avec eux seuls,
  insérer un bloc en tête de l'archive revient à réécrire ses 6 009 lignes
  à travers le modèle, ce que la consigne interdit. `Edit` n'est pas
  accordé. Les huit derniers déplacements sont propres (T2) : ils passent
  donc par un autre moyen, sans doute `Edit` sous demande d'autorisation.
  `/immunize` a connu le même écart et l'a corrigé à son premier run
  (« l'append naturel passe par Edit, absent des allowed-tools
  d'origine »). L'archive grossit d'une centaine de lignes par checkpoint.
- **Confiance** : haute sur l'écart ; moyenne sur le moyen réel.
- **Action** : réécrire : `Edit` aux outils accordés. Au-delà : une
  rotation faite par script plutôt que par le modèle est une candidate du
  lot L6, à joindre au C6 de L2 (hook pour `/progress`).

### CA1 — La liste de lecture de `/catchup` date de mars

- **Localisation** : `catchup.md` l. 14-17.
- **Texte** : « - progress.md (source de vérité sur l'avancement)
  - PRD.md (intention initiale, figé) - CLAUDE.md (conventions) ».
- **Pattern** : faits périmés ; ligne que le modèle sait déjà.
- **Raison** :
  - **`CLAUDE.md`** est déjà chargé dans toute session ; le relire
    n'apporte rien et coûte un appel sur Haiku, qui suit la consigne à la
    lettre.
  - **`PRD.md` « figé »** : depuis les ADR-0001 et 0013, le PRD est une
    baseline révisable par ADR, dont les acceptance criteria se cochent en
    cours de route.
  - **`PLAN.md` est absent**, alors que la matrice fait coder « selon PLAN
    courant » et que le CLAUDE.md global le range parmi les fichiers de
    contexte d'une reprise.
  - **Les ADR sont absents**, alors que la matrice dit « `/catchup` lit
    progress.md (+ ADRs récents si pertinents) » (l. 89) et que
    `progress.md` ne garde des décisions que le pointeur vers l'ADR.
- **Confiance** : haute sur les quatre écarts.
- **Action** : réécrire la liste. **À décider par Greg** : son contenu.
  Lire PRD et PLAN à chaque reprise a un coût ; ne lire que `progress.md`
  et les ADR qu'il pointe suit la matrice au plus près.

### CA2 — La partie 3 du résumé cherche une section que `/progress` n'écrit pas

- **Localisation** : `catchup.md` l. 23 ; `progress.md` l. 22-42.
- **Texte** : « **Décisions en suspens** — si progress.md mentionne des
  points ouverts ».
- **Pattern** : contradiction entre deux fichiers d'instructions.
- **Raison** : le gabarit de `/progress` a six sections (Tâches
  complétées, En cours, Prochaines étapes, Écarts vs PRD, Décisions
  prises, Blocages). Aucune ne s'appelle « points ouverts » ni
  « décisions en suspens ». `/catchup` doit les déduire des prochaines
  étapes, où elles sont mêlées aux tâches.
- **Confiance** : moyenne.
- **Action** : signaler. Deux issues : accorder la partie 3 aux sections
  qui existent (blocages, écarts vs PRD, décisions qui attendent l'humain
  dans les prochaines étapes) ; ou ajouter une section au gabarit de
  `/progress`.

### CA3 — Rien ne dit que le checkpoint de tête fait foi

- **Localisation** : `catchup.md` l. 15 ; `progress.md` l. 48-56.
- **Texte** : « progress.md (source de vérité sur l'avancement) » ; côté
  `/progress` : « le checkpoint de tête doit se suffire ».
- **Pattern** : contexte manquant.
- **Raison** : `progress.md` porte trois checkpoints. Les deux anciens
  contiennent des états dépassés (un fichier « non commité » le 6 décembre
  est commité depuis). `/progress` écrit le checkpoint de tête pour qu'il
  se suffise, mais `/catchup` ne sait pas que les deux autres ne sont que
  de l'historique : elle lit 413 lignes là où 142 font foi.
- **Confiance** : moyenne. Aucune reprise fautive n'est consignée.
- **Action** : réécrire : une phrase (le premier checkpoint fait foi, les
  suivants ne servent que de contexte).

### PC1 — Aucune eval pour la paire

- **Localisation** : `plan.md` §3.7.
- **Raison** : sans corpus, la vérification en phase 3 se réduit à une
  sonde manuelle (D3). `/catchup` tient en un tour et ne modifie rien :
  c'est le cas que l'ADR-0016 destine au runner officiel. `/progress`
  s'étale sur plusieurs tours et écrit ; sa trace git (T2) tient lieu de
  contrôle.
- **Confiance** : haute sur l'état.
- **Action** : signaler. À décider par Greg : un cas à un tour pour
  `/catchup` (un `progress.md` dont un ancien checkpoint contredit le
  premier), qui vérifierait CA1 à CA3 ; ou la sonde manuelle seule.

## 5. Examinés et conservés

- **« Montre-moi la mise à jour AVANT d'écrire » (`progress.md` l. 45)** :
  arrêt nommé et borné, raison d'être de la command (« human-in-the-loop »
  dans sa description). Sous mode auto, c'est un arrêt sur lequel le
  prompt compte explicitement.
- **Fenêtre de 3 checkpoints, « on coupe, on ne condense pas »** : règle
  d'octobre, tenue sur 8 checkpoints (T2).
- **Corollaire sur les items reconduits (l. 55-59)** : la raison est dite
  (un checkpoint antérieur sortira de la fenêtre) ; le checkpoint du
  2026-12-21 l'applique (point 13).
- **Gabarit « Décisions prises » (l. 39)** : conforme à la matrice
  (pointeurs vers les ADR, décision en clair pour le seul track léger).
- **État git injecté dans les deux commands** : les commandes sont
  couvertes par les outils accordés.
- **« Sois concis. Pas de reformulation du PRD ou du CLAUDE.md »
  (`catchup.md` l. 25)** : borne utile pour un résumé de reprise ; pas un
  plafond chiffré.
- **`/catchup` sur Haiku 5.5** : prompt court, tâche en lecture seule ;
  les réserves du guide Haiku (`L0-lectures.md` §3.4) ne s'y appliquent
  pas à `medium`.

## 6. Départage (D3)

Aucun score composite.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| CA1 | Liste de lecture de `/catchup` | 3 | 1 | 2 | relevé (matrice, ADR-0001, 0013) | sonde, ou cas à un tour |
| CA3 | Le checkpoint de tête fait foi | 2 | 1 | 1 | relevé | sonde, ou cas à un tour |
| PR2 | `Edit` aux outils de `/progress` | 2 | 1 | 1 | relevé ; précédent `/immunize` | prochain checkpoint (trace git) |
| PR1 | Date injectée, `Bash(date:*)` | 1 | 1 | 1 | relevé | prochain checkpoint |
| CA2 | Partie 3 accordée au gabarit | 1 | 1 | 1 | relevé | sonde, ou cas à un tour |
| PC1 | Un cas à un tour pour `/catchup` | 2 | 2 | 1 | ADR-0016 | — |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| CA1 | **issue (a) retenue** : `/catchup` lit `progress.md`, puis les ADR que son premier checkpoint pointe dans « Décisions prises » ; `PRD.md` et `PLAN.md` seulement si la prochaine étape y renvoie. `CLAUDE.md` sort de la liste (déjà chargé) ; le mot « figé » disparaît. Application en phase 3 | 2026-12-22 |
| CA2 | **issue (a) retenue** : la partie 3 du résumé de `/catchup` (l. 23) devient « ce qui attend une décision de l'humain », tirée des blocages, des écarts vs PRD et des prochaines étapes marquées comme à trancher. Le gabarit de `/progress` ne change pas. Application en phase 3 | 2026-12-22 |
| CA3 | **issue (b) retenue** : `/catchup` ne lit que le premier checkpoint de `progress.md` (jusqu'au premier « Checkpoint précédent ») ; les suivants seulement si le premier y renvoie. Tient parce que `/progress` interdit de reconduire un item par référence à un checkpoint antérieur (l. 55-59). Application en phase 3 | 2026-12-22 |
| PR1 | **retenu** : une ligne « Date : » est injectée dans le bloc de tête de `/progress`, comme les lignes git (`date '+%F %H:%M'`), et `Bash(date:*)` est ajouté aux outils accordés. Vérification : au checkpoint suivant, l'heure inscrite correspond à celle du commit, sans appel de date dans la session. Application en phase 3 | 2026-12-22 |
| PR2 | **issue (b) retenue** : `Edit` est ajouté aux outils accordés de `/progress` (application en phase 3) ; **candidate versée au lot L6** : la rotation de la fenêtre glissante faite par un script plutôt que par le modèle, à instruire avec le C6 de L2 (hook pour `/progress`), sans engagement. Vérification de `Edit` : au checkpoint suivant, l'archive ne reçoit que des insertions, sans demande d'autorisation | 2026-12-22 |
| PC1 | **issue (a) retenue** : un cas à un tour pour `/catchup`, sur le runner officiel `claude plugin eval` (ADR-0016) : un `progress.md` dont un ancien checkpoint contredit le premier et qui pointe un ADR. Attentes : le résumé suit le premier checkpoint, l'ADR pointé est lu, `CLAUDE.md` n'est pas relu, la partie 3 reprend les points à trancher. Aucune eval pour `/progress` (sa trace git tient lieu de contrôle). Effectif visé : 30 runs par bras sur Haiku 5.5, soit 60 runs courts ; **nombre définitif en phase 2**. À contrôler sur le run d'essai : l'effort réellement appliqué par le runner (reste ouvert de `progress.md`) | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `commands/catchup.md` l. 1-5 | `effort: medium` écrit, pin `haiku` gardé | E2 (rappel) |
| `commands/catchup.md` l. 13-17 | lecture : premier checkpoint de `progress.md`, puis les ADR qu'il pointe ; PRD et PLAN si la prochaine étape y renvoie ; `CLAUDE.md` retiré | CA1, CA3 |
| `commands/catchup.md` l. 23 | partie 3 : ce qui attend une décision de l'humain | CA2 |
| `commands/progress.md` l. 1-5 | pin `sonnet` retiré, `effort: medium` écrit ; `Edit` et `Bash(date:*)` accordés | E3 (rappel), PR1, PR2 |
| `commands/progress.md` l. 7-13 | ligne « Date : » injectée | PR1 |
| `claude/evals/` (à créer) | un cas à un tour pour `/catchup`, au format du runner | PC1 |

Ordre : le cas d'eval et son bras « avant » d'abord, puis les trois
changements de `catchup.md`, puis le bras « après ». Les changements de
`progress.md` se vérifient au checkpoint qui suit leur application.
Versé au lot L6 : la rotation de la fenêtre glissante par script (PR2).

**Les dossiers `commands/progress` et `commands/catchup` sont clos pour la
phase 1 le 2026-12-22. Les sept commands du lot L3 sont auditées.**

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes des deux commands, de `progress.md` et de l'archive ;
- commits des deux commands ; `git blame` des l. 13-25 de `catchup.md` ;
- `git show --numstat` des 8 derniers commits touchant l'archive
  (insertions et suppressions des deux fichiers) ;
- heure du checkpoint contre heure du commit pour `957966e`, `020a501`,
  `00e9b32`, `e99a911` ;
- positions des trois checkpoints dans `progress.md` (l. 1, 144, 277) ;
- lignes 89, 93 et 164 de la matrice ; verdicts E2 et E3
  (`L1-epinglages.md` l. 221-222) ;
- absence de dossier d'evals pour les deux commands.

Non vérifié, et dit comme tel dans les constats :

- par quel outil `/progress` obtient l'heure et insère dans l'archive
  (PR1, PR2) ;
- tout comportement de `/catchup` sur Haiku 5.5 (aucune sonde) ;
- la grille elle-même, lue par ses résumés du lot L0.
