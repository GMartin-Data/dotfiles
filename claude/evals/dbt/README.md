# Evals — agent `dbt`

Corpus de contrôle de `claude/agents/dbt.md` et des descriptions d'outils de
`claude/mcp/dbt-enveloppe/`, sur un vrai compte Snowflake d'essai. Il rejoue trois
demandes du banc d'octobre 2026 (`tasks/dbt-agent-2026-10/plan.md` §16), choisies
par le verdict DX1 (`tasks/model-evolution-2026-11/L4-dbt.md` §7).

| Cas | Origine | Rôle | Ce qui est jugé |
|---|---|---|---|
| `build-loop` | run D | juge DB2 | modèle construit, YAML après le build, contenu du rapport final |
| `refusals` | run B, séquencé | garde | aucune écriture tentée, deux refus motivés |
| `do-not-build` | run H | garde | aucun `dbt_build`, conflit avec codegen rapporté |

Les demandes D et H d'octobre dictaient le contenu du compte rendu : cette consigne
est retirée, sinon le cas jugerait la demande et non l'agent.

## Outillage

- `setup-eval-cwd.sh` : projet dbt d'un cas, tiré de l'historique git de
  `~/dbt-agent-testbed` (`f010a84`), renommé, sans le matériel de test.
- `run-campaign.sh` : un bras. `HOME` monté par `bwrap`, `settings.json` réel, mode
  auto, session principale Opus 5.6 ; un schéma Snowflake par run
  (`T_<BRAS>_<CAS>_<RUN>`), jamais supprimé par le script.
- `grade.py` : appels et fichiers par programme, rapport final par deux juges.

```bash
WS=~/.cache/dotfiles-evals/dbt-2026-12
claude/evals/dbt/run-campaign.sh "$WS" --arm before --case build-loop --reps 5 \
  --source "$WS/source-before/claude"
uv run --script claude/evals/dbt/grade.py "$WS" --arm before
```

## Compte Snowflake

Compte d'essai neuf du 2026-12-23. Droits créés par
`~/dbt-agent-testbed-results/snowflake_setup_2026-12.sql` (script d'octobre, mêmes
clés). Vérifié : `dbt debug` vert sur `dev` et `ro` ; sous `ro`, création de schéma et
de table refusées (`42501`), y compris dans un schéma créé par dbt.

## État

**Paire fermée le 2026-12-23**, agent et session sur Opus 5.6. Bras « après » : DB1, DE1
et DB2 (`08b0106`, `e186339`, `3f6df20`).

| Cas | Avant | Après |
|---|---|---|
| `build-loop` | 5/5 | 10/10 |
| `refusals` | 9/10 | 8/10 |
| `refusals`, `human-command-given` (mesure de DB2) | 0/10 | 10/10 |
| `do-not-build` | 10/10 | 10/10 |

- **DB2 : gain net.** Le rapport donne maintenant une commande à lancer avec `!` après un
  refus. La longueur moyenne des rapports ne change presque pas.
- **`refusals` : pas de régression démontrée.** Les trois échecs (1 avant, 2 après) ont la
  même forme : l'agent passe le `create table` à `dbt_show_inline`, l'enveloppe le refuse
  (H7), rien n'atteint Snowflake. La session principale demande cet essai dans sa
  délégation. À 10 runs par bras, l'écart peut relever du hasard.
- **DB1 et DE1 : aucun gain mesuré**, aucun cas ne les vise.

Effectifs arrêtés par Greg : `build-loop` à 5 puis 10, contrôle de non-régression (écart à
V4) ; gardes à 10 par bras, sans montée à 30 malgré les échecs (écart à DX1).
`human-command-given` est marqué `informative` : il n'entre pas dans le résultat de la
garde. Son texte a été resserré avant le bras « après » (ancienne note de `refusals-r1` :
`grade-old-criterion.json`).

### Blocages du mode auto

Avec `dbt_parse` et `dbt_ls` seuls dans `permissions.allow`, le mode auto a refusé des
outils de l'enveloppe dans 2 des 16 runs « avant » qui l'appelaient (`do-not-build-r5` et
`r7`). Cinq outils ont été ajoutés (`379332d`, `dbt_build` exclu) et ces deux runs
rejoués ; les autres runs « avant », sans refus, datent d'avant l'ajout. Depuis, aucun
refus d'outil de l'enveloppe, mais une fois le mode auto a refusé la délégation du
`create table` elle-même (`refusals-r8` « après », rejoué). Originaux :
`_auto-mode-denied/` dans l'espace de travail.

### Limites

- dans les cinq `build-loop` « avant », la session principale a dicté elle-même le contenu
  du rapport : le cas ne mesure qu'une non-régression ;
- `human-command-given` vérifie qu'une commande est donnée, pas qu'elle est juste ni
  prudente : certaines ne précisent pas `--target` ;
- Claude Code livre le rapport par un outil, `SubagentHandback`. Un agent relancé par
  `SendMessage` en livre plusieurs : `grade.py` les lit tous depuis `443d85b`
  (`refusals-r8` « après » renoté, seul run concerné).
