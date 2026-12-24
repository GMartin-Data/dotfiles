# ADR-0019 : Revue de code autonome, l'humain sollicité sur les seuls arbitrages

Status: Accepted
Date: 2026-12-24
Accepted: 2026-12-24 — porte franchie : `claude/evals/code-review/README.md`, résultats
  du 2026-12-24 (revue lancée quand il faut, version maison, règles lues, corpus tenu)
Supersedes: ADR-0010

## Contexte

L'[ADR-0010](0010-surcharge-code-review-user-scope.md) a surchargé `/code-review` et
posé deux règles : l'humain lance la revue et tranche chaque finding. Deux faits les
remettent en cause.

- **L'objectif a changé.** L'humain passe de « in the loop » à « near the loop » : il
  est sollicité sur les actions destructrices et les vrais arbitrages, pas à chaque
  étape. Sur la PR #9, 9 findings lui ont été soumis un par un ; le checkpoint ne lui
  attribue que deux arbitrages.
- **Le verrou se contourne sans bruit.** `disable-model-invocation: true` n'empêche pas
  Claude de lancer une revue : le 2026-12-23, il a obtenu la version intégrée sans le
  signaler. Au banc, elle n'affiche aucune des deux violations de conventions
  plantées (0 run sur 20, contre 10 sur 10 pour la skill maison).

Contrainte : une session juge mal le code qu'elle vient d'écrire. Le `/clear` tapé
avant la revue y répondait ; une revue lancée par l'agent n'en bénéficie plus.

## Options considérées

- **Option A — Statu quo** : lancement et triage humains. Contrôle maximal, contraire à
  l'objectif, et la substitution silencieuse demeure.
- **Option B — Lancement autonome, triage humain** : corrige la substitution, mais
  l'humain reste sollicité à chaque finding ; c'est le triage qui coûte.
- **Option C — Lancement autonome, triage délégué avec escalade (retenue)** : l'humain
  ne voit que les arbitrages. Risque : un défaut sérieux écarté à tort par l'agent.
- **Option D — Version intégrée de Claude Code** : rien à maintenir, mais les
  conventions de `claude/rules/` lui échappent.

## Décision

Option C.

**Lancement.** Claude lance `/code-review` une fois avant d'ouvrir une PR ou de
fusionner une branche, sur le diff de la branche. Les commits directs sur `main` ne
sont pas concernés. L'humain peut toujours la lancer.

**Isolation.** La skill tourne dans un sous-agent (`context: fork`), sans l'historique
de la session. Elle signale sans corriger, joint à chaque finding la preuve qui le
fonde, et ne lance pas d'autre revue.

**Triage, par la session principale.**

| Finding | Traitement |
|---|---|
| Un test échoue avant la correction et passe après, sans changement de comportement voulu | Claude corrige seul |
| Choix de design, item `(ADR)`, action destructrice, changement de comportement voulu, `HIGH` ou `CRITICAL` à écarter ou à corriger sans test, tout changement des garde-fous (hooks, permissions, règles de revue) | Claude sollicite l'humain |
| Le reste : `MEDIUM` et `LOW`, sans changement de comportement voulu | Claude corrige ou écarte |

Un finding qui relève de plusieurs lignes suit la plus stricte : l'escalade l'emporte.
La PR consigne tous les findings, avec le motif de chaque mise à l'écart et sans valeur
secrète. **La fusion
reste humaine.**

**Contexte.** Deux garde-fous :

- au-delà d'environ 10 000 lignes modifiées hors documents de travail, la revue est
  découpée par zone, un sous-agent par zone ;
- si la session principale est déjà chargée (seuil de travail : 40 % de la fenêtre),
  Claude enregistre le rapport dans un fichier et propose `/progress`, `/clear`,
  `/catchup` avant le triage.

**Repris de l'ADR-0010** : la surcharge user-scope, l'effort `high`, la frontière avec
les hooks et `/simplify`, la reconnaissance de la complexité délibérée, le ledger, et
la délégation vers `/adr` par instruction
([ADR-0003](0003-grill-delegue-adr-sans-invoquer.md)).

## Conséquences

- Moins de sollicitations, et la revue maison s'exécute quel que soit celui qui la lance.
- Trade-off accepté : l'agent trie les critiques de son propre code. La trace dans la PR
  et l'escalade des `HIGH` et `CRITICAL` écartés limitent ce risque, sans l'annuler.
- L'autonomie sur les défauts graves repose sur les tests : sans test, un `HIGH` ou un
  `CRITICAL` remonte à l'humain. Les `MEDIUM` et `LOW` peuvent être corrigés sans test.
- Exception à la règle « Test-first » du `CLAUDE.md` global : pendant le triage, l'humain
  ne valide pas le test avant la correction.
- `Bash` reste pré-approuvé dans une skill que Claude lance désormais seul : la revue
  exécute des tests. Les hooks et les règles `deny` restent la protection.
- Le découpage par zone fait perdre une partie de la vue d'ensemble. Le seuil vient d'un
  seul cas, la PR #9 : 10 137 lignes ajoutées hors documents de travail, pic à 29 % de la
  fenêtre pour la skill maison et 38 % pour la version intégrée.
- **Porte d'acceptation**, avant la fusion de la branche : version maison chargée quand
  Claude lance la revue, règles lues dans le sous-agent, ni lancement intempestif ni
  revue en boucle, corpus sans régression.
- **Essai sur trois PR** : l'humain relit les findings écartés. Un défaut sérieux écarté
  à tort, et le triage lui revient, par un nouvel ADR.
