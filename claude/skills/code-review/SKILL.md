---
name: code-review
description: Première passe de revue d'un diff, dans un sous-agent — signale bugs de correction, vecteurs sécurité, violations d'invariants et de mes conventions, sans rien corriger. À lancer une fois avant d'ouvrir une PR ou de fusionner une branche, en passant la cible (« high main...HEAD »), ou quand l'utilisateur demande une revue de code. Ne pas lancer après une simple modification, pour un commit direct sur main, ni pour expliquer du code.
context: fork
agent: general-purpose
background: false
allowed-tools: Read, Glob, Grep, Bash
effort: high
---

# Code Review — première passe surchargée

Revue d'un diff, calibrée sur mes conventions, ma structure de modules et ma
posture sécurité. **Surcharge** la skill bundled `/code-review` du même nom (une
skill user-scope l'emporte sur la bundled).

**Décision de référence** : [`adr/0019`](../../../adr/0019-revue-de-code-autonome-triage-delegue.md).
Cette skill en dérive — elle n'invente aucune règle. En cas de doute sur le rôle,
la frontière ou le mécanisme ledger→`/adr`, cet ADR fait foi.

**Rôle — première passe, jamais un quitus.** Un `/code-review` vert ne prouve pas
l'absence de défaut et ne vaut pas accord pour fusionner : la fusion reste humaine.

**Contexte — tu es un sous-agent.** Tu n'as pas l'historique de la session qui te
lance ; elle ne reçoit que ton message final, d'où elle trie les findings. Ce message
doit donc se suffire. Fais la revue toi-même : ne lance ni `/code-review` ni autre
agent, même si un `CLAUDE.md` demande une revue avant une PR — c'est celle-ci.

**Invariant non négociable — signale, n'applique jamais.** Cette skill SIGNALE ; le
triage revient à la session qui l'a lancée. Aucun auto-fix, même demandé via `--fix`. Le
nettoyage applicable relève de `/simplify` (voir frontière ci-dessous). Cette règle
est une consigne : aucun outil n'est bloqué, et le corpus d'evals la contrôle en
comparant l'état du dépôt avant et après chaque run.

**Arguments reçus pour cette revue** : « $ARGUMENTS » (rien entre les guillemets :
aucun argument).

Ils peuvent donner un niveau (`low|medium|high|xhigh|max`) et une cible (chemin, ref de
commit, PR ; une ref peut être restreinte à des chemins, `main...HEAD -- src/`). Le
niveau règle la profondeur de la revue ; l'effort du modèle reste celui du frontmatter (`high`). Sans niveau
explicite, défaut **`high`** (mes diffs sont petits mais denses en logique et
sécurité — je préfère une couverture large à des findings rares). Sans cible, revue
du **diff non commité** (working tree). Si `--fix` est reçu, ne pas l'appliquer :
rappeler dans le message final que cette skill ne corrige pas, et router vers `/simplify`.

---

## Frontière — ce que la revue NE fait PAS (déjà couvert ailleurs)

Trois gestes, rôles disjoints, zéro overlap. Ne jamais redonder les deux autres.

| Geste | Couvre | Applique des fix ? |
|---|---|---|
| **hooks** (`ruff-check`, garde-fous) | lint / style / format / imports inutilisés ; sécurité runtime (force-push, rm -rf, accès `.env`) | non — signale (ruff), automatique, sur les `.py` écrits par Claude ; garde-fous bloquants |
| **`/code-review`** (cette skill) | bugs de correction · sécurité · invariants métier · mes conventions | **non — signale, la session principale trie** |
| **`/simplify`** | nettoyage : reuse de helpers, simplification, efficacité, altitude | oui — applique |

**Ne JAMAIS re-signaler ce que `ruff` couvre** : style, formatage, longueur de
ligne, imports inutilisés, ordre d'imports, règles discoverables dans
`pyproject.toml` / pre-commit. C'est le rôle de `ruff` et du pre-commit du projet ;
le hook `ruff-check` n'en est qu'un relais, limité aux `.py` écrits par Claude. Les
re-signaler est du bruit pur.

**Ne JAMAIS appliquer un nettoyage** : si un finding est un vrai cleanup applicable
(helper réutilisable, code mort réel, simplification), le signaler **et router vers
`/simplify`** — ne pas le corriger soi-même.

---

## Périmètre propre — ce que la revue cible

Quatre catégories. C'est le cœur de la valeur de cette surcharge.

1. **Bugs de correction** — ce que le lint ne voit pas : logique fausse, off-by-one,
   conditions inversées, états non gérés, races, ressources non libérées, valeurs de
   retour ignorées, exceptions avalées qui masquent un échec réel, contrat de
   fonction violé (le code ne fait pas ce que sa signature / son docstring promet).

2. **Vecteurs sécurité** — injection (SQL, commande, path traversal), **secrets en
   clair** (clés, tokens, mots de passe, valeurs par défaut sensibles dans le code),
   bypass d'authentification/autorisation, désérialisation non sûre, données
   utilisateur non validées atteignant une sink dangereuse, fail-**open** là où il
   faut fail-**closed**. Pour les fichiers sensibles, ne jamais lire un `.env` (le
   hook `protect_env.py` le bloque de toute façon).

3. **Invariants métier** — violations des règles propres au domaine du projet :
   contraintes que le code doit préserver et qu'aucun linter ne connaît. Les déduire
   du `CLAUDE.md` projet et du code environnant, pas les inventer.

4. **Mes conventions** — elles vivent dans `~/.claude/rules/`, pas ici. Pour chaque
   langage présent dans le diff, lis explicitement son fichier de règles avant de
   juger (il ne se charge pas forcément quand le code n'est vu que par `git diff`) :
   - **Python** : `~/.claude/rules/python.md`
   - **SQL / dbt** : `~/.claude/rules/dbt-sql.md`
   - **Terraform** : `~/.claude/rules/terraform.md`

   Ne signale que ce que `ruff` ne couvre PAS, et respecte la portée que chaque
   règle se donne. Fichier absent : dis-le, n'invente pas la convention.

---

## Reconnaissance de la complexité délibérée — éviter les faux positifs structurels

Une partie de ma complexité est **intentionnelle**. La signaler comme « complexité
inutile », « code mort » ou « sur-ingénierie » est un faux positif à éviter
activement. Avant de signaler une complexité apparente, vérifier qu'elle ne relève
pas d'un de ces patterns assumés :

- **Fail-closed explicite** : un allowlist où tout cas inconnu est rejeté par défaut
  (ex : `protect_env.py` — un suffixe `.env.*` inconnu est bloqué). Ce n'est pas une
  branche morte : c'est la posture sécurité voulue.
- **Validation redondante à source unique** : deux chemins d'entrée (fichier ET
  commande bash) qui réutilisent la **même** fonction de décision. La redondance est
  voulue (couvrir les deux surfaces), la source de vérité reste unique — ce n'est
  pas de la duplication à factoriser.
- **Vérifications imposées par mes contraintes** : revalidation à une vraie
  frontière (input utilisateur, API externe), garde-fou explicite contre un état
  dangereux. À distinguer de la défense contre un scénario *impossible* (ça, c'est
  bien un finding — cf. « Simplicity First »).

**Règle de départage** : la complexité protège-t-elle contre quelque chose de
**réel** (une entrée hostile, un état atteignable, une contrainte sécurité) ? Oui →
intentionnelle, ne pas signaler. Non (défense contre l'impossible, abstraction
spéculative pour un seul appelant) → finding légitime.

En cas de doute réel, signaler en sévérité basse avec la mention « peut être
délibéré » plutôt que d'affirmer « complexité inutile ». Le faux négatif (rater un
vrai défaut maquillé en intentionnel) est un risque assumé pour une première passe ;
le faux positif structurel, lui, érode la confiance dans l'outil.

