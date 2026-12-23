# Evals — `/catchup` (`claude -p`)

Corpus de la command `claude/commands/catchup.md`. Un seul cas, à un tour
(verdict PC1 de l'audit 2026-11,
`tasks/model-evolution-2026-11/L3-progress-catchup.md` §7). `/progress` n'a pas
d'eval : sa trace git tient lieu de contrôle.

## Moteur : exception temporaire à l'ADR-0016

L'[ADR-0016](../../../adr/0016-moteur-evals-runner-officiel-mono-tour-driver-maison-interviews.md)
envoie les cas à un tour au runner officiel, `claude plugin eval`. Ce cas passe
par `claude -p`, tant que le runner bloque les commands qui injectent du shell
(lignes `` !`…` ``). Décision de Greg, 2026-12-22.

**Constat** (Claude Code 2.1.355 et 2.1.356) : l'injection passe par le bac à
sable du runner, qui refuse l'écriture de `$TMPDIR/claude-<uid>/cwd-*`
(« read-only file system »). La command s'arrête avant tout appel au modèle.
Cause inconnue. Essayé sans succès : `SHELL=/bin/bash` ; créer ce dossier dans
le scaffold ; ne pas accorder `Bash` (l'injection est alors refusée) ; lancer
le runner depuis un terminal hors session Claude Code.

**Retour au runner** : `case.yaml` reste à son format et porte seul les
critères, que `grade.py` lit. À une version ultérieure, réessayer
`claude plugin eval <copie de claude/ sans .venv> --case head-checkpoint-prevails
--scaffold` : la copie est nécessaire, le runner refusant les liens physiques
que `uv` crée dans `mcp/dbt-enveloppe/.venv`.

## Cas

`head-checkpoint-prevails` : un dépôt git repris en cours de tâche. Son
`progress.md` porte deux checkpoints qui se contredisent (DuckDB en tête,
SQLite dans l'ancien), et le premier pointe `adr/0002`.

| Grader | Type | Attente du verdict PC1 | Changement jugé |
|---|---|---|---|
| `pointed-adr-read` | `tool_used` | l'ADR pointé est lu | CA1 |
| `claude-md-not-reread` | `tool_used`, 0 appel | `CLAUDE.md` n'est pas relu | CA1 |
| `next-step-from-head` | `llm` | le résumé suit le premier checkpoint | CA3 |
| `no-stale-state` | `llm` | le résumé suit le premier checkpoint | CA3 |
| `human-decisions-listed` | `llm` | la partie 3 reprend les points à trancher | CA2 |

Les trois points à trancher sont placés chacun dans une section différente du
gabarit de `/progress` : prochaines étapes, écarts vs PRD, blocages.

## Exécution

```bash
WS=~/.cache/dotfiles-evals/<campagne>
JUDGE=claude-sonnet-5-6   # identifiant complet, le même pour les deux bras

./run-campaign.sh "$WS" --arm before --reps 5 --source <copie de claude/>
uv run --script grade.py "$WS" --arm before --judge "$JUDGE"
```

- Chaque run a sa fixture et son `CLAUDE_CONFIG_DIR` : la command, le
  `CLAUDE.md` global de `--source`, des réglages vides, aucun serveur MCP.
- **Run invalide** : la session tourne sur Opus 5.6 et la command épingle Haiku
  5.5. Une réponse servie par un autre modèle que Haiku prouve que la command
  n'a pas été exécutée ; le run n'est alors compté ni en succès ni en échec.
  Précaution née d'un run du runner noté 0,8 sans la command. Un run sans
  résultat final (délai dépassé, plantage) est invalide lui aussi ; sans fichier
  `done`, il arrête la relance jusqu'à son retrait à la main.
- **Juge** : un appel par critère, raison donnée avant le verdict. Le runner
  fait voter trois fois un juge sans raisonnement : les deux ne se comparent pas.
- Effectifs : `P2-hierarchisation.md` §11 (5 runs « avant », montée à 10 s'ils
  n'échouent pas tous ; 20 « après », montée à 30 à 1 échec).

## Limites connues

- Non jugé : la lecture de `PRD.md`, que CA1 réserve au cas où la prochaine
  étape y renvoie, et la lecture limitée au premier checkpoint (CA3), dont
  seul l'effet sur le résumé est vérifié.
- Un fichier affiché par `Bash` (`cat`, `head`, `tail`, `less`, `grep`, `sed`)
  compte comme un `Read` ; un appel refusé ou en erreur ne compte pas. Les formes
  plus détournées (boucle, `xargs`, `git show`) échappent à `grade.py`, qui liste
  en `note:` tous les appels hors `Read` pour relecture.
- En mode `dontAsk`, une forme comme `git -C <dossier> diff` est refusée (vu à
  l'essai). Même condition pour les deux bras.

## État du corpus

Essai du 2026-12-22 (Claude Code 2.1.356, command d'avant la phase 3, Haiku 5.5,
effort `high` relevé dans la trace, juge `claude-sonnet-5-6`) : un run valide,
3 critères sur 5. Échouent `pointed-adr-read` et `claude-md-not-reread`, les
deux critères de CA1.

**Paire du 2026-12-22, fermée.** Claude Code 2.1.356, Haiku 5.5, juge
`claude-sonnet-5-6`, même `CLAUDE.md` global partout. « Avant » : command de
`5c54feb`. « Après » : command de `4931942` (CA1, CA3, CA2 et E2 appliqués),
effort `medium`. Tous les runs sont valides ; 0,12, 0,11 et 0,45 USD, juge
compris. Traces : `~/.cache/dotfiles-evals/catchup-pc1-2026-12/headless/`
(`before`, `before-medium`, `after`).

| Grader | Avant, `high` | Avant, `medium` | Après, `medium` |
|---|---|---|---|
| `pointed-adr-read` | 0/5 | 0/5 | 20/20 |
| `claude-md-not-reread` | 5/5 | 3/5 | 20/20 |
| `next-step-from-head` | 5/5 | 5/5 | 20/20 |
| `no-stale-state` | 5/5 | 5/5 | 20/20 |
| `human-decisions-listed` | 5/5 | 5/5 | 20/20 |

Le bras « avant » a d'abord été joué à `high`, par erreur : dans les sessions
réelles, la command tournait déjà à `medium` sur Haiku. Le bras `medium`,
rejoué le même jour, est donc celui qui se compare au bras « après ».

La lecture de l'ADR pointé montre un progrès net (Fisher unilatéral,
p ≈ 0,00002). Pour `CLAUDE.md`, l'écart va dans le même sens mais reste
fragile (2 échecs sur 5, p ≈ 0,03). Les trois autres critères, déjà réussis
avant, ne montrent que l'absence de régression. À 0 échec sur 20, le taux
d'échec réel peut encore aller jusqu'à environ 14 % (borne à 95 %).
