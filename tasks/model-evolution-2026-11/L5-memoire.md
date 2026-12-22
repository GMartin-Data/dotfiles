# Lot L5 — mémoire du projet et `tasks/lessons-inbox.md`

> Rapport d'audit rédigé le 2026-12-22 (`plan.md` §5.2). Seize fiches de
> mémoire, leur index `MEMORY.md`, et l'inbox des leçons (14 lignes, une
> entrée). **Phase 1 : aucun fichier n'est modifié, ni sous `claude/`, ni
> dans le dossier de mémoire, ni l'inbox ; aucun diff n'est proposé ici.**
> Verdicts à rendre un par un (§7).
>
> Critère de fin du lot : chaque entrée classée garder / réécrire /
> retirer (§3). Critères de classement : `L0-lectures.md` §4 (la mémoire
> écarte ce que le code permet de retrouver et ce que les CLAUDE.md
> disent déjà ; seul l'index est chargé au démarrage), et l'exactitude
> des faits affirmés, contrôlée par commande le 2026-12-22.
>
> Réserve de lecture : l'auditeur est Fable 5.2. Aucun transcript n'a été
> lu : l'usage réel des fiches (lesquelles sont ouvertes, quand) n'est
> pas mesuré. Deux fichiers hors dépôt ont été sondés par `grep -c`
> seulement, sans lecture : `~/claude-audit-notes/adoption-roadmap.md` et
> `~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md`.

## 1. Périmètre et état relevé

| Surface | Relevé du 2026-12-22 |
|---|---|
| Dossier de mémoire `~/.claude/projects/-home-martin-dotfiles/memory/` | 16 fiches + `MEMORY.md`, 451 lignes (15 fiches et 429 lignes au relevé du 2026-11-29 ; ajout : `feedback_statistical_robustness.md`, 2026-12-21) |
| `MEMORY.md` | 16 lignes, 3 138 octets ; 16 entrées pour 16 fiches, aucune orpheline |
| Types | 4 `feedback`, 7 `project`, 3 `reference`, 2 `user` |
| `tasks/lessons-inbox.md` | 14 lignes : en-tête (l. 1-11), ligne de consolidation du 2026-10-02 (l. 13), une entrée du 2026-10-26 (l. 14) |
| Dernier commit de l'inbox | `fb00606`, 2026-10-26 |

Hors lot : `claude/agent-memory/README.md` (L7).

## 2. Points transversaux

### T1 — Le dossier de mémoire n'est pas versionné

Le dossier est un répertoire ordinaire, hors de tout dépôt git
(`git rev-parse` : « not a git repository » ; aucun `MEMORY.md` dans
`git ls-files` du dépôt dotfiles). Conséquence pour la phase 3 : une
réécriture ou un retrait de fiche n'a pas d'historique et ne se défait
pas par `git revert`. Une copie datée du dossier avant la première
modification tient lieu de filet.

### T2 — Seul l'index est chargé ; c'est lui qui porte les rappels

`MEMORY.md` est loin des plafonds (200 lignes ou 25 Ko). Dans cette
séance, les conventions tirées de la mémoire (un point par tour, pas
d'attribution, effectifs larges, cobaye à garder) ont agi par leur ligne
d'index, sans ouverture de fiche. Une ligne d'index qui porte un
déclencheur (« ressortir si… ») fonctionne comme rappel ; une ligne qui
porte un état (« §6 à jour au cycle du 26/10 », « `attribution: false` »)
vieillit avec lui. Quatre lignes d'index portent un état (ME2, ME3, ME5).

### T3 — Ce que le dépôt enregistre déjà

Trois fiches recopient un état tenu ailleurs : la liste des épinglages
(`L1-epinglages.md` §6), les statuts de la roadmap d'adoption (document
hors dépôt, et « Ordre du jour reconduit » de
`tasks/insights-actions.md`), le protocole `/insights` (corps de l'issue
mensuelle). Voir ME3, ME4, ME5.

## 3. Classement par entrée

| Entrée | Lignes | Dernière modif. | Classement | Constat |
|---|---|---|---|---|
| `feedback_one_point_per_turn` | 15 | 2026-09-23 | garder | ME7 (portée), §5 |
| `feedback_statistical_robustness` | 15 | 2026-12-21 | garder | ME7 (portée), §5 |
| `feedback_no_coauthor` | 14 | 2026-10-26 | réécrire | ME2 |
| `feedback_insights_protocol` | 35 | 2026-11-29 | réécrire | ME4, ME8 |
| `project_cruft_template_path` | 15 | 2026-04-22 | réécrire | ME1 |
| `project_dotfiles_ai_separation` | 18 | 2026-04-18 | réécrire | ME1 |
| `project_aidd_framework_review` | 55 | 2026-10-30 | réécrire | ME5 |
| `reference_adoption_roadmap` | 51 | 2026-10-26 | réécrire | ME5 |
| `project_diagnosing_bugs_trial` | 37 | 2026-09-23 | garder | ME5 (échéance de revisite), §5 |
| `reference_wayfinder_skill` | 36 | 2026-07-31 | garder | §5 |
| `user_model_tier_strategy` | 45 | 2026-12-04 | réécrire, à l'application de la phase 3 | ME3 |
| `reference_tokens_vs_performance` | 26 | 2026-06-29 | retirer | ME6 |
| `project_f4_sql_style_pending` | 25 | 2026-08-07 | garder | ME9 (renvoi à L6) |
| `project_insights_routine` | 20 | 2026-05-26 | garder | §5 |
| `project_converting_temperatures_keep` | 15 | 2026-09-23 | garder | §5 |
| `user_dispersion_guardrails` | 13 | 2026-09-23 | garder | ME8 (un lien cassé) |
| `MEMORY.md` | 16 | 2026-12-21 | réécrire les lignes des fiches touchées | ME2, ME3, ME5, ME6 |
| Inbox, en-tête (l. 1-11) | 11 | — | garder | §5 |
| Inbox, entrée du 2026-10-26 (l. 14) | 1 | 2026-10-26 | retirer par le cycle (`/immunize`) | LI1 |

Bilan : 8 fiches gardées, 7 réécrites, 1 retirée.

## 4. Constats

Format : localisation / texte cité / pattern / raison / confiance /
action.

### ME1 — Les deux fiches sur le template : une phrase fausse, trois faits périmés

- **Localisation** : `project_cruft_template_path.md` l. 13 ;
  `project_dotfiles_ai_separation.md` l. 7, 16, 17.
- **Texte cité** : « Sur GitHub, le remote éponyme est privé et porte le
  même nom `python-project-template-v2` » ; « The legacy
  `dotfiles/scaffolds/python-uv/` folder is obsolete […] safe to
  remove » ; « `dotfiles/claude/templates/*.md` is NOT redundant with
  the Cookiecutter template — it's the starter text for `CLAUDE.md`
  files in new projects ».
- **Pattern** : fait affirmé, démenti ou périmé.
- **Raison** :
  - le dépôt GitHub s'appelle `python-project-template`, privé
    (`gh repo view`) ; aucun dépôt `python-project-template-v2` n'existe
    (« Could not resolve ») ; `origin` du dossier local
    `~/python-project-template-v2` pointe sur le nom sans suffixe. Seul
    le dossier local porte `-v2`. Le reste de la fiche tient : les deux
    dossiers locaux existent ;
  - `scaffolds/` n'existe plus dans le dépôt ;
  - `claude/templates/` : retrait complet décidé, au lot L7
    (`L3-claude-md.md`). Après L7, la phrase défendra un dossier
    disparu.
- **Confiance** : haute (commandes).
- **Action** : réécrire. Les deux fiches traitent du même objet (le
  template de projet et sa frontière avec dotfiles).
  - **(a)** une seule fiche : la doctrine de routage (IA dans dotfiles,
    squelette de code dans le template), le chemin local `-v2`, le nom
    réel du dépôt GitHub ; les trois faits périmés retirés. Une ligne
    d'index en moins ;
  - **(b)** corriger chaque fiche en place.
  - Recommandation : **(a)**. La phrase sur `claude/templates/` se
    retire avec L7, pas avant.

### ME2 — `feedback_no_coauthor` : la valeur citée n'est plus celle du réglage

- **Localisation** : l. 14, et la ligne d'index.
- **Texte cité** : « `"attribution": false` in
  `~/dotfiles/claude/settings.json` » ; « Review 2026-11-26. »
- **Pattern** : état recopié, périmé.
- **Raison** : `jq` par clé le 2026-12-22 :
  `{"commit":"","pr":"","sessionUrl":false}`. La forme `false` date du
  commit `60f5ce8` (2026-10-26) ; la forme objet, du commit `e973a00`
  (2026-11-29). La revue annoncée a eu lieu : verdict « atteint » du
  2026-11-29 (`tasks/insights-actions.md`, fiche `attribution-setting`).
  La consigne utile de la fiche (« vérifier ce réglage d'abord ») tient.
- **Confiance** : haute.
- **Action** : réécrire deux phrases : nommer la clé sans recopier sa
  valeur, remplacer la date de revue par son verdict. Même correction
  sur la ligne d'index.

### ME3 — `user_model_tier_strategy` : vraie aujourd'hui, fausse le jour de l'application

- **Localisation** : l. 23-26 (« Décidé, pas appliqué »), l. 30-33
  (liste des épinglages), ligne d'index.
- **Texte cité** : « Au 2026-12-04, `claude/settings.json` porte encore
  `"model": "fable"`. » ; « Les lignes `model` de `/progress`,
  `/immunize`, `/grill`, `/prd`, `/planning`, `/adr` et de la skill
  `claude-md` sont à retirer. »
- **Pattern** : état de chantier dans une fiche durable ; doublon d'un
  rapport versionné.
- **Raison** : contrôlé le 2026-12-22, `model` vaut `fable` et
  `effortLevel` de premier niveau vaut `xhigh` : la fiche dit vrai. Elle
  cessera de dire vrai au changement de modèle par défaut. La liste des
  épinglages est celle de `L1-epinglages.md` §6 (E2 à E9), recopiée.
- **Confiance** : haute.
- **Action** : réécrire **au moment de l'application**, pas avant :
  contrainte d'ordre pour la phase 3 (fiche et ligne d'index dans le
  même pas que le changement de modèle par défaut). Ce qui reste : le
  défaut et son motif, Fable 5.2 choisi exprès, jamais de `xhigh`
  enregistré, le piège de `/model` et `/effort`, E10. Ce qui sort :
  « décidé, pas appliqué », la liste des épinglages, le renvoi au
  chantier.

### ME4 — `feedback_insights_protocol` : une procédure en cinq étapes, que l'issue mensuelle porte déjà

- **Localisation** : l. 11-29 (étapes 0 à 5).
- **Texte cité** : « 0. **Avant tout, lire le corps de l'issue de rappel
  du mois** […] : elle est la référence du cycle » ; puis la grille à
  trois axes, le top 3, la règle d'une seule action, le format de fiche.
- **Pattern** : procédure à étapes en mémoire ; doublon.
- **Raison** : le corps de l'issue #8 (2026-11-26, 69 lignes, lu par
  ses titres) porte le protocole : relire la note précédente, grille
  Impact / Coût / Risque, top 3, une seule action, gabarit de fiche,
  `Closes #N`. La routine ouvre une issue chaque 26 (six issues, de #1 à
  #8, toutes closes). L'« Ordre du jour reconduit » redit l'étape 0. La
  fiche elle-même date du 2026-11-29 l'incident qui a motivé cette
  étape : « cycle entamé sur la seule mémoire ». Une fiche longue rend
  ce départ sans l'issue possible. Le guide Memory envoie une procédure
  à étapes vers une skill, pas vers la mémoire.
- **Confiance** : haute sur le doublon ; moyenne sur l'effet (un seul
  incident).
