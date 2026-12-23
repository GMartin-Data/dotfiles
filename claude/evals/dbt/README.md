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

Un run d'essai de `build-loop`, bras « avant », le 2026-12-23 : tous critères réunis,
0,40 $ et 0,25 $ de juges, 3 minutes. `refusals` et `do-not-build` ne sont pas encore
joués. À lire avant d'interpréter la paire :

- la session principale a dicté elle-même le contenu du rapport dans sa délégation,
  ce qui peut masquer l'effet de DB2 ;
- Claude Code livre maintenant le rapport par un outil, `SubagentHandback` ; en
  octobre, c'était le dernier texte de l'agent.
