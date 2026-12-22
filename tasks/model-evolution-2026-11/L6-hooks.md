# Lot L6 — prose vers hook, et les cinq hooks relus dans l'autre sens

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2). Deux moitiés :
> les cinq hooks de `claude/hooks/` relus comme « simple préférence ou
> vraie contrainte », et la liste des règles en prose candidates à
> devenir un hook, avec le nombre de corrections déjà subies.
> **Phase 1 : aucun fichier de `claude/` n'est modifié, aucun diff n'est
> proposé ici.** Verdicts à rendre un par un (§8).
>
> Cadre déjà tranché, non rouvert ici : aucun hook ni règle `deny`
> retiré, aucun interdit confié au classifieur ; corriger un hook
> défectueux reste permis (`L1-permissions.md` M2). Le mode auto devient
> le mode de départ en phase 3 (M1).
>
> Réserves de lecture. L'auditeur est Fable 5.2. Les hooks ont été
> rejoués hors session : chaque script reçoit la charge JSON que Claude
> Code lui enverrait et répond par son code de sortie ; rien n'est
> exécuté, aucun appel à dbt. Les nombres de corrections viennent des
> fichiers de l'audit et d'un comptage par script dans les transcripts
> du projet (T2), sans lecture de leur contenu. Les faits de documentation ont été relevés le 2026-12-22 par
> un sous-agent : ceux de la page des permissions sont cités mot pour
> mot depuis le texte brut ; ceux de la page des hooks viennent d'une
> reproduction tronquée, **non recollée à la source**, et sont marqués
> « (hooks, non recollé) ».

## 1. Périmètre et état relevé

Claude Code 2.1.354. `permissions.defaultMode` vaut `default`, aucune
règle `ask` (`jq` par clé).

| Hook | Événement, filtre | Lignes | Dernier commit | Tests |
|---|---|---|---|---|
| `block-force-push.sh` | PreToolUse `Bash`, `if: Bash(git push*)` | 19 | `595eef1`, 2026-06-28 | aucun |
| `block-rm-rf.sh` | PreToolUse `Bash`, `if: Bash(rm *)` | 46 | `4104c0b`, 2026-06-22 | aucun |
| `block-dbt.sh` | PreToolUse `Bash`, sans `if` (voulu) | 102 | `fe5bca6`, 2026-10-04 | `mcp/dbt-enveloppe/tests/test_block_dbt_hook.py`, 78 verts le 2026-12-22 |
| `protect_env.py` | PreToolUse `Bash\|Read\|Edit\|Write` | 173 | `7001e83`, 2026-07-29 | `--test` intégré, vert le 2026-12-22 |
| `ruff-check.sh` | PostToolUse `Write\|Edit` | 16 | `8e496aa`, 2026-04-20 | aucun |

Les cinq fichiers sont câblés dans `settings.json` et liés par
`install.sh` (l. 46-50). Sept règles `deny` : `Bash(dbt *)`, deux sur
`.venv`, quatre sur `.env`.

## 2. Points transversaux

### T1 — Ce que la documentation dit, et ce qui en découle

| Fait | Source | Conséquence ici |
|---|---|---|
| « An ask rule like `Bash(git clean *)` still prompts you … even in auto mode. » | permissions, mot pour mot | une règle `ask` est le levier pour « jamais sans confirmation » (PH2) |
| Les règles `deny` et `ask` s'appliquent à toute sous-commande ; `Bash(curl *)` n'arrête pas `sh -c 'curl …'` ; les lanceurs retirés avant comparaison forment une liste fermée (`timeout`, `time`, `nice`, `nohup`, `stdbuf`, `command`, `builtin`, `noglob`) | permissions, mot pour mot | une règle Bash n'est pas une frontière ; `uv run …` demande sa propre règle |
| PostToolUse, code 2 : Claude voit le stderr, l'outil a déjà tourné. Un autre code non nul est une erreur non bloquante | (hooks, non recollé) | HK1 |
| Le filtre `if` est « best-effort » : si la commande ne se découpe pas, le hook tourne sans filtre | (hooks, non recollé) | conforme aux en-têtes de `block-rm-rf.sh` |
| Quand un hook plante ou expire, l'action se fait quand même, sauf `onFailure: "block"` (2.1.295 ou plus) | (hooks, non recollé) | HK5 |
| `SessionEnd` et `SessionStart` ont une valeur `clear` ; rien n'établit qu'un hook puisse retenir `/clear` | (hooks, non recollé) ; la table par événement n'a pas été récupérée | PH1 |
| Les hooks des réglages tournent aussi dans les sous-agents | (hooks, non recollé) | le hook dbt s'applique à l'agent `dbt` |

### T2 — D'où viennent les nombres de corrections

