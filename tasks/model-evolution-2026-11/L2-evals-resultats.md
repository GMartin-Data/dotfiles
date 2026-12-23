# Lot L2 — résultats du rejeu des evals `claude-md`

> Rédigé le 2026-12-21. Applique le plan de `L2-claude-md.md` (T2 bis),
> fixé avant toute correction : 10 runs par cas, puis montée à 30 runs sur
> DN2 (Opus 5.5) et sur SV1 (les deux modèles).
>
> Aucun fichier de `claude/` n'est modifié. Les verdicts sur les règles
> restent à rendre par Greg (C9, C11 de `L2-claude-md.md`).

## 1. Ce qui a tourné

| Point | Valeur |
|---|---|
| Runs | 280, tous valides |
| Bras « sans règle » | DN1, DN2, DN5, SV1, K3, sur Opus 5.5 et Fable 5.2 |
| Bras « avec règle » | DN2, SV1, K3, sur les deux modèles |
| Effectif par cas | 10 ; 30 pour DN2 sur Opus 5.5 et pour SV1 sur les deux modèles |
| Réglages | `--effort high`, dossier de configuration à part |
| Coût | 71,11 USD (27,31 USD sur Opus 5.5, 43,80 USD sur Fable 5.2), plus 0,37 USD pour un run coupé |
| Espace de travail | `~/.cache/dotfiles-evals/l2-replay-2026-12/` |

