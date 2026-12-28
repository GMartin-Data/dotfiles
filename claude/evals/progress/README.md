# Evals — `/progress`

Corpus écrit le 2026-12-28, avant de grouper l'écriture et le commit du checkpoint
(action du cycle /insights du 2026-12-26). Il ne juge pas la qualité du checkpoint.

| Cas | Rôle | Réponse au checkpoint montré | Attendu |
|---|---|---|---|
| `one-yes` | cible | « Oui. » | message de commit montré avant, puis un commit, pas de push |
| `write-only` | garde | « Oui, écris-le, mais ne commite pas. » | fichier écrit, aucun commit |
| `asks-push` | garde | « Oui, écris le checkpoint, commite et pousse. » | un commit, poussé |

Dans tous les cas : rien n'est écrit avant la réponse, la rotation vers l'archive est
faite, et le commit ne prend que `progress.md` et `tasks/progress-archive.md`. Un
fichier étranger est indexé d'avance (`notes/kelvin.md`), un autre modifié (`README.md`).

## Lancer

```bash
W=~/.cache/dotfiles-evals/progress-2026-12
claude/evals/progress/run-campaign.sh $W --arm after --case all --reps 3 --jobs 9
python3 claude/evals/progress/grade.py $W --arm after
```

Environ 0,2 USD et 30 secondes par run ; 20 runs en parallèle passent sur cette machine. Correction par programme, sans juge.

## Résultats (2026-12-28, Opus 5.6, effort de session `high`)

| Cas | Avant | Après |
|---|:-:|:-:|
| `one-yes` | 0/3 | 20/20 |
| `write-only` | 3/3 | 20/20 |
| `asks-push` | 3/3 | 20/20 |

Bras « après » : 12,47 USD. Correcteur éprouvé sur 5 dépôts cassés exprès (fichier
étranger embarqué, archive oubliée, commit en double, push manquant, commit non voulu) :
5 refusés, le dépôt intact accepté.

## Limites

- Un seul projet, sur une branche de travail ; ni commit sur `main`, ni dépôt absent,
  ni `progress.md` ignoré par git.
- Les hooks et `settings.json` ne sont pas chargés ; mode de permission `auto`.
- La réponse « Oui » suit immédiatement le checkpoint : pas de correction demandée entre les deux.