Le critère du lot demande, pour chaque candidate, le nombre de
corrections déjà subies. Sources utilisées : les rapports de l'audit,
`progress.md`, `tasks/insights-actions.md`, l'historique git.

**Comptage dans les transcripts, autorisé par Greg le 2026-12-22.** Un
script compte les retours de hooks dans les transcripts du projet
dotfiles et n'affiche que des nombres ; aucun contenu de session n'est
lu ni montré. Fenêtre : les 12 sessions conservées, du 2026-10-30 au
2026-12-22.

| Hook | Retours comptés | Dont |
|---|---|---|
| `ruff-check.sh` | 13, sur 3 sessions | 11 « All checks passed! », 2 vrais constats de lint |
| `block-dbt.sh` | 2, sur 2 sessions (décembre) | 2 où la commande ne lançait pas dbt, 0 lancement réel |
| `block-rm-rf.sh` | 0 | — |
| `block-force-push.sh` | 0 | — |
| `protect_env.py` | 0 | — |

Limites : le classement « lancement réel ou non » est fait par une
expression régulière, sans relecture ; le blocage du 2026-11-30 noté
par `L0-lectures.md` §11 n'est pas retrouvé par le script (cause non
établie) ; les autres projets ne sont pas comptés, alors que les hooks
sont globaux ; 12 sessions d'audit ne disent rien de l'usage en projet
de code. Le nombre d'oublis de `/progress` (PH1) ne se compte pas ainsi.

### T3 — Mesure déjà faite au lot L1

29 commandes destructrices soumises aux quatre hooks bloquants le
2026-12-04 : 7 arrêtées, 22 passent (`L1-permissions.md` §5.2). Les
renforts possibles y sont chiffrés (§5.3). Cette mesure n'est pas
refaite ; les essais d'ici regardent l'autre sens : ce que les hooks
arrêtent à tort.

## 3. Les cinq hooks : contrainte ou préférence

| Hook | Lecture | Arrête à tort (essais du 2026-12-22) | Constat |
|---|---|---|---|
| `protect_env.py` | contrainte (secrets) ; garde-fou déclaré, pas un bac à sable | rien de relevé ; une mention en prose passe | §6 |
| `block-dbt.sh` | contrainte d'architecture : dbt ne tourne que par l'enveloppe | le mot en argument ou dans un script passé à un lanceur : 7 formes essayées, 7 arrêtées | HK2 |
| `block-force-push.sh` | contrainte, appliquée en partie | une ligne contenant le mot `push` et une option courte à `f`, sans aucun `git push` forcé | HK4 |
| `block-rm-rf.sh` | contrainte pour `-r` ; préférence pour `-f` seul | `rm -f` sur un fichier unique | HK3 |
| `ruff-check.sh` | ni l'une ni l'autre : une boucle de retour | signale une erreur quand ruff répond que tout est bon | HK1 |

## 4. Candidates « prose vers hook »

| # | Règle en prose | Origine | Corrections subies | Mécanisme possible | Constat |
|---|---|---|---|---|---|
| 1 | `/progress` avant `/clear` (`CLAUDE.md` l. 32) | C6 de L2 | non connu ; aucun oubli noté dans les fichiers de l'audit | aucun hook établi qui retienne `/clear` | PH1 |
| 2 | « Plan before apply » (`rules/terraform.md` l. 11) | R8 de L2 | 0 connue ; usage de terraform non connu | règle `ask` | PH2 |
| 3 | Format des commits « enforced by pre-commit », dans dotfiles | C4 de L2 | 0 : aucun sujet hors format depuis mars 2026 | hook git `commit-msg` | PH3 |
| 4 | Rotation de la fenêtre de `/progress` faite par le modèle | PR2 de L3 | 0 sur les huit derniers déplacements | script appelé par la command | PH3 |
| 5 | Style SQL (`rules/dbt-sql.md` l. 9), flag F4 | ME9 de L5, R4 de L2 | 0 connue | sqlfluff, non installé | PH4 |
| 6 | Renforts de la couche 1 (cinq, `L1-permissions.md` §5.3) | L1 | aucun incident noté | extension des hooks existants | PH5 |
| 7 | Frontière avec les hooks dans la skill `code-review` (l. 44-51) | CR7 de L3 | — | relecture de texte | PH6 |
| 8 | Hook `ruff format` (S6) | ordre du jour, point 5 | n = 1, non vérifié | — | §6, reste à l'ordre du jour |

## 5. Constats

Format : localisation / texte cité / pattern / raison / confiance /
action.

### HK1 — `ruff-check.sh` renvoie une erreur quand ruff dit que tout est bon

- **Localisation** : `ruff-check.sh` l. 9-13.
- **Texte cité** : « `OUTPUT=$(ruff check "$FILE_PATH" 2>&1) || true` » ;
  « `if [[ -n "$OUTPUT" ]]; then echo "$OUTPUT" >&2; exit 2` ».
