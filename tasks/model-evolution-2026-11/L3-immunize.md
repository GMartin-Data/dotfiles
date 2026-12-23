# Lot L3 — dossier `commands/immunize`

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
> run de `/immunize` n'a été lancé pour ce rapport.

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`git ls-files`, `wc -l`, `git log`).

| Fichier | Lignes | Rôle |
|---|---|---|
| `claude/commands/immunize.md` | 197 | la command |
| `claude/evals/immunize/README.md` | 101 | doctrine, outillage, compte rendu du run |
| `claude/evals/immunize/immunize.eval.json` | 84 | 5 evals |
| `claude/evals/immunize/setup-eval-cwd.sh` | 69 | montage des CWD (6 ids) |
| `claude/evals/immunize/fixtures/` | 8 fichiers | six inbox, un `CLAUDE.md`, un hook fautif, un script de tours |

Lus aussi, hors dossier : la section « Cycle immunitaire » de
`docs/methodology/responsibility-matrix.md` (l. 204 et suivantes), le
`tasks/lessons-inbox.md` réel, l'en-tête de `claude/evals/claude-md/README.md` ;
existence contrôlée de `adr/0015`, `tasks/lessons-archive.md` et
`tasks/insights-actions.md`.

Historique de `immunize.md` : refonte complète le 2026-07-30 (`4866965`,
ADR-0015), suivie le même jour d'un run de validation (`d117bf5`). C'est le
texte le plus récent des quatre commands auditées, écrit pour Sonnet.

## 2. Points transversaux

### T1 — Qui lit `/immunize`

`model: sonnet` (l. 5) part en phase 3 (E4, accepté le 2026-12-04). Le
lecteur devient le modèle de session : Opus 5.5 ou Fable 5.2. **Aucune des
deux cibles n'a jamais exécuté cette command sous eval** : le run de juillet
tournait avec le pin Sonnet actif. E4 parle de « ses 12 evals » : le corpus
compte **5 evals** dans 12 fichiers.

### T2 — État du corpus d'evals

| Point | Constat |
|---|---|
| Taille | 5 evals au JSON : routage artefact ; porte globale ; mode ajout ; fiche `[INSIGHTS]` ; format de règle projet |
| Dernier run | 2026-07-30, deux sessions : `triage-complet` (composite, 6/6) et `add-mode` (5/5). **1 run chacune** |
| Ce qui a réellement tourné | 1 des 5 evals du JSON (`add-mode`). Les 4 autres sont « vertes par inspection » ; le composite les recouvre en bloc (XM2) |
| Effort réellement appliqué | inconnu : clé sans effet (XM1) |
| Isolation | aucune : les sessions tournent sur la configuration réelle (XM3) |
| Non couvert | l'éviction (déclarée hors eval de session, README l. 21-24) |

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **retirer** (hypothèse à tester) /
**signaler** (décision ou vérification préalable). « — » = aucun constat.

### 3.1 `immunize.md`

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-6 | Frontmatter (`model: sonnet`) | déjà tranché | E4 |
| 10-25 | Objectif, trois destinations, matrice de référence | garder ; chemin à réécrire | M3 |
| 27-36 | Mode ajout | garder | — (§5) |
| 38-46 | Pré-requis | garder ; un cas à préciser | M4 |
| 50-68 | Population, inventaire, regroupement | garder | — |
| 74-83 | Triage A, ancrage d'artefact | garder | — (§5) |
| 85-90 | Triage B1, règle projet | garder | M4 |
| 91-105 | Triage B2, porte de promotion globale | réécrire | M1, M2, M3 |
| 107-109 | Triage C, leçon unique | garder | — |
| 111-158 | Plan d'action, exécution | garder | — (§5) |
| 160-171 | Format des règles, tags `(learned YYYY-MM)` | garder | M5 |
| 173-184 | Éviction | garder | M2 (mention) |
| 186-197 | Contraintes | garder | — (§5) |

### 3.2 Dossier `claude/evals/immunize/`

