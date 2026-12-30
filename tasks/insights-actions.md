# Insights Actions

Fiches d'action du cycle /insights (protocole v3) : une fiche par action
engagée — problème observé, action, critère de succès vérifiable, date de
revue. Propriété du cycle /insights ; une fiche se clôt au verdict de sa date
de revue. Relocalisées depuis `tasks/lessons-inbox.md` le 2026-07-30
([`adr/0015`](../adr/0015-cycle-immunitaire-refonte-post-p1.md) : inbox
mono-population).

---

## [INSIGHTS 2026-06-26] [VALIDÉ] response-style-token-budget

- **Problème observé** : ≥8 sessions sur 22 analysées totalement perdues sur des erreurs API « 500 output token maximum » (friction n°1 du rapport /insights du 2026-06-28).
- **Action engagée** : ajout d'une section `## Response Style` au CLAUDE.md global (résumé 3 bullets avant développement, increments courts, artefacts longs en fichiers).
- **Critère de succès vérifiable** : au prochain /insights (≈2026-07-26), part des sessions wipe sur token-limit nettement inférieure à 8/22 (idéalement 0–2).
- **Date de revue** : 2026-07-26
- **Verdict (2026-07-26)** : ✅ atteint — rapport du 2026-07-26 : 1 seule session perdue sur token-limit sur 28 analysées (vs 8/22), alors que la fenêtre couvre encore la période pré-fix.

---

## [INSIGHTS 2026-07-26] [VALIDÉ] scope-discipline

- **Problème observé** : friction n°1 du rapport 2026-07-26 — au moins 6 interruptions utilisateur pendant la reconnaissance initiale (sweeps Bash parallèles, sur-exploration), dont 1 session `not_achieved`.
- **Action engagée** : ajout d'une section `## Scope Discipline` au CLAUDE.md global — sur session de reprise, lire les fichiers de contexte au lieu d'explorer ; toute recon multi-fichiers passe par un plan d'une ligne validé.
- **Critère de succès vérifiable** : au prochain /insights (≈2026-08-26), zéro interruption utilisateur pendant une phase de reconnaissance sur la fenêtre analysée.
- **Date de revue** : 2026-08-26
- **Verdict (2026-09-02, revue tardive — cycle exécuté le 02/09)** : ✅ atteint — rapport du 2026-09-02 (fenêtre 2026-07-31 → 2026-09-02, 26 sessions) : zéro interruption en phase de reconnaissance. Les interruptions relevées par le rapport sont du « explain before code » en session pédagogique — autre phase, hors périmètre du critère.

---

## [INSIGHTS 2026-08-26] [VALIDÉ] explain-before-artifact

- **Problème observé** : friction n°1 du rapport du 2026-09-02 (cycle 2026-08-26 exécuté en retard) — au moins 3 interruptions mid-tool-call pour exiger l'explication pédagogique avant que Claude n'écrive un lab/une leçon.
- **Action engagée** : encoder le contrat « expliquer concept et conception avant d'écrire tout artefact pédagogique, attendre le go » dans les skills existantes (dotfiles) — section « Explain Before Artifact » médium-agnostique dans teach, anti-pattern code-spécifique dans dp-coach ; coach-pedagogique constaté déjà couvert (Step 2 + règle absolue), non modifié ; jamais en CLAUDE.md global (mode livraison préservé).
- **Critère de succès vérifiable** : au prochain /insights (≈2026-09-26), zéro interruption utilisateur pour exiger l'explication avant une écriture de fichier en session pédagogique sur la fenêtre analysée.
- **Date de revue** : 2026-09-26
- **Verdict (2026-09-26)** : ✅ atteint — rapport du 2026-09-26 (fenêtre 2026-08-07 → 2026-09-25, 39 sessions) : zéro interruption « expliquer avant d'écrire » sur les 15 sessions pédagogiques postérieures au fix du 02/09 ; les 2 occurrences de la fenêtre (`fc07542c` 06/08, `2e6a0487` 07/08) sont antérieures au fix. La catégorie a disparu des frictions du rapport.