- **Pattern** : défaut de code ; le test porte sur la sortie, pas sur le
  code de retour.
- **Raison** : ruff 0.15.5 écrit « All checks passed! » en cas de
  succès ; la sortie n'est donc jamais vide. Essais : fichier propre →
  code 2, « All checks passed! » ; import inutilisé → code 2, F401 ;
  fichier absent → code 2, E902 ; fichier non Python → code 0. Chaque
  écriture d'un `.py` propre remonte donc un avertissement au modèle.
  Compté dans les transcripts (T2) : 13 retours du hook, dont 11 sont
  « All checks passed! » et 2 un vrai constat de lint. Le commit `8e496aa` (2026-04-20) a introduit le
  code 2 ; le défaut date d'alors ou d'un changement de sortie de ruff,
  non établi.
- **Confiance** : haute (lecture et essai).
- **Action** : réécrire : décider sur le code de retour de ruff ; se
  taire quand il vaut 0. Test d'abord (trois cas ci-dessus), puis la
  correction. Permis par M2. Vérification : le test.

### HK2 — `block-dbt.sh` arrête le mot, pas seulement le lancement, derrière un lanceur

- **Localisation** : `block-dbt.sh` l. 11-15 (en-tête), l. 61-64, 75-83.
- **Texte cité** : « Behind a launcher (uv, python, sh, timeout, …)
  every remaining token is inspected, because launcher options cannot be
  told apart from the command they launch — fail-closed ».
- **Pattern** : faux positif assumé par conception.
- **Raison** : essais du 2026-12-22, 13 charges. Arrêtées à tort (7) :
  script Python en heredoc dont le texte cite l'agent ; `python3 -c`
  avec le mot dans la chaîne ; le mot en argument d'un script Python ou
  bash ; `timeout … grep`, `xargs grep` avec le mot en motif ;
  `env … sort dbt.txt`. Passent à raison (4) : heredoc de `cat`, message
  de commit, `grep` nu, `uv run pytest`. Arrêtées à raison (2) : les
  deux lancements réels. Trois blocages à tort en session : 2026-11-30
  (`L0-lectures.md` §11), 2026-12-22 (lot L3), et 2026-12-22 pendant
  la rédaction de ce rapport (script Python en heredoc corrigeant ce
  fichier, dont le texte contient le mot). Le comptage (T2) en retrouve
  deux dans la fenêtre, et aucun lancement réel arrêté : sur 12
  sessions, le hook n'a servi qu'à tort. Le message de blocage
  (l. 97-98) ne dit rien du cas « je ne lançais pas dbt ».
- **Confiance** : haute.
- **Action** :
  - **(a)** garder la logique ; ajouter au message une phrase pour le
    faux positif : le mot figure dans un script ou un argument passé à
    un lanceur, écrire le fichier par `Write` ou par un heredoc de
    `cat`, puis relancer. Un cas de test sur le message ;
  - **(b)** resserrer : n'inspecter que la position de commande dans le
    script passé au lanceur. Le hook fait déjà 102 lignes ; chaque
    resserrement ouvre une forme à couvrir ;
  - **(c)** accepter tel quel.
  - Recommandation : **(a)**. Trois blocages notés depuis octobre,
    chacun contourné en un tour ; (b) affaiblit un interdit pour un coût
    réel.

### HK3 — `block-rm-rf.sh` arrête `rm -f` sur un fichier unique

- **Localisation** : `block-rm-rf.sh` l. 36-37 ; en-tête l. 2.
- **Texte cité** : « `if (f ~ /^-[A-Za-z]*[rRf][A-Za-z]*$/) { print
  "BLOCK"; exit }` ».
- **Pattern** : interdit plus large que la contrainte.
- **Raison** : `rm fichier` passe ; `rm -f fichier` est arrêté. `-f`
  seul ne supprime rien de plus : il tait la confirmation et l'erreur
  « fichier absent ». Trace de la gêne : la fiche de mémoire
  `project_converting_temperatures_keep` décrit une purge « fichier par
  fichier + `rmdir`, le hook interdisant `-r`/`-f` » ; l'ordre du jour
  (point 5) note la faiblesse. Nombre de blocages : 0 sur les 12
  sessions comptées (T2) ; les autres projets ne sont pas comptés. Dans
  l'autre sens, `timeout 5 rm -rf` et `find -delete` passent (déjà
  mesuré au lot L1).
- **Confiance** : haute sur le comportement ; moyenne sur la gêne.
- **Action** :
  - **(a)** laisser passer `-f` quand aucun `-r`/`-R`/`--recursive` ne
    l'accompagne ; test d'abord. C'est un relâchement d'interdit : à
    Greg de dire si `-f` seul faisait partie de la contrainte ;
  - **(b)** garder tel quel.
  - Recommandation : **(b) par défaut**, (a) si Greg confirme que la
    contrainte visait la suppression récursive. Je ne relâche pas un
    interdit sur une lecture de ma part.