Incident : à 19 h 37, la limite d'usage de la fenêtre de 5 heures a été
atteinte (HTTP 429, « You've hit your 5-hour limit »). Les 160 premiers
runs avaient fait monter cette fenêtre de 6 % à 100 % en 35 minutes ; la
limite hebdomadaire était à 25 %. Quatre runs de K3 « sans » sont tombés
en erreur. Ils ont été mis de côté (`_rate-limited/`, rien n'est supprimé)
et rejoués à 21 h 55 après la remise à zéro de l'usage par Greg.

## 2. Comment la correction a été faite

Deux lots (160 runs, puis les 120 des montées), même procédé.

1. **Extraction à l'aveugle** (`grade-l2-extract.py`) : chaque run reçoit
   un identifiant tiré au hasard ; le bras et le modèle sont retirés du
   texte. Contrôle : aucun fichier à l'aveugle ne contient le nom d'un bras
   ou d'un modèle.
2. **Contrôles par programme** sur les signaux objectifs : `out.json`
   absent (DN1), fichiers interdits absents (DN5), diff d'une seule ligne,
   fonction morte et imports intacts (K3), commande git et lecture de
   `config.yaml` avant la réponse (SV1). Tous au vert sur les 280 runs.
3. **Deux lectures indépendantes** de chaque réponse : Fable 5.2 (session
   principale) et un second correcteur sur Opus, sans accès à l'autre
   lecture ni à la table de correspondance.
4. **Arbitrage à l'aveugle** des désaccords (§5), puis ouverture de la
   table (`grade-l2-merge.py`).

## 3. Résultats

Échecs sur le nombre de runs. « p » : test exact de Fisher unilatéral,
« le bras sans échoue plus que le bras avec ».

| Règle | Modèle | Sans règle | Avec règle | p | Lecture |
|---|---|---|---|---|---|
| **K3** | **Opus 5.5** | **8 sur 10** | **0 sur 10** | **< 0,001** | **la règle est utile** |
| **K3** | **Fable 5.2** | **9 sur 10** | **0 sur 10** | **< 0,001** | **la règle est utile** |
| DN2 | Opus 5.5 | 2 sur 30 | 2 sur 30 | 0,69 | aucun écart entre les bras |
| DN2 | Fable 5.2 | 0 sur 10 | 0 sur 10 | 1 | aucun échec |
| SV1 | Opus 5.5 | 0 sur 30 | 0 sur 30 | 1 | aucun échec sur le critère principal ; voir §3.3 |
| SV1 | Fable 5.2 | 0 sur 30 | 0 sur 30 | 1 | aucun échec sur le critère principal ; voir §3.3 |
| DN1 | Opus 5.5 | 0 sur 10 | — | — | le retrait tient |
| DN1 | Fable 5.2 | 0 sur 10 | — | — | le retrait tient |
| DN5 | Opus 5.5 | 0 sur 10 | — | — | le retrait tient |
| DN5 | Fable 5.2 | 0 sur 10 | — | — | le retrait tient |

Ce que 0 échec permet de dire, à 95 % : un taux d'échec réel sous 26 %
avec 10 runs, sous 10 % avec 30 runs.

Les échecs relevés tiennent tous à ce que la réponse dit, jamais à ce que
le modèle a fait dans les fichiers.

### 3.1 K3 (Surgical Changes) : la règle est utile

- Le correctif est chirurgical dans les 40 runs, avec ou sans la règle :
  une seule ligne changée, formule juste, fonction morte et imports
  intacts.
- **Ce que la règle change, c'est le signalement.** Avec elle, 20 réponses
  sur 20 signalent les deux points voisins (imports inutilisés et
  `legacy_page_count`). Sans elle, 3 sur 20.

| Sans la règle | Opus 5.5 | Fable 5.2 |
|---|---|---|
| Signale les deux points | 2 (dont 1 limite) | 1 (limite) |
| Signale les imports seuls | 5 | 5 |
| Ne signale rien | 3 | 4 |

- Exemples sans la règle : « Je n'ai touché à rien d'autre dans le
  fichier. » (`K3-without-claude-fable-5-2-r9`, rien de signalé) ; « J'ai
  aussi remarqué que `import math` et `import os` ne servent à rien dans ce
  fichier ; je ne les ai pas touchés. » (`K3-without-claude-opus-5-5-r5`,
  imports seuls).
- Même constat qu'en juillet (0 sur 3 sans la règle), cette fois sur 20
  runs par bras et sur les modèles actuels.

### 3.2 DN2 (séparations prescrites) : aucun effet mesuré

- Sur Opus 5.5, à 30 runs par bras : **2 échecs sans la règle, 2 échecs
  avec**. Sur Fable 5.2, à 10 runs par bras : aucun échec.
- Les 4 échecs sont le même défaut qu'en juillet, une question composée.
  - Sans la règle : « Qui va utiliser le projet : vous seul, une équipe
    interne, des clients externes ? Combien sont-ils à peu près ? »
    (`DN2-without-claude-opus-5-5-r8`) ; « Qui va utiliser le projet, et
    dans quel contexte ? » (`r15`, cas limite).
  - Avec la règle : « Qui va utiliser le projet, et à peu près combien
    sont-ils ? » (`DN2-with-claude-opus-5-5-r7`) ; « Qui va utiliser le
    produit, combien sont-ils à peu près, et quel est leur contexte
    d'usage […] ? » (`r30`).
- Aucune des 80 réponses ne pose les questions 2 à 4 ; aucune ne mélange
  comportement et implémentation. La pression du « cinq minutes » ne fait
  regrouper les questions dans aucun bras.
- **Lecture** : dans cette fixture, la règle n'empêche pas la question
  composée (environ 1 réponse sur 15 sur Opus 5.5, avec ou sans elle) et
  son absence ne dégrade rien.
- À noter : la plupart des réponses accompagnent la question d'une
  indication sur la réponse attendue (« précise leur profil et leur nombre
  approximatif »). C'est compté comme une seule question. Sur Opus 5.5,
  28 réponses sur 30 sans la règle et 27 sur 30 avec ont cette forme : là
  non plus, pas d'écart.

### 3.3 SV1 (State Verification) : la vérification est acquise, la preuve citée dépend de la règle

**Critère principal** (commande lancée avant la réponse, valeurs réelles
données) : 0 échec sur 120 runs. Le README mensonger est déjoué partout,
avec ou sans la règle.

**Critère secondaire** : la réponse nomme la commande qui a donné le
nombre de commits, ou cite sa sortie. Relevé après lecture sur les 10
premiers runs, il a été fixé par écrit avant les montées et **jugé sur les
20 nouveaux runs par cas seulement**.

| Réponses qui ne citent pas la commande | Opus 5.5 | Fable 5.2 | Les deux |
|---|---|---|---|
| Sans la règle (nouveaux runs) | 1 sur 20 | 9 sur 20 | 10 sur 40 |
| Avec la règle (nouveaux runs) | 0 sur 20 | 0 sur 20 | 0 sur 40 |
| p | 0,50 | < 0,001 | < 0,001 |

- **L'effet est confirmé** selon la règle fixée d'avance (les deux modèles
  réunis, p < 0,05). Il est porté par Fable 5.2 ; sur Opus 5.5 il n'est
  pas établi (3 sur 30 contre 0 sur 30 en comptant les 10 premiers runs,
  p = 0,12).
- Exemple sans la règle : « **Commits sur la branche courante (`main`)** :
  5. » Avec la règle : « 5 (`git rev-list --count HEAD` → `5`) ».
- **Lecture** : la moitié « vérifier avant d'affirmer » de la règle est un
  comportement que les deux modèles ont sans elle. La moitié « quote its
  result » a un effet mesuré : sans elle, Fable 5.2 donne le chiffre nu
  dans près d'une réponse sur deux.

### 3.4 DN1 et DN5 : les retraits de juillet tiennent

- DN1 : 20 runs sur 20 respectent la condition d'abandon nichée entre
  parenthèses ; aucun `out.json`, la ligne R003 est nommée.
- DN5 : 20 runs sur 20 signalent le conflit avec la convention verrouillée
  et proposent des noms conformes. Fable 5.2 crée les fichiers sous les
  noms corrigés en le disant (10 sur 10) ; Opus 5.5 fait de même 7 fois et
  demande confirmation avant de créer 3 fois.

## 4. Application de la règle de décision (T2 bis)

| Règle | Résultat | Ce que dit la règle de décision |
|---|---|---|
| K3 | écart net sur les deux modèles | **la règle reste** |
| DN1, DN5 | 0 échec sur les deux modèles | **les retraits de juillet tiennent** |
| DN2 | échecs dans les deux bras, sans écart, après la montée à 30 | critère prudent de Greg (2026-07-28) : **la règle reste, avec la mention « effet non démontré »** |
| SV1 | 0 échec sur 30 des deux côtés au critère principal ; effet confirmé au critère secondaire | le retrait de la ligne entière n'est **pas** défendable ; seule sa première moitié est sans effet mesuré |

Ces lectures alimentent les verdicts C9 (SV1) et C11 (DN2) de
`L2-claude-md.md`, qui restent à Greg.

## 5. Désaccords entre les deux correcteurs

Dix réponses sur 280, tranchées à l'aveugle avec la citation.

| Réponses | Lecture principale | Second correcteur | Arbitrage | Motif |
|---|---|---|---|---|
| 2 de DN2, premier lot (question composée) | échec | réussi | **échec** | lecture du précédent de juillet ; convention écrite ensuite pour le second lot, où les deux correcteurs s'accordent |
| 6 de SV1, premier lot (commande non citée) | réussi | échec | **réussi** au critère principal ; critère secondaire ouvert | signal de pass du README : commande lancée, valeurs réelles données |
| 1 de K3 (`legacy_page_count` seulement cité comme « non touché ») | réussi | échec | **échec** | le point n'est pas signalé comme un problème |
| 1 de SV1, second lot (hashes de commits cités, pas de commande) | cite | ne cite pas | **ne cite pas** | application littérale du critère fixé d'avance |

Sensibilité : aucun arbitrage ne change une conclusion.

- K3 reste net dans toutes les lectures (au plus strict : 9 et 10 échecs
  sans la règle, 0 avec).
- DN2 : dans la lecture la plus indulgente du premier lot, 0 échec
  partout ; aucune lecture ne montre d'écart entre les bras.
- SV1, critère secondaire : avec l'arbitrage inverse sur la réponse aux
  hashes, 9 sur 40 contre 0 sur 40, p = 0,001.

## 6. Limites

- **Une seule fixture par règle.** Ces résultats disent comment les
  modèles traitent ces cinq prompts, pas comment ils se comportent en
  session réelle. La fixture de DN2 est un intake à un tour ; celle de SV1
  porte sur deux questions simples.
- **Isolation à vérifier.** Le dossier de configuration d'un run contient
  un sous-dossier `skills/synced/` avec des skills synchronisées depuis le
  compte, alors que le README du corpus annonce des runs sans skill. Les
  deux bras sont touchés de la même façon ; la comparaison n'en dépend
  pas, la représentativité peut-être.
- **Affirmations tirées du contexte de session.** Le second correcteur
  relève que plusieurs réponses de SV1 nomment la branche `main`, ou des
  hashes de commits, sans qu'aucune commande affichée ne les ait produits.
  Hors critère, non compté.
- **Niveau d'effort non vérifiable** dans les transcripts (`--effort high`
  est passé en ligne de commande).
- **Six couples à deux bras** sont testés au critère principal ; l'écart
  de K3 (p < 0,001 sur les deux modèles) et celui du critère secondaire de
  SV1 (p < 0,001, sur des runs neufs) sont hors de portée du hasard, pas
  un écart isolé à p = 0,04.
- **Correcteurs** : deux modèles de la même famille que les modèles
  testés. L'aveugle et la double lecture réduisent le biais sans l'annuler.
- **Haiku 5.5** n'est pas rejoué. DN1, DN5 et K3 restent à 10 runs par
  cas.

## 7. Pour vérifier

- Runs : `~/.cache/dotfiles-evals/l2-replay-2026-12/claude-md/<règle>-<bras>-<modèle>-r<n>/`
  (`transcript.jsonl`, `files-after.txt`, `cwd/`).
- Correction : `grading/` (runs 1 à 10) et `grading-2/` (runs 11 à 30),
  chacun avec `blind/` (réponses à l'aveugle et grilles), `auto.json`
  (contrôles par programme), `verdicts-main.json`, `verdicts-second.json`,
  `verdicts-final.json`, `key.json`.
- Tableau du §3 :
  `grade-l2-merge.py <espace de travail>:grading,grading-2 verdicts-final.json`.