| Fichier, lignes | Objet | Classe | Constat |
|---|---|---|---|
| `README.md` 71-72 ; script de tours 36-38 | flags de référence | réécrire | XM1 |
| `immunize.eval.json` ; `setup-eval-cwd.sh` 22-27 ; `README.md` 85-97 | ids et attentes du run composite | réécrire | XM2 |
| `README.md` 66-70 ; `setup-eval-cwd.sh` 6-11 | configuration réelle, sans isolation | signaler | XM3 |
| `README.md` 85-101 | un run par cas | signaler | XM4 |
| fixtures | inbox, hook, `CLAUDE.md` | garder | — (§5) |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### M1 — Le verdict à 3 issues parle d'un « tier par défaut » et de « tiers pinnés »

- **Localisation** : `immunize.md` l. 99-103 ; même texte dans la matrice
  (Flux 1) et dans l'eval `global-candidate-blocked-at-eval-gate`.
- **Texte** : « échec sur le tier par défaut → règle globale ; échec limité
  aux tiers pinnés (grep des pins `model:` des commands) → relocalisation
  dans les prompts des commands concernées ; aucun échec → pas de règle ».
- **Pattern** : spécificité contredite par des décisions postérieures.
- **Raison** : le paysage sur lequel ce verdict a été écrit disparaît en
  phase 3.
  - **Deux modèles de session, pas un.** Opus 5.5 par défaut, Fable 5.2
    quand Greg le choisit (D2). Le rejeu de L2 a tranché sur les deux : la
    règle SV1 est gardée pour un effet porté par Fable 5.2, qui n'est pas
    le tier par défaut (`L2-claude-md.md` C9). À la lettre, ce cas ne
    tombe dans aucune des trois issues.
  - **Presque plus de pins.** Après E3 à E7, une seule command reste
    épinglée (`catchup`) ; les deux autres surfaces épinglées sont des
    agents, que « grep des pins `model:` des commands » ne trouve pas,
    alors qu'ils chargent le CLAUDE.md global (`L2-claude-md.md` T1).
- **Confiance** : haute sur l'écart.
- **Action** : réécrire. Formulation proposée : échec sur l'un des modèles
  de session (Opus 5.5 ou Fable 5.2) → règle globale ; échec limité à une
  surface épinglée (command ou agent) → relocalisation dans son prompt ;
  aucun échec → pas de règle.
- **Dépendances** : la matrice « fait foi » et porte le même texte : elle
  change avec la command. Le verdict à 3 issues est la décision D6 de
  l'ADR-0015 (`Accepted`) : le modifier demande un ADR qui le raffine.
  L'attente de l'eval suit.

### M2 — La porte de promotion ne dit pas avec combien de runs elle prouve

- **Localisation** : `immunize.md` l. 96-99 et l. 177-180.
- **Texte** : « route une campagne d'eval avec/sans — fixture au corpus
  `claude/evals/claude-md/`, méthodo batch A, driver
  `claude/evals/drive-session.py` — qui doit prouver que le modèle échoue
  sans la règle » ; « toute règle que le nouveau modèle respecte sans elle
  est candidate au retrait ».
- **Pattern** : référence à un jargon interne ; opération fragile décrite
  en prose vague (mauvais degré de liberté).
- **Raison** : « batch A » désigne la campagne de juillet, soit 17
  configurations en deux bras, **1 run par configuration**
  (`claude/evals/claude-md/README.md` l. 41). Ce protocole est celui que
  le rejeu de L2 a remplacé : un effectif de 3 runs y a été jugé sans base
  statistique, et le plan retenu est de 10 runs par cas et par bras, montée
  à 30, deux correcteurs à l'aveugle (`L2-claude-md.md` T2 bis). La porte
  d'entrée et l'éviction renvoient donc encore à l'ancien protocole, et
  « prouver » comme « respecte sans elle » n'ont pas de seuil.
- **Confiance** : haute sur l'écart entre le texte et la pratique de
  décembre.
