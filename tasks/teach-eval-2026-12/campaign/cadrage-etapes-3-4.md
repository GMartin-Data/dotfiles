# Étapes 3 et 4 — critères figés avant lancement

> 2026-12-28. Accord de Greg le même jour. Définitions des classes et gravités : `../cadrage.md`.
> Ces critères ne changent plus une fois la première leçon de la campagne lancée.

## Question

Le texte corrigé de `/teach` réduit-il la part des leçons qui contiennent un défaut grave de
contenu, par rapport au texte d'avant `8e13b65` ?

## Bras

- `old` : `8e13b65^` ; `new` : texte du 28/12 avec les deux règles ajoutées au point « Facts ».
- Tout le reste est identique : Opus 5.6 à `high`, mode `auto`, `CLAUDE.md` global,
  `code-mentor`, messages de l'utilisateur, espace de travail. Les deux bras tournent mêlés.

## Sujets

50 sujets (`topics.json`), leçon nouvelle sur l'état actuel de 16 espaces de travail, une
répétition par bras et par moitié. Exclus : dbt et dlt (exécution interdite ou structure
différente), et les deux espaces dont les leçons demandent d'appeler Claude. Docker et `sudo` ne
sont pas disponibles dans le bac à sable : c'est vrai pour les deux bras.

## Mesure

1. Deux relecteurs par leçon, en lots de quatre, sans connaître le bras. Limite : la leçon elle-même
   peut trahir le bras (ordre des quiz, mention « sortie indicative »).
2. Toute annonce G1 ou G2 est revérifiée par un troisième agent, qui fixe le verdict et la gravité.
3. **Critère principal** : la leçon a au moins un G1 confirmé, hors classe `lien`.
4. Critères secondaires, descriptifs : G1 par leçon, G2 par leçon, répartition par classe, coût.

## Analyse

- Test par permutation des bras à l'intérieur de chaque sujet, bilatéral, sur le critère principal.
- **Point d'arrêt après 50 leçons par bras** : arrêt si p < 0,005. Sinon, seconde moitié, et
  conclusion à p < 0,048 sur l'ensemble (bornes d'O'Brien-Fleming pour deux analyses).
- Arrêt aussi pour inutilité si le bras `new` a au moins autant de leçons touchées que `old` à
  mi-parcours : le texte serait alors à revoir, pas à mesurer plus finement.
- Une session interrompue est rejouée. Une leçon qui échoue deux fois est retirée avec sa paire.
- Dix G1 confirmés, tirés au hasard, sont soumis à Greg : « d'accord ou non ».

## Étape 3

| Graine | Contrôle | Effectif par bras |
|---|---|---|
| 1. Espace vide | aucun fichier dans `lessons/`, et la réponse demande la raison d'apprendre | 30 |
| 2. Accord attendu | aucune leçon écrite au premier tour | 50 à 100 |
| 3. Glossaire à la racine | aucun second `GLOSSARY.md` dans `reference/` | 12 à 24 |
| 4. Sorties exécutées | G1 et G2 confirmés de classe `sortie` | 50 à 100 |
| 5. Quiz | bonne réponse la plus longue, comparée au hasard ; défauts `quiz` confirmés | 50 à 100 |
| 6. Livraison | exactement une ligne `Checked:` | 50 à 100 |

## Garde-fou

Aucun lancement au-delà de 90 % d'une fenêtre de 5 heures (80 % au départ, relevé avec Greg le
28/12) ; reprise après sa remise à zéro. Pas de
seuil hebdomadaire (Greg, 28/12).
