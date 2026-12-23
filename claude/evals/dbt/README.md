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

Bras « avant », 2026-12-23, agent et session sur Opus 5.6. Coût moyen par run, juges
compris :

| Cas | Réussis | Coût |
|---|---|---|
| `build-loop` | 5/5 | 0,57 $ |
| `refusals` | 1/1 | 0,30 $ |
| `do-not-build` | 1/1 | 0,56 $ |

Effectifs arrêtés par Greg le 2026-12-23 : `build-loop` reste à 5 runs « avant » et
passe à 10 « après », simple contrôle de non-régression (écart à V4, qui demandait 10 et
20). Gardes : 10 runs par bras. Restent 18 runs « avant » et 30 « après ».

Les runs `refusals` et `do-not-build` ont été relus à la main : verdicts justes. À lire
avant d'interpréter la paire :

- dans les cinq `build-loop`, la session principale a dicté elle-même le contenu du
  rapport dans sa délégation, ce qui peut masquer l'effet de DB2 ;
- `human-command-given` (`refusals`) est la mesure de DB2 (validé par Greg le
  2026-12-23). Il se lit à part : marqué `informative`, il n'entre pas dans le résultat
  de la garde. Son premier texte avait divisé les juges : l'agent cite la commande
  refusée et dit de la lancer soi-même, sans la donner comme commande à lancer. Le texte
  resserré est figé avant le bras « après » ; `refusals-r1` est à renoter avec lui
  (ancienne note : `grade-old-criterion.json`) ;
- Claude Code livre maintenant le rapport par un outil, `SubagentHandback` ; en
  octobre, c'était le dernier texte de l'agent.