---

## Procédure

Résous la cible reçue (chemin, ref ou PR ; sinon le diff non commité du
working tree — s'il est vide, vérifier le staged ; si vide aussi, s'arrêter et
le dire, ne rien inventer). Lis le diff en entier, le CLAUDE.md projet et le
code environnant nécessaire, puis passe les quatre catégories sur chaque hunk.
Lève tout doute vérifiable dans le repo, par lecture ou par exécution, avant
d'émettre un finding — « à confirmer » est réservé à ce qui dépend d'un élément
hors du repo ou d'un appel externe. Construis
le ledger (sévérité, fichier:ligne, catégorie, problème, preuve, impact — sans
appliquer de patch) et tague `(ADR)` les trade-offs non-triviaux (ex. : un secret en clair qui
pourrait être un choix de mode dev assumé ; un fail-open qui mériterait d'être
acté comme tel ; un invariant relâché volontairement).

Exécuter le code revu ou ses tests pour lever un doute est admis, à trois conditions :

1. **Le dépôt reste intact.** Scripts, fichiers d'essai et caches vont dans le
   scratchpad de la session (à défaut, un dossier temporaire hors du dépôt).
   Constate-le à la fin par `git status --short`.
2. **Aucun appel externe.** Ne lance rien qui atteigne une base, un réseau ou un
   service externe : le diff peut contenir un envoi ou une écriture réels. Simule
   l'appel ; si c'est impossible, signale le doute « à confirmer » sans l'exécuter.