- **Action** :
  - **(a)** réduire la fiche à ce que l'issue ne porte pas : le
    déclencheur, l'étape 0, l'ordre du jour reconduit, la réponse figée
    en anglais au tour de `/insights`, le routage vers
    `tasks/insights-actions.md`, le motif de la règle d'une seule
    action ;
  - **(b)** garder la fiche entière ;
  - **(c)** en faire une command : un ajout, sans besoin observé.
  - Recommandation : **(a)**. Le cycle du 2026-12-26 se joue avec la
    fiche actuelle ; la version réduite se vérifie au cycle suivant.

### ME5 — Quatre fiches pour le même backlog d'adoption ; ses statuts sont recopiés à trois endroits

- **Localisation** : `reference_adoption_roadmap.md` l. 24-40 et sa
  ligne d'index ; `project_aidd_framework_review.md` l. 18-23 et sa
  ligne d'index ; `project_diagnosing_bugs_trial.md` l. 29-35.
- **Texte cité** : « Backlog après validation : **Horizon A vide** — A2
  **fait le 2026-09-25** […] Dormants : R3, R4, T2 » ; « **R1 armé** ;
  **R2 fait ×1** ; **R3 dormant** ; **R4 dormant** ; **R5 armé** » ;
  « Revisite du repo Pocock prévue ~novembre-décembre 2026 ».
