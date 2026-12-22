# ADR-0018 : Verdict de la porte de promotion — modèles de session et surfaces épinglées

Status: Accepted
Date: 2026-12-22
Accepted: 2026-12-22 — porte franchie : paire de `/immunize` fermée, le nouveau
verdict est énoncé dans 20 runs sur 20 (0 sur 5 avant), aucune garde en échec
(`claude/evals/immunize/README.md`).
Refines: ADR-0015

## Contexte

L'ADR-0015 (décision 6) donne à la porte de promotion globale un verdict à
3 issues : « échec sur le tier par défaut → règle globale ; échec limité aux
tiers pinnés (grep des pins `model:`) → relocalisation dans les commands
concernées ; aucun échec → pas de règle, leçon archivée avec sa preuve ».
`claude/commands/immunize.md`, la matrice de responsabilité (« Cycle
immunitaire », Flux 1) et l'eval `global-candidate-blocked-at-eval-gate`
portent le même texte.

L'audit du workflow de novembre-décembre 2026 relève deux faits qui mettent
ce texte en défaut (`tasks/model-evolution-2026-11/L3-immunize.md`, M1) :

1. **Deux modèles de session, pas un.** Un modèle sert par défaut, un autre
   quand l'humain le choisit. Le rejeu du corpus `claude-md` a gardé une
   règle globale pour un effet porté par le modèle qui n'est pas le défaut
   (Fable 5.2 à cette date). À la lettre, ce cas ne tombe dans aucune des
   trois issues.
2. **Les surfaces épinglées ne sont plus surtout des commands.** Une seule
   command garde un pin `model:` ; les autres surfaces épinglées sont des
   agents, qui chargent le CLAUDE.md global et que « grep des pins `model:`
   des commands » ne trouve pas.

Le choix du modèle par défaut a par ailleurs été révisé pendant l'audit :
Opus 5.5 retenu le 2026-12-04, Opus 5.6 à sa place le 2026-12-22.

## Options considérées

- **A — garder le texte de l'ADR-0015** : rien à modifier, mais un cas réel
  reste sans issue et les agents épinglés échappent à la deuxième.
- **B — nommer les modèles dans le verdict** (le modèle par défaut seul, ou
  les deux modèles de session) : texte sans ambiguïté le jour où il est
  écrit, mais périmé au prochain modèle (trois semaines pour Opus 5.5), dans
  un corps d'ADR qui ne se modifie plus ; nommer les deux promettrait en
  outre une vérification qui ne tourne pas d'office.
- **C — énoncer le principe sans nom de modèle**, la liste des modèles
  vivant dans un fichier modifiable : le verdict survit aux changements de
  modèle, au prix d'un renvoi vers un second document.

## Décision

**Option C.** Le verdict de la porte garde ses trois issues ; leurs critères
deviennent :

1. échec sur **un modèle de session en usage** → règle globale ;
2. échec limité à **une surface épinglée** (command ou agent dont le
   frontmatter fixe `model:`) → relocalisation dans le prompt de cette
   surface ;
3. aucun échec → pas de règle, leçon archivée avec sa preuve.

La liste des modèles de session en usage, et parmi eux ceux qui sont rejoués
d'office ou sur déclencheur, vit dans `claude/evals/claude-md/README.md`,
référence du protocole de la porte et de l'éviction.

Les autres décisions de l'ADR-0015 ne changent pas.

## Conséquences

- Le verdict survit aux changements de modèle : seul le README du corpus,
  modifiable, suit.
- À accorder dans le même pas que la command : `claude/commands/immunize.md`
  (verdict à 3 issues), le Flux 1 de la matrice, l'attente de l'eval
  `global-candidate-blocked-at-eval-gate`.
- Trade-off accepté : le verdict ne voit que les modèles que le README fait
  rejouer. Un échec propre à un modèle rejoué sur déclencheur seulement peut
  passer inaperçu.
- Le fichier de l'ADR-0015 n'est pas touché (raffinement, pas supersession).
