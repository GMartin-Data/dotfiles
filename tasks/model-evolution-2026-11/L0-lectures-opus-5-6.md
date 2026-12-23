# Lectures complémentaires — Opus 5.6

> Lu le 2026-12-22, à la demande de Greg, après le relevé du §7 de
> `P2-hierarchisation.md` (l'alias `opus` sert Opus 5.6 depuis le
> 2026-12-21). Complète `L0-lectures.md`, qui vise Opus 5.5 et Fable 5.2,
> sans le modifier. **Aucun verdict ici** : ce fichier dit ce que les pages
> affirment et quels verdicts de la phase 1 elles touchent.

## 1. Sources

| Page | URL | Lue |
|---|---|---|
| Claude Opus 5.6 (vue d'ensemble) | platform.claude.com/docs/en/models/opus-5-6/overview | en entier |
| Claude Opus 5.5 (vue d'ensemble) | platform.claude.com/docs/en/models/opus-5-5/overview | en entier |
| What's new in Claude Opus 5.6 | platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6 | en entier |
| Prompting Claude Opus 5.6 | platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6 | en entier |
| Guide de migration vers Opus 5.6 | …/models/opus-5-6/migration-guide | sections applicables au départ d'Opus 5.5 (§6) ; les sections propres aux autres modèles de départ ne sont pas lues |

Les pages liées (effort, compaction, catégories de refus, blocs de
réflexion conservés) n'ont pas été ouvertes.

## 2. Portée déclarée par les pages

- La page « Prompting » dit que ses textes sont faits pour les
  applications qui appellent l'API directement, et que Claude Code
  construit ses propres requêtes et prompts : « you don't need to add this
  page's prompts to Claude Code itself ».
- Elle dit aussi : « Keep the prompts you run on Claude Opus 5.5, and
  change them only where you see a behavior that this guide describes. »

Conséquence pour l'audit : aucun des textes à coller de la page n'est une
candidate pour `claude/CLAUDE.md`. La seconde phrase rejoint la règle de
`plan.md` §4 (un ajout se justifie par un comportement observé) : les
verdicts rendus pour Opus 5.5 tiennent par défaut.

## 3. Ce qui touche un verdict de la phase 1

| # | Ce que disent les pages | Verdict ou item touché |
|---|---|---|
| O1 | **Effort** : mêmes cinq niveaux que sur 5.5, mais un niveau ne donne pas la même quantité de réflexion ; partir de `medium`, le défaut, et essayer plusieurs niveaux, `low` compris | eff:R4 (Opus à `high` par défaut, « preuve documentaire, révisable » : la preuve valait pour 5.5) ; les `effort` écrits par E2, E3, E8 ; `effort: high` de `code-review` (E9) et de l'agent `dbt` |
| O2 | **Changement de modèle** : les blocs de réflexion d'Opus 5.6 ne passent pas aux autres modèles ; l'API les retire. Opus 5.6 lit ceux de Fable 5.2 et de Sonnet 5.6 | E1 et le retrait des épinglages (E3 à E7) : un argument de plus, à côté du coût en cache (`L1-epinglages.md` §3 ter) ; fiche `user_model_tier_strategy` (ME3, « le piège de `/model` ») |
| O3 | **Plans** : en codage agentique, le modèle peut appeler des outils avant de dire ce qu'il compte faire | règle « state a one-line plan and wait » de `claude/CLAUDE.md` ; L2:C2 et L2:C3 ; revue du mode auto du 2027-01-26 (étapes enchaînées sans validation) |
| O4 | **Prudence** : le modèle peut s'arrêter sur un effet de bord mineur, ou traiter l'avertissement d'un autre agent comme une règle et laisser le travail inachevé | revue du mode auto (arrêts jugés inutiles) ; DB4 et le run de contrôle de l'agent `dbt` (démarrage sans demande de feu vert) |
| O5 | **Recherche** : avec des outils de recherche ou de lecture, le modèle peut lire plus que sur 5.5, parfois plus que nécessaire | agent `tech-watch`, épinglé `opus` : l'estimation de 55 à 65 USD de TWX vient de runs sur 5.5. Le run d'essai du 2026-12-22 ne montre aucune consommation sur 5.6 : quel modèle sert l'agent n'est pas établi |
| O6 | **Écriture** : plus concise que sur 5.5 ; rarement trop sèche pour un travail détaillé | evals de sortie (PRD, PLAN, CLAUDE.md de projet) ; rapport final de l'agent `dbt` (DB2) ; ledger de `code-review` |
| O7 | **Refus `reasoning_extraction`** : un prompt qui demande au modèle d'écrire son raisonnement dans la réponse peut être refusé | à contrôler : aucune surface (commands, skills, agents, rubriques des correcteurs) n'a été relue sous cet angle |
| O8 | **Calculs** : à `low` ou `medium`, une réponse réduite à un nombre est parfois fausse | surfaces à `effort: medium` ; règle « quote its result » (L2:C9) |
| O9 | **Compaction** : résumés plus longs que sur 5.5 | `autoCompactWindow` du `settings.json` non commité (hors audit) ; non instruit |

## 4. Sans effet relevé sur la configuration

Changements de l'API qui ne passent pas par les fichiers de `claude/` :
rétention de 30 jours, édition des tours antérieurs, sorties structurées,
mots-clés de schéma, computer use sur Bedrock, mode rapide, sortie étendue
des lots. Noms de serveurs MCP : la contrainte porte sur le connecteur MCP
de l'API ; `dbt-enveloppe` et `tech-watch` ne contiennent que des lettres
et des tirets. Refus `frontier_llm` : la page dit que le codage agentique
ne devrait pas être touché.

## 5. Non établi

- L'effort par défaut d'Opus 5.6 **dans Claude Code** : les pages donnent
  celui de l'API (`medium`).
- Ce que devient l'alias `sonnet` : la vue d'ensemble liste un Sonnet 5.6.
  Sont concernés le juge des corpus (`--judge-model sonnet`), le
  correcteur « Sonnet isolé » et les épinglages `model: sonnet` encore en
  place. Le run d'essai de la skill `claude-md` dira quel modèle tourne.
- Tout comportement d'Opus 5.6 sur les surfaces de ce dépôt : rien n'a été
  mesuré, hors le premier tour de trois runs d'essai.

## 6. Guide de migration, départ d'Opus 5.5 (lu le 2026-12-22)

**Portée déclarée** : le guide couvre le code qui appelle la Messages
API. Il ne dit rien de Claude Code.

Ce qu'il confirme ou ajoute pour l'audit :

| # | Ce que dit le guide | Portée pour l'audit |
|---|---|---|
| G1 | « Claude Opus 5.6 has the same prices as Claude Opus 5.5, and your settings for thinking and tool choice carry over. » | confirme l'absence d'avantage tarifaire au prix de liste |
| G2 | `claude-opus-5-6` est un identifiant fixe, sans suffixe de date ni alias séparé (côté API) | conséquence 3 du §7 de `P2-hierarchisation.md` (alias `opus` ou identifiant) ; l'alias `opus` de Claude Code n'est pas décrit ici |
| G3 | Changement de modèle : vers 5.6, le raisonnement est repris depuis Opus 5.5, Sonnet 5.6, Haiku 5.5, Fable 5.2 ; depuis 5.6, il ne passe à aucun autre modèle, « even in a rollback or a refusal fallback » ; au retour sur 5.6, le modèle relit ses propres blocs | précise O2 : une bascule Opus 5.6 vers Fable 5.2 en cours de session perd le raisonnement, la bascule inverse le garde |
| G4 | La baisse de l'effort par défaut de `high` à `medium` concerne les départs d'Opus 5 et antérieurs, pas d'Opus 5.5 (déjà à `medium`) | précise O1 : la recommandation reste « tester plusieurs niveaux en partant de `medium` » |
| G5 | Mode rapide : sur l'API Claude, il n'est pas offert pour Opus 5.6 ; le guide dit de garder Opus 5.5 ou de passer en vitesse standard | effet sur `/fast` dans Claude Code : non établi |
| G6 | Les conversations doivent rester en ajout seul ; un changement de la liste d'outils d'un serveur MCP peut faire échouer le contrôle. Pour un produit qui gère l'historique, le guide renvoie à une page non lue | effet dans Claude Code : non établi |
| G7 | Limites de débit de l'API partagées avec Opus 5.5, plus une limite de montée en charge propre : « move heavy traffic gradually » | à rapprocher des rejeux de la phase 3 ; ce que cela vaut sous abonnement n'est pas établi |
| G8 | Changements recommandés : tester plusieurs niveaux d'effort ; revoir les prompts sur trois comportements (écriture plus concise, lecture plus large en recherche, outils appelés avant l'annonce du plan) | recoupe O1, O3, O5, O6 ; rien de neuf |

Sans effet relevé sur les fichiers de `claude/` : sorties structurées et
mots-clés de schéma, computer use, sortie étendue des lots, résumés de
réflexion, comptes multiples, édition de contexte.