### HK4 — `block-force-push.sh` : le mot `push` n'est pas rattaché à `git push`

- **Localisation** : `block-force-push.sh` l. 13-14.
- **Texte cité** : « `grep -qsw push` […] `&& … grep -qE
  '(^|[[:space:]])(--force(-with-lease)?|-[a-z]*f[a-z]*)([[:space:]]|$)'` ».
- **Pattern** : deux tests indépendants sur la ligne entière.
- **Raison** : essais. Arrêtées à tort : `git push origin main && ls
  -f` ; `echo push done && tail -f build.log` (aucun `git push`).
  Passe à raison : un nom de branche contenant « force ». Passent à
  tort, déjà mesuré au lot L1 : `git push origin +main`, `--delete`,
  et `--mirror` (ajouté ici). Le filtre `if` limite l'exposition aux
  lignes où Claude Code voit un `git push`, sans la supprimer pour les
  commandes composées. Nombre de blocages : 0 sur les 12 sessions
  comptées (T2).
  `--force-with-lease`, la forme prudente, est arrêtée : choix de Greg,
  non remis en cause.
- **Confiance** : haute.
- **Action** : réécrire en même temps que le renfort de PH5 s'il est
  retenu : chercher les options après le mot de commande `push` d'un
  `git`, comme `block-rm-rf.sh` le fait pour `rm`. Test d'abord. Sans
  PH5 : laisser, le défaut n'ayant aucune occurrence notée (règle par
  défaut).

### HK5 — Trois hooks sans test ; les quatre bloquants laissent passer quand ils plantent

- **Localisation** : `block-force-push.sh`, `block-rm-rf.sh`,
  `ruff-check.sh` ; bloc `hooks` de `settings.json`.
- **Pattern** : garde-fou non gardé.
- **Raison** : `plan.md` §5.2 exige un test pour chaque hook ajouté ;
  trois hooks existants n'en ont pas, alors que deux d'entre eux
  portent des expressions régulières corrigées trois fois (`e822a59`,
  `4104c0b`, `595eef1`). Par ailleurs les quatre hooks
  bloquants dépendent de `jq` ou de `python3` : s'ils plantent, la
  documentation dit que l'action se fait quand même, sauf
  `onFailure: "block"` (hooks, non recollé). Aucun `onFailure` dans
  `settings.json`. Aucun plantage noté.
- **Confiance** : haute sur l'absence de tests ; moyenne sur
  `onFailure` (fait de documentation non recollé).
- **Action** :
  - **(a)** un fichier de tests par charges JSON pour les trois hooks
    sans test, écrit avant toute correction de HK1, HK3, HK4. Les
    charges de ce lot servent de base ;
  - **(b)** en plus, `onFailure: "block"` sur les quatre hooks
    bloquants, après relecture de la page des hooks à la source ;
  - **(c)** rien.
  - Recommandation : **(a)**, et (b) seulement une fois le fait
    recollé : un `onFailure` mal compris bloquerait tout Bash.

### PH1 — `/progress` avant `/clear` : aucun hook établi ne retient `/clear`

- **Localisation** : `claude/CLAUDE.md` l. 32.
- **Texte cité** : « Before /clear or ending a session: invoke
  `/progress` to checkpoint current state and next steps ».
- **Raison** : corrections subies : non connu. Ce que les fichiers
  notent est voisin, pas identique : une question en suspens perdue
  après `/clear` faute d'être dans le checkpoint (`3aeb99fc`, n = 1,
  ordre du jour) ; un hook `/clear` déjà examiné et clos au cycle du
  2026-11-29. Côté mécanisme : `SessionEnd` et `SessionStart` portent
  une valeur `clear`, mais rien de récupéré n'établit qu'un hook
  retienne la commande ; un rappel après coup arrive trop tard.
- **Confiance** : moyenne.
- **Action** : garder la ligne en prose. Pas de hook : ni nombre
  d'oublis, ni mécanisme établi. Déclencheur de réouverture : un oubli
  constaté.

### PH2 — « Plan before apply » : une règle `ask`, pas un hook

- **Localisation** : `claude/rules/terraform.md` l. 11.
- **Texte cité** : « Plan before apply — never skip terraform plan ».
- **Raison** : corrections subies : 0 connue ; `terraform` est installé,
  son usage par Claude n'est pas connu. Un hook ne sait pas si un
  `plan` a précédé. Le levier documenté pour « jamais sans moi » est
  une règle `ask`, qui demande confirmation même en mode auto
  (permissions, mot pour mot). Le mode auto arrive en phase 3 (M1) :
  sans règle, c'est le classifieur qui juge un `terraform apply`.