---

## [INSIGHTS 2026-09-26] [VALIDÉ] check-before-delivery

- **Problème observé** : friction n°1 du rapport du 2026-09-26 en session pédagogique — 7 des 15 sessions `/teach` postérieures au fix du 02/09 ont un défaut de leçon attrapé par l'utilisateur en cours d'exercice ; 4 relèvent du contenu livré (comptes faux, terme non défini, warm-up mensonger, étape dépendant d'une étape ultérieure : `9a79e366`, `8d920214`, `19e58bbd`, `be6e19a6`).
- **Action engagée** : section « Check Before Delivery » dans `teach/SKILL.md` — relecture par checklist (ordre des dépendances, comptes, termes vs glossaire, promesses) après écriture et avant ouverture, sans exécution des commandes, avec une ligne de rapport visible `Checked: …` ; note de provenance amendée (sections de discipline de livraison distinguées des déviations de conception en ADR). Hors périmètre, explicitement : calibration des diagnostics (`8b7a0786`, `01c38a64`) et sorties de sous-agents non vérifiées (`6bb0255b`).
- **Critère de succès vérifiable** : au prochain /insights (≈2026-10-26), zéro session `/teach` de la fenêtre où l'utilisateur corrige lui-même un compte, un terme ou une dépendance d'étape dans une leçon livrée ; contrôle de non-vacuité : la ligne `Checked:` est présente dans les transcripts des leçons livrées et aucun `0 corrections` n'est contredit par une correction utilisateur sur la même leçon.
- **Date de revue** : 2026-10-26
- **Verdict (2026-10-26)** : ✅ atteint, **n = 1** — rapport du 2026-10-26 (fenêtre 2026-09-25 → 2026-10-26, 48 sessions) : une seule session `/teach` postérieure au fix (`2c16815c`, Go leçon 0001, 21/10), zéro correction utilisateur ; ligne `Checked: 9 steps, 11 terms — 4 corrections` présente et non contredite (trois termes glosés, référence de date remplacée, commande d'export Anki ajoutée, hash rendu générique). Réserve : la leçon n'avait pas encore été exercée (début fixé au 26/10) ; les autres sessions `/teach` des facets (3 → 20/09) sont antérieures au fix. **Reversement de la leçon « forme > prohibition » par `/immunize` reporté au cycle du 2026-11-26**, après deux ou trois leçons Go passées.
- **Observation (2026-11-29, verdict non rouvert)** : aucune leçon Go dans la fenêtre du 28/10 → 29/11. Une leçon PostgreSQL 0001 (`e6a1bfd7`, 09/11) porte `Checked: 8 steps, 20 terms — 12 corrections`, et deux défauts atteignent quand même l'utilisateur : sortie attendue de `\conninfo` fausse (classe exclue par conception, la checklist n'exécute pas les commandes) et `PGDATA` présenté comme variable d'environnement définie (origine non vérifiée : fichier de leçon ou explication en conversation). Second point de mesure mitigé ; reversement « forme > prohibition » reconduit au 2026-12-26.

---

## [INSIGHTS 2026-10-26] [VALIDÉ] attribution-setting

- **Problème observé** : trailer `Co-Authored-By` ajouté aux commits malgré la règle mémoire « No Co-Authored-By » — rejeté par Greg 2 fois dans la fenêtre (`48015dd2` 05/10 ; incident dotfiles du 11/10, amend + push forcé), 4 fois depuis septembre (`949d9450` 07/09, `f6285148` 22/09). Friction la plus répétée du rapport du 2026-10-26. Prose et mémoire ont échoué quatre fois : le harness injecte à chaque session une consigne d'attribution que le modèle suit par intermittence.
- **Action engagée** : `"attribution": false` dans `claude/settings.json` (→ `~/.claude/settings.json` par lien `install.sh`), clé documentée dans la référence des settings (≥ 2.1.281 ; installé 2.1.310) ; masque trailer de commit, pied de PR et lien de session. Vérification A/B le jour même en bac à sable (`claude -p`, repo temporaire, consigne sans mention d'attribution) : **A sans setting → `Co-Authored-By: Claude Fable 5.1` présent ; B avec setting → message nu.** Observé en prime : la consigne injectée dans la session courante a basculé à chaud en « do not add attribution lines », donc le setting agit sur l'instruction, pas seulement sur le texte écrit — point que la doc ne précise pas. Hook F1 (PreToolUse sur `Co-Authored-By`) non ajouté : deux mécanismes pour une règle.
- **Critère de succès vérifiable** : au prochain /insights (≈2026-11-26), zéro rejet par l'utilisateur d'un commit ou d'une PR pour trailer ou pied d'attribution dans les facets de la fenêtre ; contrôle de non-vacuité : `git log` des repos actifs montre des commits faits par Claude dans la fenêtre, aucun ne porte `Co-Authored-By` ni `Claude-Session`.
- **Date de revue** : 2026-11-26
- **Verdict (2026-11-29, revue tardive — cycle exécuté le 29/11)** : ✅ atteint — rapport du 2026-11-29 (fenêtre 2026-10-28 → 2026-11-29, 24 sessions analysées sur 26) : zéro mention d'attribution ou de trailer dans les 24 facets. Non-vacuité : 158 commits depuis le 26/10 dans les 6 dépôts actifs (`hudson_cab_gouvernance` 87, `compare-assets` 59, `explain` 4, `learning-dlt` 4, `dotfiles` 3, `datatalent` 1 — premier décompte à 70 corrigé le jour même, il omettait `~/Documents/de/`), aucun ne porte `Co-Authored-By` ni `Claude-Session` ; 3 sessions de la fenêtre où Claude lance `git commit -m` (`compare-assets` ×2, `dotfiles` ×1). Les 4 transcripts mentionnant `Co-Authored-By` sont des lectures de fichiers (index mémoire, CLAUDE.md d'`explain`, cette fiche). Note : la clé a pris la forme objet (`commit` / `pr` vides, `sessionUrl: false`) le 25/11, non commitée au moment de la revue ; effet inchangé.

---

## [INSIGHTS 2026-11-26] user-message-first

- **Problème observé** : friction n°1 du rapport du 2026-11-29 (`misunderstood_request`, 6 occurrences sur 24 facets) — dans trois sessions, le dernier message de l'utilisateur n'a pas été traité en premier : implémentation poursuivie après interruption et remarques sautées (`f4dd726e`), réponse à « suis-je sur la bonne voie ? » enfouie sous un bloc de checkpoint (`aa0b781f`), commentaire propre avant la vérification demandée (`3aeb99fc`).
- **Action engagée** : une règle en tête de `## Response Style` du CLAUDE.md global — la première ligne de la réponse traite le dernier message (réponse à la question directe, chaque remarque après interruption, résultat de la vérification demandée) ; plan en cours, blocs de checkpoint et commentaires viennent après. Les quatre règles du rapport resserrées en une seule, prescrite comme forme (un emplacement vérifiable) plutôt que comme prohibition. Hors périmètre, explicitement : pronoms ambigus et vocabulaire imprécis en français (`3aeb99fc`, `e8c8fe85`, `e2aecdf4`), en observation.
- **Critère de succès vérifiable** : au prochain /insights (≈2026-12-26), zéro session de la fenêtre où l'utilisateur doit reposer une question ou répéter une remarque déjà faite ; contrôle de non-vacuité : la fenêtre contient au moins une interruption utilisateur et une question directe en cours de tâche.
- **Date de revue** : 2026-12-26
- **Verdict (2026-12-28, revue tardive — cycle exécuté le 28/12)** : ❌ non atteint à la lettre, 1 session — rapport du 2026-12-28, sessions depuis le 29/11 hors evals. Dans `401e4538` (21/12), Greg doit reformuler sa question (« En fait, ma question était… ») : réponse donnée tout de suite, mais à côté (« lancer les runs » compris sans la création des jeux). **Cause** : le critère mêlait l'ordre de la réponse, visé par la règle et corrigé, et la compréhension de la question, non visée. Non-vacuité : 11 interruptions dans 9 sessions, aucun message suivant ignoré ; 344 messages contenant une question ; environ 36 réponses directes sur 40 tirées au hasard (jugement de Claude). Limite : 45 sessions avec facet, les autres (surtout `explain` et `nova_shop`) cherchées par formules seulement. **Suite** : règle conservée telle quelle ; questions mal comprises en observation.

---

## [INSIGHTS 2026-12-26] checkpoint-commit

- **Problème observé** : le commit du checkpoint se demande à part — depuis le 29/11, dans 10 sessions Greg a envoyé un message de plus pour l'obtenir, dans 6 autres il l'a ajouté à sa confirmation, sans aucun refus relevé (candidat C2 du cycle précédent, alors à n = 1).
- **Action engagée** : `/progress` montre le checkpoint, la branche et le message de commit ; une seule confirmation vaut pour l'écriture et le commit, limité à `progress.md` et `tasks/progress-archive.md`. Push seulement sur demande. Evals écrites d'abord (`claude/evals/progress/`) : cible 0/3 avant, 20/20 après ; deux gardes 3/3 avant, 20/20 après.
- **Critère de succès vérifiable** : au prochain /insights (≈2027-01-26), aucun message de Greg servant seulement à faire commiter un checkpoint, et aucun commit de checkpoint contenant un autre fichier ; contrôle de non-vacuité : au moins trois `/progress` confirmés dans la fenêtre.
- **Date de revue** : 2027-01-26

---

## Ordre du jour reconduit (hors fiches)

Items dormants, event-driven ou reconduits de cycle en cycle. Déplacés ici
depuis `progress.md` le 2026-10-04 (dernier état complet : checkpoint du
2026-10-02 13:23, désormais dans `tasks/progress-archive.md`) — `progress.md`
ne les reporte plus par référence. Chaque item est daté ; en retirer un demande
un verdict, pas un oubli.

1. **Cycle /insights 2027-01-26** :
   - **lire d'abord le corps de l'issue de rappel** (`gh issue view <N>`) :
     elle porte le gabarit de fiche et le `Closes #N` du commit ;
   - revue de la fiche `checkpoint-commit` (critère : aucun message servant
     seulement à faire commiter un checkpoint, aucun fichier étranger dans le
     commit ; non-vacuité : au moins trois `/progress` confirmés) ;
   - remesurer le ratio méta/produit et remettre à jour le §6 de la roadmap ;
   - en observation, à ressortir si répétés : question mal comprise
     (`401e4538`, n = 1) ; question en suspens perdue après `/clear`
     (`3aeb99fc`, n = 1) ; candidats scorés non retenus le 28/12 — **S2**
     définir un terme nouveau à son premier emploi (2/1/2, explications
     floues dans au moins 4 sessions, reprend le « vocabulaire imprécis » du
     26/11), **S3** créer un dossier temporaire neuf au lieu d'en vider un par
     `rm -r` (2/1/1, une vingtaine de blocages par `block-rm-rf.sh`).
   - *Cycle 2026-12-26, fait le 28/12* : `user-message-first` ❌ à la lettre
     (une session), règle conservée ; **action unique S1** (`/progress`
     commite sur la même confirmation, fiche `checkpoint-commit`) ; leçon
     « forme > prohibition » retirée de l'agenda (aucune leçon `/teach`
     trouvée depuis le 29/11 ; elle reste dans `tasks/lessons-archive.md`,
     réouverture sur un cas net) ; inbox triée et vide (ADR-0008 archivée
     avec son déclencheur) ; sortie d'un nouveau modèle regroupée dans
     l'item 12 ; ratio 39 % ; roadmap §6 : T2 armé, A3 fait pour trois
     corpus, R2+P3 occasion manquée. Scorés et non retenus : « vérifier avant
     d'affirmer » (couvert par State Verification), skill `/verdict` (le
     fonctionnement tient sans elle), runner d'evals reprenable (existe),
     filtre du hook dbt proposé par le rapport (laisserait passer
     `uv run dbt` ; HK2 déjà tranché le 22/12).
   - *Cycle 2026-11-26, fait le 29/11* : `attribution-setting` ✅ ; **action
     unique C3 resserrée** (`user-message-first`, fiche ci-dessus) ; leçon
     « forme > prohibition » non reversée (zéro leçon Go) ; ratio 1 % des
     tokens de sortie ; `TODO.md` constat 1 (hook `/clear`) clos par renvoi à
     la synthèse mods, constats 2-3 clos (skill `/pr` : besoin non démontré,
     5 PR sans friction ; audit workflow : périmètre absorbé) ; **`dmi: true`
     sur les commands rituelles rejeté** — casserait les checkpoints demandés
     en langage naturel (13 chargements de `progress` par Claude contre 20
     frappes sur la fenêtre, ordre de grandeur), aucune douleur observée ;
     réouverture : une command rituelle exécutée par Claude sans demande ;
     **S10 effort clos**, tranché par l'usage (`high` sur Fable 5.2, commité).
     Scorés et non retenus : C4 (faits propres à un projet → CLAUDE.md du
     projet), F1 hook `ruff format` (→ item 5, S6 : `819309d2` mentionne une
     ligne reformatée, commit aborté ou non : non vérifié), F2 skill de fin de
     branche (→ item 5, G : déclencheur non atteint), F3 agent relecteur
     (couvert par `/code-review`). La section « horizon » du rapport (un
     sous-agent par correctif) relève de P6+R1 amendé fold-first.
   - *Cycle 2026-10-26, fait* : `check-before-delivery` ✅ n = 1 ; §6 roadmap
     P4 archivé (T3 et ligne §3 alignées) ; `candide-*` → event-driven
     (reconduite deux fois sans déclencheur) et règle 7 actée à n = 1 ; ratio
     46 % des tokens de sortie ; **action unique S1** (`attribution: false`,
     fiche ci-dessus). Scorés et non retenus : B1 `/catchup` + issues GitHub
     (un événement par mois, impact 1, faisable en 5 min hors protocole), D
     ligne « positions d'UI » (redondante avec State Verification), G skill
     `/review-fix` et H rejeu d'evals headless (→ item 5), S6 (→ item 5),
     blocs prose Git / Dev / Config du rapport (déjà couverts). Règle « une
     seule action » contestée (trois candidats à coût 1) puis **confirmée** :
     les candidats ne tenaient pas au scoring ; amendement « une
     comportementale + une mécanique vérifiable le jour même » formulé, non
     adopté faute de cas.
