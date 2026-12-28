---
description: Sauvegarde un checkpoint d'avancement dans progress.md (human-in-the-loop)
allowed-tools: Read, Write, Edit, Bash(git status:*), Bash(git diff:*), Bash(git branch:*), Bash(date:*)
effort: medium
---

## État Git actuel
- Branche : !`git branch --show-current`
- Status : !`git status --short`
- Diff vs main : !`git diff --stat main 2>/dev/null || echo "Pas de branche main"`

## Session
Date : !`date '+%F %H:%M'`
ID : ${CLAUDE_SESSION_ID}

## Ta tâche

1. Lis `progress.md` s'il existe
2. Lis `PRD.md` s'il existe (pour détecter les écarts)
3. Analyse le contexte de travail courant (cette conversation)
4. Produis une mise à jour de progress.md avec ces sections :
```
## Dernière mise à jour
Date : [YYYY-MM-DD HH:MM]
Session : [CLAUDE_SESSION_ID]

## Tâches complétées
- [liste]

## En cours
- [tâche actuelle + état]

## Prochaines étapes
- [liste ordonnée]

## Écarts vs PRD
- [si divergence identifiée, sinon "Aucun"]

## Décisions prises
- [pointeurs vers les ADRs de session (« décision → adr/NNNN ») — jamais la décision in extenso, l'ADR est la source ; choix de portée session : notés directement ; track léger (sans ADR) : la décision s'écrit ici]

## Blocages
- [si existants, sinon "Aucun"]
```

5. **Montre-moi la mise à jour AVANT d'écrire**, suivie d'une ligne « Commit : `docs(progress): …` sur `[branche]` » — attends ma confirmation explicite. Elle vaut pour l'écriture et pour ce commit, sauf si je dis le contraire
6. Écris dans `progress.md` (crée le fichier s'il n'existe pas)
7. Commite aussitôt, sans redemander, en nommant les fichiers pour laisser de côté tout ce qui est déjà indexé : `git commit -m "…" -- progress.md`, plus `tasks/progress-archive.md` s'il a changé (`git add` d'abord un fichier que git ne suit pas encore). Ne pousse que si je le demande. Sans dépôt git, ou si `progress.md` est ignoré par git : écris sans commiter, et dis-le à l'étape 5 à la place de la ligne « Commit »

Ne supprime pas l'historique existant — ajoute en tête du fichier, puis tiens la
**fenêtre glissante** : `progress.md` ne garde que 3 checkpoints (le courant et
deux `## Checkpoint précédent`). Déplace tout ce qui dépasse, tel quel, en tête
de `tasks/progress-archive.md` (sous son en-tête, du plus récent au plus
ancien ; crée le fichier avec cet en-tête s'il n'existe pas). Jamais de
résumé ni de réécriture — on coupe, on ne condense pas.

Corollaire : le checkpoint de tête doit se suffire. Un item reconduit se
**réécrit en entier** ou **pointe vers un fichier durable** (`tasks/*.md`,
mémoire, plan) — jamais « inchangé » par référence à un checkpoint antérieur,
qui sortira de la fenêtre. Les items dormants ou event-driven vivent dans
`tasks/insights-actions.md` (« Ordre du jour reconduit »), pas ici.