- **Pattern** : état recopié ; volume.
- **Raison** : les quatre fiches (`aidd`, `roadmap`, `diagnosing-bugs`,
  `wayfinder`) font 179 lignes sur 451. Les statuts vivent dans la
  roadmap hors dépôt (§6, d'après la fiche), dans les fiches et leurs
  lignes d'index, et dans l'« Ordre du jour reconduit ». La roadmap
  n'a pas changé depuis le 2026-10-30 (date du fichier) ; un cycle
  `/insights` a eu lieu le 2026-11-29. La roadmap elle-même n'a pas été
  lue : `grep -c` y trouve les sigles R1 à R5 et le commit figé
  `3cca18b`, rien de plus n'est établi sur son contenu. Les
  déclencheurs, eux, travaillent par l'index (T2) : « bug dont le 1er
  diagnostic échoue », « ≥ 3 sous-agents avec relais », « projet trop
  brumeux pour /prd ».
- **Confiance** : haute sur le volume et la recopie ; moyenne sur la
  dérive (aucun écart de statut relevé, faute d'avoir lu la roadmap).
- **Action** :
  - **(a)** garder les quatre fiches comme rappels à déclencheur ;
    retirer les instantanés de statut de `reference_adoption_roadmap`
    (l. 24-40), de `project_aidd_framework_review` (l. 18-23) et de
    leurs lignes d'index ; la roadmap reste seule à tenir les statuts ;
  - **(b)** fondre les quatre fiches en une ;
  - **(c)** ne rien changer.
  - Recommandation : **(a)**. Une fiche unique aurait une seule ligne
    d'index pour trois déclencheurs.
- **À signaler à part, sans verdict d'audit** : la revisite du repo
  Pocock, datée « ~novembre-décembre 2026 » (fiche l. 32-35, ordre du
  jour point 7), arrive à échéance sans avoir de date de fin.

### ME6 — `reference_tokens_vs_performance` : une fiche de concept, sans effet sur le travail dans dotfiles

- **Localisation** : fiche entière (26 lignes).
- **Texte cité** : « Surfaced 2026-06-29 while teaching the Claude Code
  memory landscape (project: memory-grep). »
- **Pattern** : contenu hors objet de la mémoire du projet.
- **Raison** : la fiche explique une distinction (tokens et vitesse,
  deux « index » homonymes). Elle ne change aucun comportement dans ce
  dépôt et vient d'un autre projet. Le CLAUDE.md global envoie les
  fiches de concept vers `~/explain/concepts/<theme>/`. Une note du même
  jour existe hors dépôt
  (`~/claude-audit-notes/fiche-ponctuelle-memory-landscape.md`, 4
  occurrences de « FTS5 ») ; les deux textes n'ont pas été comparés.
  Rien sur le sujet dans `~/explain/concepts/`.
- **Confiance** : moyenne (l'usage réel de la fiche n'est pas mesuré).
- **Action** :
  - **(a)** retirer la fiche et sa ligne d'index ; la note hors dépôt
    reste ;
  - **(b)** la déplacer d'abord en fiche de concept dans `~/explain/`,
    puis la retirer : geste dans un autre dépôt, à la main de Greg ;
  - **(c)** garder.
  - Recommandation : **(a)**, après un coup d'œil de Greg à la note.

### ME7 — Cinq fiches énoncent des règles valables partout, chargées dans dotfiles seulement

- **Localisation** : `feedback_no_coauthor` l. 8 (« in this repo
  (dotfiles) or any repo for this user ») ; `feedback_one_point_per_turn` ;
  `feedback_statistical_robustness` ; `user_dispersion_guardrails` ;
  `user_model_tier_strategy`.
- **Pattern** : portée déclarée plus large que la portée de chargement.
- **Raison** : la mémoire est rangée par projet ; hors de `~/dotfiles`,
  ces fiches ne sont pas chargées. Deux sont couvertes ailleurs par un
  réglage global (`attribution`, modèle par défaut). Trois ne le sont
  pas : un point par tour, robustesse statistique, garde-fous contre la
  dispersion. Le CLAUDE.md global porte déjà le principe de la première
  (« never collapse the categories […] sequence them instead »).
  **Non connu** : un manquement à l'une des trois dans un autre dépôt.
- **Confiance** : haute sur le fait ; aucune sur le besoin.
- **Action** :
  - **(a)** aucun changement : un ajout au CLAUDE.md global se justifie
    par un comportement observé (`plan.md` §4). Déclencheur noté : au
    premier manquement relevé hors dotfiles, la leçon passe par
    `/immunize` ;
  - **(b)** promouvoir « un point par tour » dans le CLAUDE.md global
    dès la phase 3.
  - Recommandation : **(a)**, sauf si Greg a déjà subi ce manquement
    ailleurs.

### ME8 — Forme : deux liens cassés, trois noms hors convention, deux gabarits de frontmatter

- **Localisation** : `feedback_insights_protocol` l. 13
  (`[[feedback-one-point-per-turn]]`, le nom réel est
  `one-point-per-turn-in-validation`) ; `user_dispersion_guardrails`
  l. 13 (`[[adoption-roadmap]]`, le nom réel est
  `reference-adoption-roadmap`).
- **Relevé** : 2 liens cassés sur 14 ; 3 noms en titre au lieu d'un
  slug (`feedback_no_coauthor`, `project_cruft_template_path`,
  `project_dotfiles_ai_separation`), 1 nom à soulignés
  (`reference_tokens_vs_performance`) ; 3 fiches avec `type` au premier
  niveau au lieu de `metadata.type` ; 4 fiches sans `modified`.
- **Pattern** : incohérence de forme.
- **Raison** : un lien cassé ne mène nulle part ; le reste n'a aucun
  effet établi.
- **Confiance** : haute sur le relevé ; aucune sur l'effet de la
  normalisation.
- **Action** :
  - **(a)** corriger les deux liens ; normaliser le frontmatter d'une
    fiche seulement quand elle est réécrite pour un autre constat (ME1,
    ME2 : les trois noms en titre y passent) ;
  - **(b)** normaliser les seize fiches ;
  - **(c)** ne rien faire.
  - Recommandation : **(a)**. La normalisation générale tombe sous la
    règle par défaut de D3 (preuve heuristique, vérifiable par rien).

### ME9 — `project_f4_sql_style_pending` : un flag ouvert depuis août, dont une issue est un hook

- **Localisation** : l. 17-22.
- **Texte cité** : « 2. **Hook sqlfluff / dbt-checkpoint** (recommandé
  si le style compte) — le style aux linters ».
- **Raison** : la fiche est exacte et vivante : `L2-claude-md.md` (R4,
  2026-12-21) s'y réfère et laisse le point ouvert. Le lot L6 instruit
  justement « prose vers hook ». La fiche dit : « Ne pas relancer
  avant » que Greg évoque le sujet.
- **Confiance** : haute.
- **Action** : garder la fiche.
  - **(a)** verser F4 à la liste des candidates de L6, où Greg tranche
    entre « acter l'omission » et « hook » ; la fiche se retire une fois
    F4 tranché ;
  - **(b)** laisser F4 dormir, hors L6, comme la fiche le demande.
  - Recommandation : **(a)** : L6 est une « reprise des flags
    d'audit », cas prévu par la fiche.

### LI1 — L'entrée de l'inbox a 57 jours ; la règle du cycle l'archive à 7

- **Localisation** : `tasks/lessons-inbox.md` l. 14 ; règle en l. 9 et
  dans `claude/commands/immunize.md` l. 107-108.
- **Texte cité** : « [2026-10-26] ADR-0008 […] ne couvre pas le cas où
  le workspace teach est le CWD […] Refondre 0008 si un second workspace
  hybride coaching + teach apparaît. » ; « Entrée unique > 7 jours →
  archivage ».
- **Pattern** : entrée échue, triage non lancé.
- **Raison** : dernière consolidation le 2026-10-02 ; aucun triage
  depuis l'ajout. L'entrée porte son propre déclencheur de réouverture,
  qui doit survivre à l'archivage. La command interdit de retirer une
  entrée à la main (« Ne jamais supprimer une entrée sans l'archiver »).
  La règle d'âge n'est touchée par aucun verdict de `L3-immunize.md`.
- **Confiance** : haute.
- **Action** :
  - **(a)** triage par `/immunize`, lancé par Greg au cycle du
    2026-12-26 (l'ordre du jour y prévoit déjà un passage par
    `/immunize`). C'est la vie normale de l'inbox, pas une modification
    de l'audit ;
  - **(b)** attendre la phase 3 et la command modifiée ;
  - **(c)** laisser l'entrée.
  - Recommandation : **(a)**.

## 5. Examinés et conservés

- **`feedback_one_point_per_turn`** : appliquée tout au long de l'audit ;
  le CLAUDE.md global n'en porte que le principe général.
- **`feedback_statistical_robustness`** : récente, appliquée aux
  effectifs de L3 et L4 ; la clause sur le « contexte x2 » se dit
  elle-même temporaire.
- **`project_converting_temperatures_keep`** : le dossier existe
  (`SKILL.md`, `evals/`) ; la recette de purge des sandboxes reste
  utile face au hook `block-rm-rf`.
- **`project_insights_routine`** : la routine tourne (issue #8 du
  2026-11-26). La ligne « Premier déclenchement » est de l'histoire,
  sans gêne.
- **`reference_wayfinder_skill`** et **`project_diagnosing_bugs_trial`** :
  rappels à déclencheur ; `tasks/wayfinder-analysis-2026-07.md` et
  `tasks/diagnosing-bugs-trial.md` existent ; la skill
  `diagnosing-bugs` n'est pas installée, comme la fiche le dit.
- **`user_dispersion_guardrails`** : préférence durable, sans doublon
  (un lien à corriger, ME8).
- **`MEMORY.md`, structure** : une ligne par fiche, sous les plafonds ;
  rien à changer hors des lignes des fiches touchées.
- **En-tête de l'inbox (l. 1-11)** : redit les règles de triage ;
  `immunize.md` l. 24 déclare que la matrice l'emporte sur lui
  (dérogation gardée au lot L3). Il reste exact après les verdicts M1 à
  M4.

## 6. Départage (D3)

| Modification | Impact (1-3) | Coût (1-3) | Risque (1-3) | Preuve | Vérifiable par |
|---|---|---|---|---|---|
| ME1 fiche unique sur le template | 2 | 1 | 1 | relevé (commandes) | commande (`gh repo view`, `ls`) |
| ME2 valeur d'`attribution` | 1 | 1 | 1 | relevé | commande (`jq`) |
| ME3 fiche réécrite à l'application | 2 | 1 | 1 | relevé | commande (`jq`), relecture de l'index |
| ME4 fiche réduite au hors-issue | 2 | 1 | 2 | documenté (Memory) ; relevé | cycle `/insights` suivant |
| ME5 statuts retirés des fiches | 2 | 1 | 1 | relevé | relecture de l'index |
| ME6 retrait de la fiche de concept | 1 | 1 | 1 | documenté (Memory) | relecture de l'index |
| ME7 promotion au CLAUDE.md global | 1 | 2 | 2 | heuristique | rien — **règle par défaut** |
| ME8 deux liens corrigés | 1 | 1 | 1 | relevé | commande (`grep`) |
| ME8 normalisation générale | 1 | 2 | 1 | heuristique | rien — **règle par défaut** |
| ME9 F4 versé à L6 | 2 | 1 | 1 | relevé | — (renvoi) |
| LI1 triage de l'entrée | 1 | 1 | 1 | relevé | lecture de l'inbox et de l'archive |

## 7. Verdicts de Greg

Un point par tour. Rien n'est appliqué avant la phase 3, sauf le triage
de l'inbox s'il est retenu (LI1).

| # | Verdict | Date |
|---|---|---|
| ME1 | **issue (a) retenue** : `project_cruft_template_path` et `project_dotfiles_ai_separation` sont fondues en une seule fiche. Elle porte la doctrine de routage (IA dans dotfiles, squelette de code dans le template), le chemin local `~/python-project-template-v2` et le nom réel du dépôt GitHub (`python-project-template`, privé). Sortent : la phrase sur le remote « éponyme », `scaffolds/python-uv/`. La phrase sur `claude/templates/` sort avec L7, pas avant. L'index perd une ligne. Application en phase 3 | 2026-12-22 |
| ME2 | **réécriture retenue** : deux phrases de `feedback_no_coauthor` (l. 14) sont réécrites. La clé `attribution` est nommée sans que sa valeur soit recopiée ; la date de revue est remplacée par son verdict (« atteint », 2026-11-29). La consigne « vérifier ce réglage d'abord » reste. Même correction sur la ligne d'index. Vérification : `jq` par clé, relecture de l'index. Application en phase 3 | 2026-12-22 |
| ME3 | **réécriture à l'application retenue** : `user_model_tier_strategy` et sa ligne d'index sont réécrites **dans le même pas que le changement de modèle par défaut** (contrainte d'ordre pour la phase 3), pas avant. Restent : Opus 5.5 par défaut à `high` et son motif, Fable 5.2 choisi exprès, jamais de `xhigh` enregistré, le piège de `/model` et `/effort`, E10. Sortent : « décidé, pas appliqué », la liste des épinglages (tenue par `L1-epinglages.md` §6), le renvoi au chantier. Vérification : `jq` par clé, relecture de l'index | 2026-12-22 |
| ME4 | **issue (a) retenue** : `feedback_insights_protocol` est réduite à ce que l'issue mensuelle ne porte pas : le déclencheur, l'étape 0 (lire le corps de l'issue d'abord), l'ordre du jour reconduit, la réponse figée en anglais au tour de `/insights`, le routage vers `tasks/insights-actions.md`, le motif de la règle d'une seule action. La grille, le top 3 et le gabarit de fiche restent dans l'issue seule. Le cycle du 2026-12-26 se joue avec la fiche actuelle. Vérification : le premier cycle `/insights` qui suit l'application. Application en phase 3 | 2026-12-22 |
| ME5 | **issue (a) retenue** : les quatre fiches du backlog d'adoption restent, comme rappels à déclencheur. Les instantanés de statut sortent de `reference_adoption_roadmap` (l. 24-40), de `project_aidd_framework_review` (l. 18-23) et de leurs lignes d'index, qui gardent le pointeur et les déclencheurs. La roadmap hors dépôt reste seule à tenir les statuts. Vérification : relecture de l'index. Application en phase 3. La revisite du repo Pocock (échéance « ~novembre-décembre 2026 ») est signalée à part, sans verdict | 2026-12-22 |
| ME6 | **issue (a) retenue** : `reference_tokens_vs_performance` et sa ligne d'index sont retirées. La note hors dépôt (`fiche-ponctuelle-memory-landscape.md`) reste ; les deux textes n'ont pas été comparés, Greg y jette un œil avant le retrait. La copie datée du dossier (T1) garde la fiche. Vérification : relecture de l'index. Application en phase 3 | 2026-12-22 |
| ME7 | **issue (a) retenue** : aucun changement. Les trois règles sans couverture globale (un point par tour, robustesse statistique, garde-fous contre la dispersion) restent en mémoire du projet. Aucune promotion au CLAUDE.md global sans comportement observé (`plan.md` §4). Déclencheur noté : au premier manquement relevé hors dotfiles, la leçon passe par `/immunize` | 2026-12-22 |
| ME8 | **issue (a) retenue** : les deux liens cassés sont corrigés (`[[one-point-per-turn-in-validation]]` dans `feedback_insights_protocol`, `[[reference-adoption-roadmap]]` dans `user_dispersion_guardrails`). Le frontmatter d'une fiche n'est normalisé que si elle est réécrite pour un autre constat ; les trois noms en titre y passent par ME1 et ME2. Pas de normalisation générale (règle par défaut de D3). Vérification : `grep` des liens contre les champs `name`. Application en phase 3 | 2026-12-22 |
| ME9 | **issue (a) retenue** : la fiche `project_f4_sql_style_pending` est gardée ; le flag F4 est versé à la liste des candidates de L6, où Greg tranche entre « acter l'omission » et « hook sqlfluff / dbt-checkpoint ». Le renvoi R4 de `L2-claude-md.md` suit F4 à L6. La fiche et sa ligne d'index se retirent une fois F4 tranché | 2026-12-22 |
| LI1 | **issue (a) retenue** : l'entrée du 2026-10-26 est triée par `/immunize`, lancé par Greg au cycle `/insights` du 2026-12-26, avec la command actuelle. Son déclencheur de réouverture (« un second workspace hybride coaching + teach ») doit survivre dans l'archive. Seule action du lot qui n'attend pas la phase 3 : c'est la vie normale de l'inbox. Vérification : lecture de l'inbox et de `tasks/lessons-archive.md` après le triage | 2026-12-22 |

### 7.1 Bilan pour la phase 3 (tous les verdicts sont rendus)

| Fichier | Changement à appliquer | Verdict |
|---|---|---|
| Dossier de mémoire entier | copie datée avant la première modification | T1 |
| `project_cruft_template_path`, `project_dotfiles_ai_separation` | fondues en une fiche ; la phrase sur `claude/templates/` sort avec L7 | ME1 |
| `feedback_no_coauthor` | deux phrases réécrites (l. 14) | ME2 |
| `user_model_tier_strategy` | réécrite **dans le même pas que le changement de modèle par défaut** | ME3 |
| `feedback_insights_protocol` | réduite au hors-issue ; lien corrigé | ME4, ME8 |
| `reference_adoption_roadmap`, `project_aidd_framework_review` | instantanés de statut retirés | ME5 |
| `reference_tokens_vs_performance` | retirée, après un coup d'œil de Greg à la note hors dépôt | ME6 |
| `user_dispersion_guardrails` | lien corrigé | ME8 |
| `MEMORY.md` | lignes des fiches touchées : une ligne en moins (ME1), une retirée (ME6), quatre sans état (ME2, ME3, ME5) | ME1 à ME6 |
| `project_f4_sql_style_pending` | rien ; retirée une fois F4 tranché à L6 | ME9 |
| Six autres fiches gardées | rien | §5, ME7 |
| `tasks/lessons-inbox.md` l. 14 | triage par `/immunize` au cycle du 2026-12-26, hors phase 3 | LI1 |

Ordre : la copie datée d'abord. ME3 suit le changement de modèle par
défaut ; la phrase de ME1 sur `claude/templates/` suit L7. Le reste n'a
pas de contrainte d'ordre. Après modification, l'index est relu en
entier (`plan.md` §5.2) : 14 lignes attendues pour 14 fiches, puis 13
une fois F4 tranché. Versé à L6 : le flag F4 (ME9).

**Le lot L5 est clos pour la phase 1 le 2026-12-22.**

## 8. Contrôle du rapport

Vérifié le 2026-12-22, par commande ou par relecture du fichier :

- nombre de fiches, de lignes, d'octets ; index contre fichiers ;
- `claude/settings.json`, par clé : `attribution`, `model`,
  `effortLevel` ; commits `60f5ce8` et `e973a00` ;
- dossiers `~/python-project-template` et `~/python-project-template-v2`
  présents ; `origin` du second ; `gh repo view` sur les deux noms ;
- `scaffolds/` absent, `claude/templates/` présent (4 fichiers) ;
- six issues de rappel, la dernière le 2026-11-26 ; titres du corps de
  l'issue #8 ;
- fichiers de `tasks/` cités par les fiches : présents ;
- `~/.claude/skills/converting-temperatures/` présent ;
  `claude/skills/diagnosing-bugs` absent ;
- date de `~/claude-audit-notes/adoption-roadmap.md` (2026-10-30) ;
- liens `[[…]]` contre les champs `name` ;
- dossier de mémoire hors de tout dépôt git ;
- textes cités des fiches et de l'inbox aux lignes annoncées.

Non vérifié, et dit comme tel dans les constats :

- l'usage réel des fiches (aucun transcript lu) ;
- le contenu de la roadmap d'adoption et de la note
  `fiche-ponctuelle-memory-landscape.md` (sondées par `grep -c`) ;
- l'identifiant et le réglage de la routine distante (aucun appel à
  l'outil) ;
- tout manquement aux règles de ME7 dans un autre dépôt ;
- la grille et le guide Memory, repris de `L0-lectures.md` §2 et §4.
