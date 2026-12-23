# Lot L4 — agent `tech-watch`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2, grain D6). Un
> fichier de 27 lignes, lu avec ce qui le fait tourner : la skill
> `tech-watch` qui s'y fork, ses trois références et son corpus d'evals.
> **Phase 1 : aucun fichier de `claude/` n'est modifié, aucun diff n'est
> proposé ici, aucune veille ni sonde n'a été lancée.** Verdicts à rendre
> un par un (§7).
>
> Cible (D2) : **Opus 5.5**, modèle épinglé (E8 : `effort: medium` à
> écrire). Grille : `shared/prompt-audit.md`, par ses résumés
> (`L0-lectures.md` §2 et §3).
>
> Périmètre : **la skill `tech-watch` est sortie de l'audit (D9)**. Elle
> est lue ici comme le message que l'agent reçoit, pas auditée ; deux
> constats touchent pourtant la jointure entre les deux fichiers (TW1,
> TW2). Les descriptions des trois outils MCP vivent dans un dépôt privé
> hors dotfiles (D1) : non lues.
>
> Réserve de lecture : l'auditeur est Fable 5.2. Les faits d'usage
> viennent du chantier d'octobre (`tasks/tech-watch-2026-10/plan.md` §5,
> fiches `phase3/`, `claude/evals/tech-watch/README.md`).

## 1. Périmètre et état relevé

Relevé du 2026-12-22 (`wc -l`, `git log`, lecture des fichiers).

| Fichier | Lignes | Dernière modification | Evals |
|---|---|---|---|
| `claude/agents/tech-watch.md` | 27 | 2026-10-11 (`ebb1572`, passerelle et bearer) | `claude/evals/tech-watch/`, partagé avec la skill |
| `claude/skills/tech-watch/SKILL.md` (hors audit) | 126 | 2026-10-11 (`e241c1e`) | idem |
| `claude/evals/tech-watch/` | 12 fichiers | — | 10 scénarios E1 à E10, verdict à la main |

Ce que l'agent reçoit à chaque veille : son prompt (15 lignes de corps),
le contenu de la skill comme tâche, ses outils, et les trois références
qu'il ouvre lui-même (350 lignes).

## 2. Points transversaux

### T1 — Modèle et effort

`model: opus`, pas d'`effort` ; la skill ne fixe ni l'un ni l'autre. E8
écrit `effort: medium` en phase 3. Voir TW4 : ce verdict devient une
contrainte d'ordre.

### T2 — Trace d'usage

| Fait | Valeur | Source |
|---|---|---|
| Runs d'eval d'octobre | environ 30, tous sur Opus | plan du chantier, l. 276 |
| Rejeu final E1 à E7 (2026-10-11) | six scénarios sur six, 3,94 USD | README des evals, plan l. 485-504 |
| Coût d'une veille complète | 0,8 à 1,0 USD | README des evals |
| Veilles réelles depuis | 4 rapports dans `~/tech-watch/`, du 2026-10-12 au 2026-10-28 | noms de fichiers, contenus non lus |
| Run complet avec le serveur injoignable | **aucun** : la sonde K12 `down` ne joue pas la veille | fiches `phase3/` |

Le sandbox des evals copie le CLAUDE.md global : les runs d'octobre l'ont
donc chargé, sans arrêt relevé (même lecture que DB4 de `L4-dbt.md`).

## 3. Classement par bloc

Classes : **garder** / **réécrire** / **signaler**. « — » = aucun constat.

| Lignes | Bloc | Classe | Constat |
|---|---|---|---|
| 1-11 | Frontmatter, description, passerelle | garder ; `effort` à écrire | E8, TW4 |
| 13-14 | Rôle : suivre la skill « exactly as written, and nothing else » | signaler | TW3 |
| 16-20 | Outils ; outils absents = serveur injoignable | réécrire (l. 19-20) | TW1 |
| 22-23 | Dossier de sortie | garder | — (§5) |
| 23-27 | Résumé final, ligne `Report:` | garder | TW2 (côté skill) |

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance / action.

### TW1 — L'agent renvoie à une règle de la skill qui n'existe plus, sur le seul chemin jamais joué

- **Localisation** : `tech-watch.md` l. 18-20 ; `SKILL.md` l. 32 et
  l. 96-98 ; `phase3/K1-limitations-2026-10-10.md` l. 24.
- **Texte** : « if the `mcp__tech-watch__*` tools are missing from your
  tool list, the server could not be reached or refused the token -
  follow the skill's degraded-mode rule ». Côté skill : « when a Tier 1
  tool is `failed` […] or `degraded` (results with a warning), run one
  `WebSearch` » ; « No fallback when the tool is `absent` ».