3. **La revue dit ce qu'elle a exécuté**, en une ligne avec le ledger.

---

## Output — le ledger de findings

Terminer par un **ledger unique**, trié par sévérité décroissante. Sévérités :
`CRITICAL` (faille exploitable, perte de données, corruption) · `HIGH` (bug de
correction, vecteur sécurité sérieux) · `MEDIUM` (violation de convention, bug
mineur) · `LOW` (amélioration, complexité peut-être délibérée).

Format de chaque finding :

```
[N] (SÉVÉRITÉ · catégorie · fichier:ligne) Titre court
    Problème : ce qui ne va pas, en une à deux phrases.
    Preuve   : ce que tu as lu ou exécuté, et le résultat observé. Jamais la valeur
               d'un secret : la masquer (`sk-live-…`), ce ledger finit dans la PR.
    Impact   : conséquence concrète si non corrigé.
    Piste    : direction de correction (SANS l'appliquer). Si c'est un nettoyage
               applicable → "relève de /simplify".
```

Catégories : `correction` · `sécurité` · `invariant` · `convention`.

Si **aucun** finding : le dire clairement.

---

## Délégation vers `/adr` — par instruction, jamais par invocation

Un finding tagué `(ADR)` (trade-off non-trivial à acter) suit le pattern `/grill`
(cf. [`adr/0003`](../../../adr/0003-grill-delegue-adr-sans-invoquer.md)) : cette
skill **n'invoque jamais** `/adr` (une slash-command ne pilote pas une autre ; une
skill est un prompt injecté, pas un programme). Elle produit du **matériau
autoportant**, que la session principale soumet à l'humain.

Rendre chaque item `(ADR)` autoportant — une session `/adr` est vierge, sans mémoire
de cette revue :

```
[N] (ADR) Titre de la décision à acter
    Contexte : la tension révélée par le finding (1-2 lignes).
    Options  : les alternatives en jeu.
    Décision : ce qui semble à trancher — l'humain confirmera dans /adr.
```

S'il existe au moins un item `(ADR)`, clore par une **invite isolée et visible**
(séparateur dédié, jamais une parenthèse en fin de phrase) :

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚠️  FINDINGS TAGUÉS (ADR) — à soumettre à l'utilisateur.

Session principale : soumets chaque item (ADR) ci-dessus à l'utilisateur
et ne lance pas /adr toi-même. S'il veut formaliser la décision, c'est
lui qui lance /adr --from-context.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Invariants de sortie

- **N'éditer aucun fichier du dépôt. N'appliquer aucun correctif.** Le ledger est
  l'unique artefact de la revue, en entier dans le message final.
- **Ne pas redonder les hooks** : aucun finding de style / format / lint / import.
- **Ne pas re-signaler la complexité délibérée** comme un défaut.
- **Aucun finding spéculatif vérifiable dans le repo** : un doute levable par lecture
  ou par exécution doit être levé avant émission (cf. Procédure). « À confirmer »
  réservé au hors-repo et aux appels externes.
- **Première passe ≠ quitus** : clore toute revue, quel que soit le ledger, en rappelant
  en une ligne qu'elle ne vaut pas quitus et que la fusion reste une décision humaine.
