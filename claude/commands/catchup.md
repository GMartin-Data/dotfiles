---
description: Reconstruit le contexte de travail après /clear ou reprise de session
allowed-tools: Read, Bash(git status:*), Bash(git diff:*), Bash(git branch:*), Bash(git log:*)
model: haiku
effort: medium
---

## État Git
- Branche : !`git branch --show-current`
- Status : !`git status --short`
- Diff vs main : !`git diff --stat main 2>/dev/null || echo "Pas de branche main"`
- Derniers commits : !`git log --oneline -5 2>/dev/null || echo "Pas d'historique"`

## Artefacts projet
Lis, s'ils existent :
1. `progress.md` (source de vérité sur l'avancement) : seul son premier checkpoint fait foi, jusqu'au premier « Checkpoint précédent » ; ne lis les suivants que s'il y renvoie
2. Les ADR que ce premier checkpoint pointe dans « Décisions prises » (`adr/NNNN-*.md`)
3. `PRD.md` et `PLAN.md`, seulement si la prochaine étape y renvoie

## Ta tâche
Produis un résumé structuré en 3 parties :
1. **État actuel** — où en est le travail (branche, fichiers modifiés, dernière action)
2. **Prochaine étape** — la tâche immédiate à reprendre
3. **Décisions en suspens** — ce qui attend une décision de l'humain, tiré des « Blocages », des « Écarts vs PRD » et des prochaines étapes marquées comme à trancher

Sois concis. Pas de reformulation du PRD ou du CLAUDE.md — juste l'état et la direction.