- **Pattern** : renvoi mort ; un même mot pour deux choses.
- **Raison** : la règle « Degraded mode » de la skill a été réécrite le
  2026-10-10 (K1) : il n'y a plus de règle de ce nom, mais trois lignes
  `absent` et une phrase « continue with the web tiers ». Dans la skill,
  `degraded` est aujourd'hui un **statut d'outil** (« a répondu, avec un
  avertissement »), et ce statut déclenche un repli `WebSearch`. Un
  lecteur littéral qui cherche « la règle degraded » pour des outils
  absents tombe donc sur la règle du repli, que la skill interdit
  justement pour `absent`. Ce chemin est celui d'une session lancée sans
  `TECH_WATCH_MCP_TOKEN` (application desktop, extension IDE). Il n'a
  jamais été joué de bout en bout (T2).
- **Confiance** : haute sur le renvoi mort (`grep` : aucun
  « degraded-mode » dans la skill ni ses références) ; moyenne sur
  l'ambiguïté ; aucun tort observé.
- **Action** : réécrire les l. 19-20 : nommer ce que la skill dit
  vraiment (poursuivre avec les tiers web, trois lignes `absent`, pas de
  repli Tier 1). Vérification : un run complet sans token (TWX).

### TW2 — La première ligne de la réponse : la skill et l'agent ne disent pas la même chose

- **Localisation** : `SKILL.md` l. 92-93 ; `tech-watch.md` l. 25-26 ;
  `references/report-template.md` l. 99-104.
- **Texte** : skill : « Any row of the status table that is not `ok` is
  named in the first line of your answer. » Agent : « `… — normal` or
  `… — degraded: <tools with status failed, absent or degraded>` ».
- **Pattern** : contradiction entre deux fichiers d'instructions.
- **Raison** : le gabarit connaît six statuts : `ok`, `empty`,
  `degraded`, `failed`, `absent`, `not run`. À la lettre de la skill, une
  ligne `empty` ou `not run` doit être nommée en première ligne. Or arXiv
  est `empty` à chaque veille sur un sujet produit, et le Tier 3 est
  `not run` dès que 12 sources sont trouvées : presque aucune veille ne
  serait « normal ». L'agent ne liste que trois statuts, et c'est lui
  qui est suivi : E1 du rejeu final a arXiv `empty` et rend
  `Report: … — normal`. C'est la phrase de la skill qui est fausse.
- **Confiance** : haute sur l'écart ; le comportement observé suit
  l'agent.
- **Action** : réécrire la phrase de la skill (« failed, absent or
  degraded » au lieu de « not `ok` »). **À décider par Greg** : cette
  ligne est dans un fichier sorti de l'audit par D9, dont le déclencheur
  est « la skill est modifiée ». Soit la corriger sans ouvrir son
  `/doctor prompt-audit`, soit laisser et consigner.

### TW3 — « exactly as written, and nothing else »

- **Localisation** : `tech-watch.md` l. 13-14.
- **Texte** : « You run the technology-monitoring workflow you receive
  from the tech-watch skill, exactly as written, and nothing else. »
- **Pattern** : consigne de rigidité sur une tâche qui a une part de
  jugement.
- **Raison** : la grille prévient qu'un modèle récent suit ce genre de
  ligne à la lettre et devient rigide dans les zones grises (une demande
  qui sort un peu du gabarit). Mais la skill est un pipeline dont les
  evals mesurent des invariants (budget de 10 pages, seuil strict, état
  par source), et la ligne tient ce contrat. Une trentaine de runs et
  quatre veilles réelles, sans rigidité relevée.
- **Confiance** : basse.
- **Action** : signaler. Recommandation : garder.

### TW4 — Sans `effort` écrit, le changement de modèle par défaut ferait monter l'agent à `high`

- **Localisation** : `tech-watch.md` l. 1-11 ; `L1-epinglages.md` E8 ;
  `L0-lectures.md` §10 ; `L1-evaluation-resultats.md` §4.5.
- **Pattern** : réglage implicite.
- **Raison** : un sous-agent sans champ `effort` prend le niveau de la
  session quand il tourne sur le même modèle qu'elle. Aujourd'hui la
  session est sur Fable 5.2 : l'agent, sur Opus, reste au défaut
  `medium`, qui est aussi le niveau probable des evals d'octobre (non
  vérifié sur un transcript). En phase 3, le modèle par défaut devient
  Opus 5.5 à `high` : l'agent hériterait de `high`, sur un pipeline
  calibré et chiffré à `medium`.
- **Confiance** : moyenne (règle de résolution lue dans la doc, effet non
  mesuré).
- **Action** : pas de changement nouveau. Contrainte d'ordre pour la
  phase 3 : `effort: medium` (E8) s'écrit **avant ou avec** le passage
  du modèle par défaut à Opus 5.5.

### TWX — Corpus : un chemin non joué, un modèle de session non couvert, une fixture qui a dérivé

