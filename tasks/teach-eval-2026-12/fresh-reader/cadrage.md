# Essai du relecteur neuf — critères figés avant lancement

> 2026-12-29. Accord de Greg le même jour. Suite de `../etapes-3-4-bilan.md`.

## Question
Une étape de relecture par un sous-agent qui n'a pas vu la session trouve-t-elle les défauts graves, et
la session les corrige-t-elle bien ?

## Protocole
- **Leçons** : les 26 leçons de la campagne qui ont au moins un G1 confirmé (30 G1), plus 4 leçons
  sans aucun défaut signalé, tirées au hasard (graine 20261229).
- **Session** : `/teach` avec le texte candidat (`skills-fresh/`), Opus 5.6 à `high`, dans une copie de
  l'espace de travail tel que livré. La demande dit seulement que les points 1 à 6 sont faits et qu'il
  reste le point 7. Elle ne parle ni de test, ni de défaut connu.
- **Contrôle** : un agent neuf reçoit l'avant, l'après, la différence et les G1 connus.

## Critères
- **Adopter** si au moins 15 des 30 G1 connus sont `fixed` **et** si aucun G1 nouveau n'est introduit.
  `partial` compte comme non corrigé.
- **Abandonner** sinon, sans deuxième version ni nouvelle campagne.
- Tout G1 nouveau annoncé est revérifié avant de conclure.
- Plafond : 60 USD, contrôle compris. Plus de lancement au-delà. (40 USD au départ ; relevé avec
  Greg le 2026-12-29, après le passage à blanc à 1,89 USD par leçon et avant les 29 autres. Les
  critères n'ont pas changé.)
- La leçon du passage à blanc (`rest-apis-2-old-r1`) compte dans les 30 : ni le texte candidat ni la
  consigne de contrôle n'ont changé depuis. Seul le pilote a été corrigé, il coupait le sous-agent.

## Limites connues d'avance
- La session n'a pas écrit la leçon : elle défendra peut-être moins son texte qu'une vraie session.
- Les G1 connus ont été trouvés par des relecteurs du même modèle : le taux trouvé ici est un maximum.
- L'essai ne mesure pas le taux de défauts des futures leçons.