2. **R10 à arbitrer avant exécution** (`disallowed-tools` sur `grill` et
   `code-review` ; toucher `grill.md` pourrait armer R9).
3. **Chantier evals, Phase 4** (event-driven) : R8 au D5 ; R9 sous-ensembles
   mono-tour ; R10.
4. **P5 verification-skills** (dormant) : ne reste que « projet concret à
   surface lançable » — l'agent dbt en est un candidat.
5. Event-driven : réponse vide Step 0 ; paire `candide-*` (si elle redevient
   flaky : réécriture en rubriques binaires, ~1,7 $, seule à porter
   l'hypothèse « rubriques longues ↔ paire flaky » — retirée de l'agenda
   reconduit le 2026-10-26) ; **G** skill `/review-fix` (si la boucle
   revue → triage → fix test-first → merge doit être ré-expliquée une fois de
   plus malgré `/code-review` + rituel + « un finding par tour » ; coût 3,
   corpus d'eval obligatoire) ; **H** rejeu d'evals en `claude -p` (à la
   prochaine session d'amélioration de skill où le rejeu charge le contexte
   principal) ; **S6** hook `ruff format` (si un pre-commit de format aborte à
   nouveau un commit) ; diagnosing-bugs ;
   T2 ; échec de permissions d'un sous-agent d'exploration (`f6285148`) ;
   P4 se rouvre à la première occurrence observée de name-dropping de
   principe ; « gel des déclencheurs » passe en promotion projet à une
   seconde occurrence (formulation dans `tasks/lessons-archive.md`) ;
   **dbt (2026-10-04)** : 9ᵉ outil `dbt_docs_generate`, exposer « modèle
   construit ou non », T20 à la première exécution concurrente, **premier vrai
   test du subagent (reporté le 2026-10-08, pas de projet tangible —
   déclencheur : un projet dbt réel)** et révision de l'effort à ce moment-là
   (la précondition `./install.sh` est acquise, vérifiée le 2026-10-08) ;
   **`block-force-push.sh`,
   trou vu le 2026-12-29** : un push forcé lancé à travers une fonction shell
   (`G() { git "$@"; }; G push --force-with-lease`) n'est pas bloqué. **Tranché par
   Greg le 2026-12-30** : code inchangé, limites écrites en tête du hook (22 formes sur
   25 essayées passent, la fonction n'en est qu'une ; la vraie barrière est la protection
   de branche côté GitHub). Commit sur `fix/post-nova-shop`, worktree
   `~/dotfiles-post-nova`, **à fusionner après le 2027-01-06**. (Les deux
   faiblesses notées ici avant l'audit sont corrigées, HK3 et HK4, 2026-12-22.)
6. Hors repo, à la main de Greg : pin `known-first-party` ; learning record
   `0004`.
7. Revisites : Pocock avec l'évaluation de `teach` (item 9) ; pstack ~2026-12/2027-01.
8. **Corpus de travail délégué (2026-12-04)** : event-driven, décidé à
   l'audit du workflow (`tasks/model-evolution-2026-11/L1-evaluation.md`,
   règle P4). **Déclencheur : cinq tâches réellement déléguées de bout en
   bout**, menées sans Greg hors des points stratégiques. À la cinquième, on
   bâtit le corpus d'eval à partir d'elles. D'ici là, tout verdict de l'audit
   sur la délégation porte la mention « documentaire ». Collecte, une ligne
   par tâche (date, demande, résultat, ce qui a dû être rattrapé) :
   - *(en cours)* 2026-12-29 — `nova_shop`, phases 3 à 8, par mandat :
     `tasks/delegation-2027/nova-shop.md`. Bilan après le 2027-01-06.
9. **Audit léger des six skills d'apprentissage et de veille (2026-12-22)** :
   event-driven, décidé à l'audit du workflow
   (`tasks/model-evolution-2026-11/plan.md` §0, D9). `teach`,
   `feynman-mentor`, `dp-coach`, `code-mentor`, `tech-watch` et
   `coach-pedagogique` sortent de l'audit. **Déclencheur, par skill : elle
   est modifiée, ou elle se comporte mal en usage.** Ce jour-là : un
   `/doctor prompt-audit claude/skills/<skill>` lancé par Greg dans une
   session neuve, cibles Fable 5.2 et Opus 5.5 nommées, rapport brut
   enregistré puis contrôlé (`L0-lectures.md` §13). Matière déjà disponible
   pour `code-mentor` : `essai-doctor-prompt-audit.md` (C1, C2, C3, S1, S2,
   sans verdict).
   **`teach` ouvert le 2026-12-28** (Greg), en évaluation complète et non en
   audit léger. Déclencheur atteint : deux défauts trouvés par Greg dans la
   leçon PostgreSQL du 09/11, malgré la relecture. À lancer dans une session
   neuve, avec arrêt possible après chaque étape :
   1. audit du texte ; 2. relecture des 49 leçons existantes (défauts réels
   et fréquence) ; 3. evals de comportement ; 4. evals de qualité des leçons,
   juges étalonnés sur une dizaine de leçons notées par Greg. Arrêt à
   l'étape 3 si l'étape 2 montre peu de défauts de contenu. Première session :
   cadrage écrit, puis étapes 1 et 2, **plafond 40 USD pour les deux**,
   nouvelle estimation ensuite (première estimation, étapes 3 et 4 : 180 à
   460 USD, peu fiable). Y joindre la revisite du dépôt Pocock, d'où vient la
   skill, et les blocs `## Test` (R2 de la roadmap). Pistes : la relecture interdit
   d'exécuter les commandes, or `\conninfo` était une sortie fausse ; la skill
   cherche `reference/GLOSSARY.md`, au moins quatre workspaces l'ont à la
   racine. Aucune eval ne mesurera la rétention réelle.
   **État au 2026-12-29** : les quatre étapes sont faites, bilan dans
   `tasks/teach-eval-2026-12/etapes-3-4-bilan.md`. Sur 100 leçons par bras, 15 ont un
   défaut grave avec l'ancien texte et 11 avec le nouveau (p = 0,49) : effet non
   démontré, aucun comportement cassé, coût en hausse de 23 %. **Nouveau texte
   (`3cfe469`) gardé, décision de Greg.** Essai d'une relecture par un sous-agent neuf
   le même jour : 28 défauts graves connus sur 30 corrigés, mais 3 introduits ; étape
   **abandonnée** selon le critère figé (`fresh-reader/bilan.md`, même dossier).
   Section « Say Less » **adoptée par choix de Greg, sans mesure** (`lean/bilan.md`) ; à
   revoir si une explication lui manque souvent ou si une erreur grave passe.
   Évaluation de `teach` close.
   **`dp-coach`, essai du 2026-12-29** (Greg, sans déclencheur) : 20 séances simulées,
   aucun échec sur quatre règles, skill inchangée (`tasks/dp-coach-eval-2026-12/bilan.md`).
   **`feynman-mentor`, au prochain rejeu** : dans `claude/evals/feynman-mentor/README.md`,
   remplacer `--judge-model sonnet` par un identifiant précis et les modèles testés
   (Fable 5.1, Opus 5.5) par ceux en service (Greg, 2026-12-29).
10. **Rejeux sur Fable 5.2 (2026-12-22)** : event-driven, décidé à l'audit
    du workflow (`tasks/model-evolution-2026-11/P2-hierarchisation.md` §8,
    V3). Les rejeux de la phase 3 se font sur Opus 5.6 seul. **Déclencheur,
    par surface : un comportement fautif observé dans une session Fable.**
    Ce jour-là : les seuls cas du corpus de cette surface sont rejoués sur
    Fable 5.2, avec les effectifs retenus pour Opus. Sans objet si
    l'abonnement ne donne plus accès à Fable.
11. **Essai de la revue autonome sur trois PR (2026-12-24)** : au long cours, au fil des
    PR réelles, sans échéance (Greg). Décidé par l'ADR-0019. **À chaque PR**, Greg relit
    les constats écartés. Un défaut sérieux écarté à tort : le triage lui revient, par un
    nouvel ADR. À noter si l'occasion se présente : découpage par zone, report du triage
    après `/clear` (jamais éprouvés). La PR #10, qui a servi à construire la règle, ne
    compte pas. Collecte, une ligne par PR (date, dépôt, constats, écartés, verdict) :
    - *(aucune PR notée)*
12. **Veille des modèles (2026-12-24)** : deux directions de Greg pour début
    2027, mise à jour du workflow à chaque modèle et détection des
    dégradations. Rien n'est décidé ; cadrage, faits et questions ouvertes dans
    `tasks/model-watch-2027/cadrage.md`. **À reprendre en janvier 2027.** Si
    un nouvel Opus sort avant : lire les pages listées au §3 du cadrage et
    dérouler la mise à jour à la main, sans attendre. Si
    rien n'est commencé au cycle du 2027-03-26 : retirer l'item plutôt que le
    reporter (proposition de Claude).
13. **Restes reconduits de `progress.md` (déplacés le 2026-12-29)**, sans lien avec l'audit. **Au cycle
    du 2027-01-26 : pour chacun, faire, dater ou retirer** (proposition de Claude, pour ne plus les
    reconduire).
    - Chantier mods : `tasks/mods-2026-10/synthese.md` §7-8.
    - Autre machine : `git pull` de dotfiles et d'explain ; `rm ~/.claude/templates` (lien mort que
      `install.sh` ne purge pas) ; `install.sh`, qui remplace un éventuel `gpg-agent.conf` ;
      `~/.zshrc.local` en 600 avec `TECH_WATCH_MCP_TOKEN`.
    - `~/explain` : `origine` manquante dans `concepts/shell/env-et-shebang.md` ; `/progress` du repo ;
      lien mort vers `cloud-run-job-command-passing.md`.
    - `CLAUDE.md` local de `datatalent`.
    - Points ouverts de `tech-watch` : `tasks/tech-watch-2026-10/plan.md` §5, Phase 4.
    - Purge des logs qui ont exposé `YOUTUBE_API_KEY` (révisions jusqu'à `00008`).
    - Crontab horaire de `~/Documents/de/valid_tva` (`exploration/06_vies_load_probe.py`), toujours
      active le 2026-12-29 : à garder ou non.

---

## Métriques de cycle

Ratio méta/produit (P3, défini au cycle 2026-09-26) : part des sessions
analysées dont le `project_path` est un workspace d'outillage (`dotfiles`,
`learning-to-build-skills`, `claude-audit-notes`) — source
`~/.claude/usage-data/session-meta/`, deux lectures (sessions, tokens de
sortie). Pas de seuil ; signal = ratio qui ne baisse pas alors qu'aucun
chantier méta n'est ouvert (> 1/3 deux cycles de suite).