- **Localisation** : `claude/evals/tech-watch/README.md` l. 27-40, 52-53,
  178-185 ; `fixtures/e3/agent-stdio-invalid-token.md`.
- **Raison** :
  - **(a)** aucun scénario ne joue une veille complète avec les outils
    absents ; c'est le chemin de TW1 ;
  - **(b)** les sondes de déclenchement (E5, E7) n'ont tourné qu'avec
    une session Opus. Le README dit que le pin rend le modèle de session
    sans effet ; c'est vrai du fork, pas du déclenchement, que décide la
    session. Fable 5.2 reste un modèle de session possible ;
  - **(c)** la fixture E3 se dit « même agent que le réel » ; son corps
    a un mot d'écart depuis `ebb1572` (« or refused the token »). Toute
    réécriture de TW1 creuse l'écart si elle n'y est pas reportée ;
  - **(d)** ni modèle ni effort du fork ne sont des paramètres : ils
    viennent de l'agent. E10 est donc satisfait par le pin, une fois E8
    appliqué.
- **Confiance** : haute sur l'état.
- **Action** : signaler. À décider par Greg : ajouter (a) un scénario
  « serveur absent » (un run complet, `env -u TECH_WATCH_MCP_TOKEN`),
  (b) les quatre sondes au bouchon sur Fable 5.2, (c) le report de TW1
  dans la fixture. Ordre de grandeur, au principe des autres rapports :
  (a) juge une réécriture, 30 runs par bras à 0,8 à 1,0 USD, soit 50 à
  60 USD ; (b) est une garde, 10 runs par sonde à 0,13 USD, soit environ
  5 USD ; **nombres définitifs en phase 2**.

## 5. Examinés et conservés

- **Description (l. 3)** : dit ce qu'est l'agent et renvoie à la skill ;
  l'interdit de délégation directe a son alternative. Aucun cas de
  délégation directe consigné.
- **Liste des outils dans le corps (l. 16-17)** : elle double le
  frontmatter, mais c'est elle qui permet à l'agent de constater une
  absence (sonde K12 : outils absents sans aucune erreur).
- **Chemin littéral `/home/martin/tech-watch/` (l. 22)** : décision de
  Greg (K11), limite actée en revue (`c951151`) et écrite au README.
- **« Summary for the human », ligne `Report:` à forme fixe (l. 23-27)** :
  couverte par E1, E3 et E7. La paraphrase par la session principale sous
  déclenchement en langage naturel est une limitation écrite dans la
  skill (l. 124-126).
- **`tools` sans `Bash`, `Glob` ni `Grep`** : liste tirée du run E1 de
  référence.
- **Passerelle `uvx mcp-proxy@0.13.0`, URL en clair** : réglage, pas
  prose ; ADR-0017 et README.
- **CLAUDE.md global chargé par le fork** : même lecture que DB4 de
  `L4-dbt.md`, aucun changement.
- **Aucun signal `reasoning_extraction`.**

## 6. Départage (D3)

Aucun score composite.