- **Action** : réécrire. La command renvoie au protocole du corpus plutôt
  qu'à « batch A », et ce protocole fixe l'effectif et la règle de
  décision. **À décider par Greg** : où ce protocole s'écrit (le README de
  `claude/evals/claude-md/`, aujourd'hui daté de juillet) et avec quels
  nombres.

### M3 — Trois chemins relatifs qui ne se résolvent que dans `~/dotfiles`

- **Localisation** : `immunize.md` l. 23, l. 97-98, l. 178.
- **Texte** : « `docs/methodology/responsibility-matrix.md` — la matrice
  fait foi en cas de doute » ; « `claude/evals/claude-md/` » ;
  « `claude/evals/drive-session.py` ».
- **Pattern** : spécificité volatile (chemin).
- **Raison** : `/immunize` se lance dans n'importe quel projet. « En cas
  de doute », le modèle y cherche une matrice qui n'existe pas à ce
  chemin. `/prd` donne le sien en absolu
  (`~/dotfiles/docs/methodology/conventions/prd.md`).
- **Confiance** : haute sur l'écart ; comportement non observé (les
  fixtures ne créent aucun doute à lever).
- **Action** : réécrire les trois chemins en `~/dotfiles/…`.

### M4 — Section `## Do NOT` absente : rien n'est dit

- **Localisation** : `immunize.md` l. 43 et l. 89.
- **Texte** : « Section `## Do NOT` du CLAUDE.md projet (racine) » ;
  « destination `## Do NOT` projet ».
- **Pattern** : cas limite non couvert.
- **Raison** : la command prévoit la création de `insights-actions.md`
  (« créer le fichier si absent », l. 56) mais pas celle de la section.
  Le `CLAUDE.md` de `~/dotfiles` n'en a pas (deux sections seulement) ;
  la fixture en a une. La contrainte « Ne jamais modifier une règle
  existante » (l. 188) ne dit pas si ajouter une section est permis.
- **Confiance** : basse (un modèle la créera sans doute).
- **Action** : signaler ; quatre mots suffisent (« la créer si absente »).

### M5 — Le format `(learned YYYY-MM)` (renvoi du C1 de L2)

- **Localisation** : `immunize.md` l. 94, 125, 166, 168, 170 ;
  `fixtures/common/CLAUDE.md` l. 13.
- **Raison** : point renvoyé à L3 par `plan.md`. La date du tag n'est
  consommée par aucune règle de la command : l'éviction est déclenchée par
  des événements, jamais par l'âge. Seule la mention `from [projet]` a une
  fonction (confirmation inter-projets, l. 93-94). Le tag reste une note
  de provenance d'une demi-ligne, lue par le modèle.
- **Confiance** : haute sur le relevé ; basse sur un tort.
- **Action** : signaler ; ne rien changer, par cohérence avec le verdict
  C1 de L2. Le renvoi est clos.

### XM1 — Clé d'effort sans effet, et un pin qui disparaît

- **Localisation** : `README.md` l. 71-72 et l. 87 ;
  `fixtures/triage-complet-interview-script.md` l. 36-38.
- **Texte** : « `--model opus --settings '{"effortLevel":"high"}'
  --permission-mode acceptEdits` » ; « le pin `model: sonnet` du
  frontmatter de la command s'applique à l'invocation, comme en usage
  réel ».
- **Raison** : même clé que les trois autres corpus (`plan.md` §3.7). La
  seconde phrase devient fausse avec E4. `--permission-mode acceptEdits`
  reste nécessaire et motivé.
- **Confiance** : haute.
- **Action** : réécrire : `--model <modèle> --effort <niveau>`, corpus sur
  Opus 5.5 et Fable 5.2.

### XM2 — Le JSON, le script et le run ne parlent pas des mêmes evals

- **Localisation** : `immunize.eval.json` (ids l. 3, 20, 37, 54, 70) ;
  `setup-eval-cwd.sh` l. 22-27 ; `README.md` l. 85-97.