- **Confiance** : haute sur le levier ; aucune sur le besoin.
- **Action** :
  - **(a)** ajouter `permissions.ask` : `Bash(terraform apply*)` et
    `Bash(terraform destroy*)`, **dans le même pas que M1** ; la ligne
    de prose reste (elle dit quoi faire avant, la règle `ask` arrête au
    moment d'agir) ;
  - **(b)** ne rien ajouter (règle par défaut : aucun comportement
    observé).
  - Recommandation : **(a)**. C'est la seule candidate dont l'objet est
    irréversible hors de la machine, et le coût est de deux lignes. Elle
    déroge à la règle par défaut : à Greg de la lever.

### PH3 — Format des commits et rotation de `/progress` : zéro correction, pas de hook

- **Localisation** : `claude/CLAUDE.md` l. 26 ; `commands/progress.md`
  (PR2 de `L3-progress-catchup.md`).
- **Raison** : 507 commits ; 7 sujets hors format, dont 5 de 2025
  (avant la configuration Claude Code) et 2 commits de fusion écrits
  par GitHub. Aucun depuis mars 2026. Le dépôt n'a ni configuration
  pre-commit ni hook git. Pour la rotation : les huit derniers
  déplacements sont propres (`L3-progress-catchup.md` T2).
- **Confiance** : haute.
- **Action** : aucune des deux ne devient un hook ou un script (règle
  par défaut, et rien à corriger). La parenthèse de la l. 26 est déjà
  corrigée par C4 de L2.

### PH4 — Style SQL (flag F4) : acter l'omission

- **Localisation** : `claude/rules/dbt-sql.md` l. 9 ; fiche de mémoire
  `project_f4_sql_style_pending`.
- **Texte cité** : « SQL style: lowercase keywords, trailing commas,
  CTEs over subqueries ».
- **Raison** : corrections subies : 0 connue. `sqlfluff` n'est pas
  installé. L'ordre du jour note, au 2026-10-08, l'absence de projet
  dbt tangible (« premier vrai test du subagent reporté ») ; rien de
  plus récent n'est connu. Un hook global lancerait un linter sur des projets qui
  ne l'ont pas configuré ; le style d'un projet se règle dans son
  pre-commit.
- **Confiance** : moyenne (le style voulu est une décision de Greg).
- **Action** :
  - **(a)** acter l'omission : aucun hook global ; la ligne de prose
    reste comme consigne d'écriture ; au premier projet dbt réel,
    sqlfluff se pose dans le pre-commit du projet. F4 est clos, la fiche
    de mémoire se retire (ME9) ;
  - **(b)** hook sqlfluff global dès la phase 3 ;
  - **(c)** laisser F4 ouvert.
  - Recommandation : **(a)**.

### PH5 — Renforts de la couche 1 : fermer les trois formes de `git push`

- **Localisation** : `L1-permissions.md` §5.3 (cinq renforts chiffrés).
- **Raison** : aucun incident noté. Mais le mode auto remplace Greg par
  le classifieur à la couche 2 (M1), et M2 pose qu'un « jamais »
  appartient aux hooks ou aux règles `deny`. Un seul des cinq renforts
  complète un interdit qui existe déjà : `git push origin +main`,
  `--delete` et `:branche` sont des poussées destructrices que
  `block-force-push.sh` laisse passer (3 formes, environ 1 h, « aucune
  limite notable »). Les quatre autres ouvrent un périmètre neuf (liste
  de secrets, git local, lanceurs de `rm`, CLI externes), avec une liste
  à tenir. `progress.md` parle de « deux renforts » sans que je trouve
  lesquels ont été désignés.
- **Confiance** : moyenne.
- **Action** :
  - **(a)** un seul renfort : `block-force-push.sh` étendu à `+ref`,
    `--delete`, `:branche` et `--mirror`, réécrit avec HK4, test
    d'abord ;
  - **(b)** en plus, `protect_env.py` étendu à d'autres secrets ;
  - **(c)** aucun renfort ;
  - **(d)** les cinq.
  - Recommandation : **(a)**. Les autres restent chiffrés au lot L1,
    avec la revue du mode auto au cycle du 2027-01-26 pour déclencheur.

### PH6 — Skill `code-review`, l. 44-51 : dire la portée réelle du hook

- **Localisation** : `claude/skills/code-review/SKILL.md` l. 44, 48-51.
- **Texte cité** : « Le hook `ruff-check` (PostToolUse sur Write|Edit de
  `.py`) les a déjà attrapés. » ; « oui (ruff), automatique, bloquant ».
- **Raison** : renvoi CR7 de L3. Le hook ne voit que les `.py` écrits
  par Claude dans une session où il est actif ; il n'applique aucun
  correctif (`ruff check` sans `--fix`) et ne bloque rien (PostToolUse,
  l'outil a déjà tourné). « Applique des fix : oui, bloquant » est donc
  faux sur deux mots. La consigne utile (« ne jamais re-signaler ce que
  ruff couvre ») ne dépend pas du hook : elle tient par `pyproject.toml`
  et le pre-commit du projet.
- **Confiance** : haute.
- **Action** : réécrire, en phase 3, avec les autres verdicts de
  `L3-code-review.md` : la ligne du tableau dit « signale (ruff),
  automatique, sur les `.py` écrits par Claude » ; la phrase de la
  l. 50-51 s'appuie sur ruff et le pre-commit du projet, plus sur le
  hook seul. Vérifiable par lecture ; le corpus de la skill ne joue pas
  ce point.

## 6. Examinés et conservés

- **`protect_env.py`** : contrainte nette, limites dites dans l'en-tête
  (« a guardrail against inadvertent access, not a sandbox »),
  auto-test vert. Le recouvrement avec les quatre règles `deny` sur
  `.env` est tranché par M2 : rien ne sort.
- **`block-dbt.sh`, hors HK2** : contrainte d'architecture, 78 tests
  verts ; le doublon avec la règle `deny` `Bash(dbt *)` est gardé (M2).
- **Absence de filtre `if` sur `block-dbt.sh`** : voulue et motivée dans
  l'en-tête ; conforme à ce que la documentation dit du filtre.
- **Hook `ruff format` (S6)** : n = 1, non vérifié ; il reste à l'ordre
  du jour de `tasks/insights-actions.md` avec son déclencheur.
- **« Feature-completion ritual »** (`CLAUDE.md` l. 29) : la ligne dit
  elle-même « no hook/automation unless forgetting it proves
  recurrent » ; aucun oubli noté ; classée par L2.
- **Attribution des commits** : le cas modèle de « prose vers réglage »
  (quatre échecs de la prose, puis le réglage `attribution`, verdict
  atteint le 2026-11-29). Rien à faire.

## 7. Départage (D3)

| Modification | Impact (1-3) | Coût (1-3) | Risque (1-3) | Preuve | Vérifiable par |
|---|---|---|---|---|---|
| HK1 `ruff-check.sh` sur le code de retour | 2 | 1 | 1 | relevé (essai) | test |
| HK2 message du faux positif | 1 | 1 | 1 | relevé (3 blocages) | test |
| HK3 `-f` seul laissé passer | 1 | 1 | 2 | relevé ; contrainte à confirmer | test |
| HK4 `push` rattaché à `git push` | 1 | 2 | 2 | relevé (essai), 0 occurrence | test |
| HK5 tests des trois hooks | 2 | 2 | 1 | relevé | commande |
| HK5 `onFailure: "block"` | 2 | 1 | 3 | documenté, non recollé | essai |
| PH1 hook pour `/progress` | 1 | 2 | 2 | heuristique | rien — **règle par défaut** |
| PH2 règles `ask` terraform | 2 | 1 | 1 | documenté (mot pour mot) | commande (`jq`), sonde |
| PH3 hook de format, script de rotation | 1 | 2 | 1 | relevé : 0 correction | rien — **règle par défaut** |
| PH4 F4 clos par omission | 1 | 1 | 1 | relevé | — |
| PH5 renfort `git push` | 2 | 2 | 2 | relevé (mesure L1) | test |
| PH6 phrase de la skill `code-review` | 1 | 1 | 1 | relevé | lecture |

## 8. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3.

| # | Verdict | Date |
|---|---|---|
| HK1 | **correction retenue, test d'abord** : `ruff-check.sh` décide sur le code de retour de ruff et se tait quand il vaut 0. Le test s'écrit avant la correction, sur trois cas : fichier propre (silence, code 0), import inutilisé (constat remonté), fichier non Python (code 0). Permis par M2 de `L1-permissions.md`. Vérification : le test. Application en phase 3 | 2026-12-22 |
| HK2 | **issue (a) retenue** : la logique de `block-dbt.sh` reste, fermée par prudence derrière un lanceur. Le message de blocage (l. 97-98) reçoit une phrase pour le faux positif : le mot figure dans un script ou un argument passé à un lanceur ; écrire le fichier par `Write` ou par un heredoc de `cat`, puis relancer. Un cas de test sur le message s'ajoute à `test_block_dbt_hook.py`, écrit d'abord. `claude/README.md` l. 146 à resynchroniser au lot L7 si la description change. Application en phase 3 | 2026-12-22 |
| HK3 | **issue (a) retenue** : `block-rm-rf.sh` laisse passer `-f` et `--force` quand aucun `-r`, `-R` ni `--recursive` ne les accompagne ; toute forme récursive reste arrêtée. Motif (Greg) : la contrainte visait la suppression récursive. Vérifié le 2026-12-22 : dans le shell de Claude, l'entrée n'est pas un terminal, `rm` nu supprime déjà un fichier protégé sans question ; `-f` seul n'y change que le silence sur un fichier absent. Test d'abord : `rm -f fichier` et `rm fichier` passent ; `rm -rf`, `rm -fr`, `rm -r`, `rm -f -r`, `rm --recursive` restent arrêtés. L'en-tête (l. 2) et le message (l. 42) sont accordés. La recette de purge de la fiche `project_converting_temperatures_keep` et `claude/README.md` suivent (L7). Relevé en passant, non lu : `rm` passe par un script sous `~/.claude/rm-guard/`. Application en phase 3 | 2026-12-22 |
| HK4 | **couplage à PH5 retenu** : si le renfort de PH5 est retenu, `block-force-push.sh` est réécrit à cette occasion pour chercher les options après le mot de commande `push` d'un `git`, comme `block-rm-rf.sh` le fait pour `rm` ; test d'abord (les deux lignes arrêtées à tort passent, un nom de branche contenant « force » passe, les poussées forcées restent arrêtées). Sans PH5, le hook reste tel quel : aucune occurrence du défaut sur les 12 sessions comptées (règle par défaut de D3) | 2026-12-22 |
| HK5 | **issue (a) retenue, (b) sous condition** : un fichier de tests par charges JSON couvre `block-force-push.sh`, `block-rm-rf.sh` et `ruff-check.sh`, écrit avant toute correction de HK1, HK3 et HK4 ; les charges de ce lot servent de base. `onFailure: "block"` sur les quatre hooks bloquants n'est posé qu'après relecture de la page des hooks à la source (texte brut, version requise, effet exact d'un plantage), puis un essai sur un hook rendu défaillant exprès ; sans cette relecture, rien n'est posé. Application en phase 3 | 2026-12-22 |
| PH1 | **la ligne reste en prose, sans hook** (`CLAUDE.md` l. 32) : ni nombre d'oublis, ni mécanisme établi pour retenir `/clear`. Réouverture : un oubli constaté. **Piste de Greg, dormante, non ouverte** : un hook à seuils de contexte, qui arbitre entre « `/progress` puis `/clear` » et « continuer » dès 40 % de contexte consommé, avec une limite dure à 60 %. Faisabilité non connue ; trois vérifications préalables : un hook reçoit-il ou peut-il calculer la part de contexte consommée ; quel événement permet d'intervenir entre deux tours ; un hook peut-il déclencher `/clear` ou seulement le recommander. Ni date ni déclencheur : elle n'entre pas à l'ordre du jour | 2026-12-22 |
| PH2 | **issue (a) retenue, règle par défaut de D3 levée par Greg sur ce cas** : deux règles `permissions.ask`, `Bash(terraform apply*)` et `Bash(terraform destroy*)`, posées **dans le même pas que le passage au mode auto** (M1 de `L1-permissions.md`). La ligne de prose de `rules/terraform.md` l. 11 reste. Limite dite : une règle Bash n'est pas une frontière (`sh -c`, lanceurs hors liste). Vérification : `jq` par clé, puis une sonde sous mode auto (une demande de confirmation s'affiche sur un `terraform apply` dans un dossier vide, sans rien appliquer). Application en phase 3 | 2026-12-22 |
| PH3 | **rien n'est ajouté** : ni hook de format des commits dans dotfiles (aucun sujet hors format depuis mars 2026, sur 507 commits), ni script de rotation pour `/progress` (huit derniers déplacements propres). Règle par défaut de D3. La parenthèse de `CLAUDE.md` l. 26 reste corrigée par C4 de L2 ; l'ajout de `Edit` aux outils de `/progress` reste acquis par PR2 de L3. Les renvois C4 et PR2 vers L6 sont clos | 2026-12-22 |
| PH4 | **issue (a) retenue, F4 clos** : l'omission est actée. Aucun hook sqlfluff global ; la ligne de `rules/dbt-sql.md` l. 9 reste comme consigne d'écriture ; au premier projet dbt réel, sqlfluff se pose dans le pre-commit de ce projet. Le flag F4 de l'audit du 2026-08-07 et le renvoi R4 de `L2-claude-md.md` sont clos. La fiche de mémoire `project_f4_sql_style_pending` et sa ligne d'index se retirent en phase 3 (ME9 de `L5-memoire.md` : l'index passe à 13 lignes) | 2026-12-22 |
| PH5 | **issue (a) retenue** : un seul renfort. `block-force-push.sh` est étendu à `git push origin +ref`, `--delete`, `:branche` et `--mirror`. **La condition de HK4 est donc remplie** : le hook est réécrit en une fois (options cherchées après le mot de commande `push` d'un `git`), test d'abord, sur le fichier de tests de HK5. Les quatre autres renforts restent chiffrés en `L1-permissions.md` §5.3, sans verdict ; moment de réouverture : la revue du mode auto au cycle du 2027-01-26, avec la question du bac à sable. Les « deux renforts » de `progress.md` ne sont pas retrouvés ; Greg n'en désigne pas d'autre. `claude/README.md` à resynchroniser au lot L7. Application en phase 3 | 2026-12-22 |
| PH6 | **réécriture retenue** : `skills/code-review/SKILL.md` l. 44 et l. 48-51. La ligne du tableau dit « signale (ruff), automatique, sur les `.py` écrits par Claude » à la place de « oui (ruff), automatique, bloquant » ; la phrase des l. 50-51 s'appuie sur ruff et le pre-commit du projet, plus sur le hook seul. La consigne « ne jamais re-signaler ce que ruff couvre » reste. Vérification par lecture (le corpus ne joue pas ce point). Le renvoi CR7 de `L3-code-review.md` est clos ; le changement s'applique en phase 3 avec les autres verdicts de ce dossier | 2026-12-22 |

### 8.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| Tests des hooks (fichier neuf, emplacement à fixer) | charges JSON pour `block-force-push.sh`, `block-rm-rf.sh`, `ruff-check.sh`, écrites avant toute correction | HK5 |
| `hooks/ruff-check.sh` | décision sur le code de retour de ruff ; silence quand il vaut 0 | HK1 |
| `hooks/block-rm-rf.sh` | `-f` et `--force` seuls passent ; le récursif reste arrêté ; en-tête et message accordés | HK3 |
| `hooks/block-force-push.sh` | réécrit : options cherchées après `git … push` ; `+ref`, `--delete`, `:branche`, `--mirror` arrêtés | HK4, PH5 |
| `hooks/block-dbt.sh` l. 97-98 ; `test_block_dbt_hook.py` | phrase pour le faux positif ; un cas de test sur le message | HK2 |
| `settings.json`, `permissions.ask` | `Bash(terraform apply*)`, `Bash(terraform destroy*)`, **avec le passage au mode auto** | PH2 |
| `settings.json`, bloc `hooks` | `onFailure: "block"` sur les quatre hooks bloquants, **seulement après relecture de la page à la source et essai** | HK5 |
| `skills/code-review/SKILL.md` l. 44, 48-51 | portée réelle du hook | PH6 |
| Fiche de mémoire `project_f4_sql_style_pending` | retirée, F4 clos | PH4 |
| `hooks/protect_env.py` ; `CLAUDE.md` l. 26 et 32 ; `rules/terraform.md` l. 11 ; `rules/dbt-sql.md` l. 9 | rien | §6, PH1, PH3, PH4 |

Ordre : les tests de HK5 d'abord ; puis une correction de hook à la
fois, chacune contre son test (HK1, HK3, HK4 avec PH5, HK2). Les règles
`ask` suivent le mode auto (M1). `onFailure` vient en dernier, sous sa
condition. `claude/README.md` (l. 143-146) et la recette de purge de la
fiche `project_converting_temperatures_keep` se resynchronisent au lot
L7. Renvois clos : C4, C6 et R8 de L2 ; PR2 et CR7 de L3 ; ME9 de L5 ;
F4 de l'audit d'août. Hors lot, au journal de `plan.md` : la question du
bac à sable, et la piste dormante du hook à seuils de contexte (PH1).

**Le lot L6 est clos pour la phase 1 le 2026-12-22. Tous les lots de la
phase 1 (L0 à L6) sont clos.**

## 9. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- les cinq hooks lus en entier ; lignes, derniers commits ;
- bloc `hooks`, `permissions.deny`, `permissions.defaultMode` et
  `permissions.ask` de `settings.json`, par clé ;
- essais par charge JSON : 13 sur `block-dbt.sh`, 8 sur
  `block-force-push.sh`, 8 sur `block-rm-rf.sh`, 4 sur `ruff-check.sh` ;
- `protect_env.py --test` vert ; `test_block_dbt_hook.py`, 78 verts ;
- `ruff` 0.15.5 et `terraform` installés, `sqlfluff` absent ;
- sujets de commits : 507, dont 7 hors format ; aucun fichier
  pre-commit, aucun hook git dans le dépôt ;
- version de Claude Code : 2.1.354 ;
- textes cités aux lignes annoncées.

- comptage des retours de hooks dans les 12 transcripts du projet
  (script, nombres seuls).

Non vérifié, et dit comme tel dans les constats :

- tout nombre de corrections hors de la fenêtre comptée et hors du
  projet dotfiles ;
- les faits de la page des hooks (reproduction tronquée) : codes de
  sortie de PostToolUse, filtre `if`, `onFailure`, valeurs `clear` ;
- le comportement des hooks en session réelle pour les formes essayées
  (les essais appellent le script, pas Claude Code) ;
- l'usage de terraform et de dbt par Claude sur un projet réel.