| # | Modification | Impact | Coût | Risque | Preuve | Vérifiable par |
|---|---|---|---|---|---|---|
| TW1 | Renvoi de l'agent réécrit (l. 19-20) | 2 | 1 | 1 | relevé (`grep`, fiche K1) | scénario « serveur absent » (TWX a) |
| TW2 | Phrase de la skill accordée à l'agent | 1 | 1 | 1 | relevé ; E1 du rejeu final | E1, E3 |
| TW4 | E8 avant ou avec le modèle par défaut | 2 | 1 | 1 | doc (résolution de l'effort) | `/tasks` pendant une veille |
| TWX | Scénario absent, sondes sur Fable, fixture | 2 | 2 | 1 | relevé | — |
| TW3 | Retrait de « exactly as written » | 1 | 1 | 2 | heuristique | E1, E2 |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| TW1 | **issue (a) retenue** : les l. 19-20 de l'agent sont réécrites. Le renvoi à « the skill's degraded-mode rule » est remplacé par ce que la skill prescrit pour des outils absents : poursuivre avec les tiers web, marquer les trois lignes `absent`, pas de repli Tier 1. Vérification : un run complet sans token (TWX a). Application en phase 3 | 2026-12-22 |
| TW2 | **issue (a) retenue** : la phrase de `SKILL.md` l. 92-93 est corrigée en phase 3 : « failed, absent or degraded » à la place de « not `ok` », pour dire ce que l'agent dit et ce qui est observé. **Exception à D9, écrite ici** : cet alignement d'une ligne, né de l'audit de l'agent, n'ouvre pas le `/doctor prompt-audit` de la skill. Vérification : E1 (arXiv `empty`, première ligne `normal`) et E3 (première ligne `degraded: …`) | 2026-12-22 |
| TW3 | **issue (a) retenue** : la ligne « exactly as written, and nothing else » (l. 13-14) est gardée. Aucun changement. Motif : elle tient le contrat d'un pipeline dont les evals mesurent des invariants ; aucun cas de rigidité relevé sur une trentaine de runs et quatre veilles réelles | 2026-12-22 |
| TW4 | **issue (a) retenue** : contrainte d'ordre pour la phase 3. `effort: medium` (E8) s'écrit dans l'agent **avant ou avec** le passage du modèle par défaut à Opus 5.5 `high` (`L1-evaluation-resultats.md` §4.5). Aucun changement nouveau. Contrôle : `/tasks` pendant une veille affiche le modèle et l'effort du sous-agent | 2026-12-22 |
| TWX | **issue (a) retenue** : trois ajouts au corpus. **(a)** un scénario « serveur absent » : veille complète lancée sans token (`env -u TECH_WATCH_MCP_TOKEN`), attentes : trois lignes `absent`, aucun repli Tier 1, première ligne `degraded: …` nommant les trois outils ; il juge TW1, en deux bras. **(b)** les quatre sondes de déclenchement au bouchon (E5a, E5b, E7a, E7b) rejouées avec une session Fable 5.2 (`MODEL`), en garde. **(c)** la réécriture de TW1 reportée dans `fixtures/e3/agent-stdio-invalid-token.md`, avec le mot d'écart existant. (d) ne demande rien. Effectif visé : 30 runs par bras pour (a), soit 50 à 60 USD ; 10 runs par sonde pour (b), soit environ 5 USD ; **nombres définitifs en phase 2**, après un run d'essai, où l'effectif de (a) pourra être réduit | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| `agents/tech-watch.md` l. 1-11 | `effort: medium` écrit, pin `opus` gardé, **avant ou avec** le changement de modèle par défaut | E8 (rappel), TW4 |
| `agents/tech-watch.md` l. 19-20 | renvoi « degraded-mode rule » remplacé par la règle des outils absents | TW1 |
| `skills/tech-watch/SKILL.md` l. 92-93 | « failed, absent or degraded » à la place de « not `ok` » (exception à D9) | TW2 |
| `evals/tech-watch/fixtures/e3/agent-stdio-invalid-token.md` | corps réaligné sur l'agent | TWX (c) |
| `evals/tech-watch/README.md` | scénario « serveur absent » ajouté à la table et aux recettes ; sondes sur Fable 5.2 | TWX (a, b) |
| `agents/tech-watch.md` l. 13-14, 16-17, 22-27 | rien | TW3, §5 |

Ordre : `effort: medium` d'abord (TW4) ; puis le scénario « serveur
absent » et son bras « avant » ; puis TW1 et la fixture ; puis le bras
« après ». TW2 se vérifie sur E1 et E3. Les sondes sur Fable 5.2 ne
dépendent d'aucun changement de texte. `claude/README.md` l. 136 : à
resynchroniser au lot L7 si le texte décrit a changé.

**Le dossier de l'agent `tech-watch` est clos pour la phase 1 le
2026-12-22. Les deux agents du lot L4 sont audités.**

### 7.2 Application (2026-12-23)

TW1, TW2 et TWX (a, c) appliqués ; paire fermée : 10/10 avant, 20/20 après,
aucun gain mesuré. TW2 vérifié sur E1 et E3, un run chacun. TWX (b) sorti du
plan par V3. Effort du fork : `medium` est écrit dans l'agent, son application
n'est pas lisible dans le transcript ; le contrôle par `/tasks` (TW4) reste à
faire. Détail : `claude/evals/tech-watch/README.md`, « Paire E11 ».

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombres de lignes de l'agent, de la skill et du corpus ; commits de
  l'agent et de la skill ;
- textes cités de l'agent et de la skill aux lignes annoncées ;
- `grep -i degraded` sur la skill et ses références (5 occurrences,
  toutes au sens de statut) ;
- les six statuts du gabarit (`report-template.md` l. 99-104) ;
- `diff` du corps de l'agent contre la fixture E3 ;
- absence d'un run complet « outils absents » dans les fiches `phase3/`
  et dans le rejeu final (`grep -i absent`) ;
- quatre fichiers dans `~/tech-watch/` (noms seulement) ;
- commit `c951151` (limite du chemin littéral).

Non vérifié, et dit comme tel dans les constats :

- l'effort réellement appliqué au fork, en octobre comme aujourd'hui ;
- tout comportement de l'agent depuis le 2026-10-28 (aucune sonde) ;
- les descriptions des trois outils MCP (dépôt hors dotfiles) ;
- la règle de résolution de l'effort, reprise de `L0-lectures.md` §10 ;
- la grille elle-même, lue par ses résumés du lot L0.