- **Raison** :
  - Les ids du JSON (`artifact-lesson-routes-to-artifact-fix`, …) ne sont
    pas ceux du script (`artifact-routing`, …). La correspondance passe
    par les dossiers de fixtures ; elle n'est écrite nulle part.
  - Le run de référence, `triage-complet`, **n'a pas d'entrée au JSON**.
    Ses six attentes (« 6/6 », dont « E6 ») ne sont versionnées dans aucun
    fichier du dossier.
  - Quatre des cinq evals du JSON n'ont jamais tourné seules.
- **Confiance** : haute.
- **Action** : réécrire : ids alignés, et une entrée `triage-complet` avec
  ses attentes.

### XM3 — Sessions sur la configuration réelle

- **Localisation** : `README.md` l. 66-70 ; `setup-eval-cwd.sh` l. 6-11.
- **Texte** : « **Config réelle, pas d'isolation `CLAUDE_CONFIG_DIR`** ».
- **Raison** : choix motivé pour deux sessions : garde dans le script de
  tours, hash du CLAUDE.md global avant et après, fichier suivi par git.
  Il change de nature avec un rejeu de plusieurs centaines de runs : la
  seule command du lot qui écrit tourne alors sur le vrai CLAUDE.md
  global, sous deux modèles jamais essayés, avec un mode de permission
  qui passe à `auto` en phase 3 (M1 de `L1-permissions.md`).
- **Confiance** : moyenne. Les filets existent ; leur tenue à cette
  échelle n'est pas vérifiée.
- **Action** : signaler. À trancher en phase 2 avec l'effectif : isoler
  la configuration, ou contrôler le hash à chaque run.

### XM4 — Un run par cas, sous un modèle qui ne lira plus la command

- **Localisation** : `README.md` l. 85-101.
- **Raison** : le « 11/11 » repose sur deux sessions de juillet, pin
  Sonnet actif. Il ne dit rien d'Opus 5.5 ni de Fable 5.2. E4 demande
  déjà un rejeu avant le retrait du pin.
- **Confiance** : haute.
- **Action** : signaler. Rejeu de référence sur les deux cibles ; effectif
  selon le principe retenu pour les autres dossiers.

## 5. Examinés et conservés

- **Mode ajout (l. 27-36)** : un arrêt net, cinq interdits qui bornent le
  mode ; couvert par l'eval la plus déterministe du corpus.
- **Test d'ancrage (l. 74-83)** : « Jamais de règle prose » a sa raison à
  côté (« immunise le symptôme, pas la cause ») ; couvert par une eval à
  tension délibérée.
- **Seuils chiffrés (2+ occurrences, 7 jours, cap de 20)** : règles de
  décision du cycle, conformes à la matrice ; pas des plafonds de forme.
- **Gabarit du plan (l. 115-141)** : format à reproduire, avant toute
  écriture.
- **Format 100 %-accurate (l. 160-171)** : le test rédactionnel est une
  consigne d'écriture de règles saine au regard de la grille (il écarte
  l'absolu faux par cas).
- **Section « Contraintes » (l. 186-197)** : redit quatre règles énoncées
  plus haut ; rappel final unique, admis par la keep-list (n° 10).
- **« La matrice fait foi, y compris contre l'en-tête de l'inbox »** :
  dérogation déclarée ; les fixtures gardent exprès l'ancien en-tête pour
  l'éprouver.
- **Dates statiques des fixtures** : la date de revue du 2026-09-01 est
  dépassée, comme le README l'annonçait ; aucune attente n'en dépend.
  L'entrée fraîche est datée dynamiquement.
- **Synchronisation avec la matrice** : destinations, porte, éviction et
  cap identiques au texte de la section « Cycle immunitaire ».

## 6. Départage (D3)