| Cycle | Fenêtre | Méta (sessions) | Méta (tokens sortie) | Chantier méta ouvert |
|---|---|:---:|:---:|---|
| 2026-09-26 | 60 sessions depuis le 31/07 | 19/60 = 32 % | 4,55 M / 16,29 M = 28 % | oui — evals Phases 1-3, 3 revues de repos, roadmap (baseline = plafond de période active) |
| 2026-10-26 | 64 sessions depuis le 25/09 (48 analysées) | 23/64 = 36 % (21/48 = 44 % sur les analysées) | 5,74 M / 12,40 M = 46 % | oui — tech-watch Phases 0-3 + serveur MCP Cloud Run (26/09 → 12/10), outillage dbt (02 → 04/10), étude des mods (13-14/10), context-ledger déclaré ouvert le 14/10. Lecture : les 16 sessions `dbt-agent-testbed` sont des micro-tests de délégation (3-8 messages, 0,02 M tokens) qui gonflent le compte produit ; la lecture en tokens est la fiable. Signal « > 1/3 sans chantier ouvert » muet, car un chantier méta a été ouvert à chaque cycle. |
| 2026-11-29 (cycle du 26/11) | 26 sessions depuis le 28/10 (24 analysées) | 2/26 = 8 % | 0,11 M / 7,98 M = 1 % | en suspens, zéro activité — chantier mods ouvert sur le papier (attente TypeScript), aucun token consommé. Mois de produit : `hudson_cab_gouvernance` 4,03 M et `compare-assets` 3,30 M portent 92 % des tokens de sortie. Les deux sessions méta sont `dotfiles` (30/10 et celle du cycle, en cours donc sous-comptée). Source : session-meta régénérés par `/insights` le 29/11 (`usage-data/` trouvé vide, daté du 25/11). Signal très en dessous du seuil. |
| 2026-12-28 (cycle du 26/12) | 80 sessions depuis le 29/11, 12 sessions d'evals et d'essais exclues (45 des 80 analysées) | 31/80 = 39 % | 6,87 M / 17,57 M = 39 % | oui — audit du workflow (PR #9), revue autonome (PR #10), banc de triage (PR #11). Hausse expliquée par l'audit. À surveiller : l'évaluation de `teach` ouvrirait un nouveau chantier méta en janvier. |