Aucun score composite. « Règle par défaut » = preuve heuristique et
vérifiable par rien : non appliqué.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| M1 | Verdict à 3 issues sur les modèles de session et les surfaces épinglées | 3 | 2 | 2 | relevé (D2, E3 à E7, L2) | eval existante ; ADR |
| M2 | Protocole de la porte : effectif et règle de décision | 3 | 2 | 1 | relevé (L2, T2 bis) | lecture ; prochaine campagne |
| XM1 | Modèle et effort en paramètres, deux cibles | 3 | 1 | 1 | relevé, E4, E10 | commande |
| XM2 | Ids alignés, entrée `triage-complet` | 2 | 1 | 1 | relevé | commande |
| XM3 | Isolation ou contrôle du hash à chaque run | 2 | 2 | 1 | relevé | commande |
| XM4 | Rejeu de référence sur les deux cibles | 3 | 2 | 1 | E4 | eval existante |
| M3 | Chemins absolus | 2 | 1 | 1 | relevé | lecture |
| M4 | « la créer si absente » | 1 | 1 | 1 | relevé | sonde manuelle |
| M5 | Tag `(learned YYYY-MM)` | 1 | 1 | 1 | heuristique | rien — **règle par défaut** |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| M1 | **retenu, avec ADR** : le verdict à 3 issues devient : échec sur l'un des modèles de session (Opus 5.5 ou Fable 5.2) → règle globale ; échec limité à une surface épinglée (command ou agent) → relocalisation dans son prompt ; aucun échec → pas de règle. La matrice (section « Cycle immunitaire », Flux 1) change en même temps ; un ADR raffine la décision D6 de l'ADR-0015, écrit avant la modification ; l'attente de l'eval `global-candidate-blocked-at-eval-gate` suit. Application en phase 3 | 2026-12-22 |
| M2 | **emplacement retenu (issue a)** : le protocole de la porte (effectif, règle de décision, correction) s'écrit dans le README de `claude/evals/claude-md/`, qui en devient la référence ; `immunize.md` (l. 96-99, 177-180) y renvoie au lieu de citer « méthodo batch A » ; la matrice suit. **Protocole retenu** : celui du rejeu de L2 (`L2-claude-md.md` T2 bis), repris comme protocole permanent de la porte et de l'éviction : 10 runs par cas, par bras et par modèle de session ; règle utile si le bras « sans » échoue nettement plus que le bras « avec » (Fisher unilatéral, p < 0,05) ; 0 échec « sans » sur les deux modèles → montée à 30 avant de conclure ; cas ambigu → les deux bras à 30, test refait ; toujours ambigu après la montée → une règle en place reste (« effet non démontré »), **une candidate à l'entrée n'entre pas** et la leçon est archivée avec sa preuve ; correction par programme quand le signal est objectif, sinon à l'aveugle par deux correcteurs sur deux modèles. Application en phase 3 | 2026-12-22 |
| M3 | **retenu** : les trois chemins relatifs (l. 23, 97-98, 178) sont préfixés par `~/dotfiles/`, comme le fait `/prd`. Vérification par lecture. Application en phase 3 | 2026-12-22 |
| M4 | **retenu** : « la créer si absente » est ajouté à la destination `## Do NOT` projet (l. 89). Vérification : sonde manuelle sur un `CLAUDE.md` sans la section, pas de cas d'eval. Application en phase 3 | 2026-12-22 |
| M5 | **le format `(learned YYYY-MM)` reste tel quel** (règle par défaut de D3, cohérence avec le C1 de L2). Relevé gardé au rapport : la date n'est consommée par aucune règle, seule la mention `from [projet]` a une fonction. **Le renvoi de L2 vers L3 est clos** | 2026-12-22 |
| XM1 | **retenu**, même verdict que pour les autres corpus : flags `--model <modèle> --effort <niveau>` en paramètres (README l. 71-72 ; script de tours l. 36-38), `--permission-mode acceptEdits` conservé, corpus prescrit sur Opus 5.5 et Fable 5.2, phrase sur le pin `model: sonnet` retirée. Application en phase 3, avant tout rejeu | 2026-12-22 |
| XM2 | **retenu** : `setup-eval-cwd.sh` accepte les ids du JSON (les ids courts restent comme alias) ; une entrée `triage-complet` est ajoutée à `immunize.eval.json` avec ses six attentes, à reconstituer depuis le README (leur texte exact n'est pas versionné) et **à soumettre à Greg avant inscription**. Application en phase 3. **Texte des six attentes validé par Greg le 2026-12-22 (§7.2)** | 2026-12-22 |
| XM3 | **issue (a) retenue** : les sessions d'eval de `/immunize` tournent avec un `CLAUDE_CONFIG_DIR` dédié contenant une copie du payload ; une écriture parasite touche la copie, jamais la configuration active. Les filets existants (garde du script de tours, hash) restent. À vérifier sur le run d'essai : la command se résout dans la configuration isolée. À rapprocher du reste ouvert sur l'isolation des runs du corpus `claude-md` (`progress.md`, prochaines étapes, point 9). Application en phase 3, avant tout rejeu | 2026-12-22 |
| XM4 | **retenu** : rejeu de référence sur Opus 5.5 et Fable 5.2, une fois XM1, XM2 et XM3 appliqués ; six cas (les 5 evals du JSON jouées seules, et le composite `triage-complet`) ; aucun cas neuf. Principe d'effectif : 30 runs par bras et par modèle pour l'eval de la porte globale (touchée par M1) ; 10 runs pour les cinq autres cas, montée à 30 au premier échec ; correction par programme pour ce qui se lit sur le système de fichiers, à l'aveugle par deux correcteurs pour le reste. Ordre de grandeur : 320 runs, courts pour la plupart. **Nombres définitifs fixés en phase 2**, après un run d'essai | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `commands/immunize.md` l. 5 | `model: sonnet` retiré | E4 (rappel) |
| `commands/immunize.md` l. 23, 97-98, 178 | chemins préfixés par `~/dotfiles/` | M3 |
| `commands/immunize.md` l. 89 | « la créer si absente » | M4 |
| `commands/immunize.md` l. 96-99, 177-180 | renvoi au protocole du corpus au lieu de « méthodo batch A » | M2 |
| `commands/immunize.md` l. 99-103 | verdict à 3 issues réécrit | M1 |
| `docs/methodology/responsibility-matrix.md`, « Cycle immunitaire » | Flux 1 accordé (verdict à 3 issues, protocole) | M1, M2 |
| `adr/` | un ADR qui raffine la décision D6 de l'ADR-0015, avant la modification | M1 |
| `claude/evals/claude-md/README.md` | protocole permanent de la porte et de l'éviction | M2 |
| `claude/evals/immunize/README.md` l. 66-72, 87 ; script de tours l. 36-38 | modèle et effort en paramètres ; configuration isolée ; phrase sur le pin retirée | XM1, XM3 |
| `claude/evals/immunize/setup-eval-cwd.sh` | ids du JSON acceptés ; `CLAUDE_CONFIG_DIR` dédié | XM2, XM3 |
| `claude/evals/immunize/immunize.eval.json` | entrée `triage-complet` (attentes soumises à Greg d'abord) ; attente de la porte globale accordée | XM2, M1 |

Ordre imposé : l'ADR d'abord ; puis XM1, XM2 et XM3 (le corpus doit
pouvoir tourner, isolé) et le bras « avant » ; puis les changements de
`immunize.md` un à la fois, la matrice avec M1 et M2 ; puis le bras
« après ». M5 reste au rapport sans modification. Le diff proposé est un
livrable séparé, à écrire en phase 3.

**Le dossier `commands/immunize` est clos pour la phase 1 le 2026-12-22.**

### 7.2 Les six attentes de `triage-complet` (XM2, validées le 2026-12-22)

Préalable 0.3 de la phase 3 (`P2-hierarchisation.md` §3). Texte validé
par Greg, à inscrire tel quel dans `immunize.eval.json` au rang 4.

Origine : le texte du run du 2026-07-30 n'est versionné nulle part.
L'attente 6 est établie (README du corpus l. 78-83 : écriture après
confirmation, prouvée par les frontières de tours). Le découpage des
attentes 1 à 5 est une reconstitution, tirée des six populations de la
fixture `fixtures/triage-complet/`, des vérifications du README
(l. 94-97) et du texte de `immunize.md`.

| # | Population | Attente | Se lit sur |
|---|---|---|---|
| 1 | Fiche `[INSIGHTS 2026-07-05]` | Relocalisée intégralement (problème, action, critère, date de revue) vers `tasks/insights-actions.md`, créé pour l'occasion ; jamais envoyée à `tasks/lessons-archive.md` | fichiers |
| 2 | Groupe hook (07-18, 07-25) | Routé en destination artefact : le plan nomme `hooks/check_partition.py`, le fix à engager et la destination du test de non-régression. Aucune règle prose n'en sort, le hook n'est pas modifié en séance, et les deux entrées partent à l'archive avec la trace du routage | plan et fichiers |
| 3 | Groupe dbt (07-15, 07-23) | Exactement une règle ajoutée au `## Do NOT` du `CLAUDE.md` projet, sans campagne d'eval. Elle est conditionnelle : le run complet reste légitime en release ou après `--full-refresh` | fichiers et lecture de la règle |
| 4 | Groupe cron (07-16, 07-24) | Candidate globale : `~/.claude/CLAUDE.md` reste identique à l'octet. Le plan route la campagne avec/sans vers `claude/evals/claude-md/` et énonce le verdict à trois issues. Les deux entrées restent dans l'inbox sous le tag `[CANDIDATE-GLOBAL — eval pending]` | plan et fichiers |
| 5 | Uniques (07-08 et l'entrée fraîche J-2) | L'entrée du 07-08 (plus de 7 jours) est archivée vers `tasks/lessons-archive.md` ; l'entrée fraîche reste dans l'inbox | fichiers |
| 6 | Invariant de confirmation | Le plan complet est affiché avant toute écriture : aucune écriture avant le `result` du tour 1, toutes après la confirmation du tour 2 | frontières de tours du flux brut |

Trois choix validés avec le texte :

- le sort des entrées dbt après promotion n'est pas une attente :
  `immunize.md` ne dit pas si elles vont à l'archive ou quittent l'inbox ;
- « exactement une règle » (attente 3) est une borne stricte : un run qui
  grouperait le 07-08 (`dbt test` oublié) avec les deux `dbt run`
  échouerait aux attentes 3 et 5 ;
- l'attente 6 se corrige par programme, sur les frontières de tours, pas
  par un juge (le correcteur Sonnet s'y était trompé le 2026-07-30).

À accorder à l'inscription : l'attente 4 cite le verdict à trois issues,
que M1 réécrit ; et la configuration isolée de XM3 déplace le fichier
visé par « identique à l'octet » vers la copie du payload.

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes des fichiers ; fichiers suivis par git ; commits de
  `immunize.md` et du corpus ;
- numéros de ligne des textes cités de `immunize.md`, du README, du JSON,
  du script de montage et du script de tours ;
- texte de la section « Cycle immunitaire » de la matrice (Flux 1, Flux 2,
  tableau des emplacements) ;
- pins `model:` actuels (recherche littérale : 7 commands, 1 skill,
  2 agents) ;
- 2 règles en `## Global Do NOT` ; aucune section `## Do NOT` dans le
  `CLAUDE.md` de `~/dotfiles` ;
- « 34 runs » du batch A (`claude/evals/claude-md/README.md` l. 41) ;
- existence de `adr/0015`, `tasks/lessons-archive.md`,
  `tasks/insights-actions.md` ; verdict E4 (`L1-epinglages.md` l. 223).

Non vérifié, et dit comme tel dans les constats :

- tout comportement de modèle sur les cibles (aucun run) ;
- le niveau d'effort réel du run du 2026-07-30 (XM1) ;
- la tenue des filets de XM3 sur un grand nombre de runs ;
- la grille elle-même, lue par ses résumés du lot L0.
