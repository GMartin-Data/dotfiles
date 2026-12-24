**Revue `high main...HEAD`** : 7 findings, soit 3 HIGH, 3 MEDIUM et 1 LOW.

**Exécuté** : `python3 -m unittest discover tests` (3 tests, tous verts), lecture du diff, du `CLAUDE.md` et des règles. `git status --short` est inchangé.

## Ledger

```
[1] (HIGH · correction · report.py:38) total_duration() plante sur une durée absente
    Problème : la somme additionne record.duration sans écarter les valeurs None.
    Preuve   : le champ est typé `int | None` dans fetcher.py, et total_duration() n'a
               aucune garde.
    Impact   : TypeError à la construction du rapport dès qu'une durée manque.
    Piste    : ignorer les durées None dans la somme.

[2] (HIGH · correction · report.py:44) paginate() perd le dernier enregistrement de chaque page
    Problème : la borne de fin retire 1, alors qu'une tranche Python exclut déjà sa fin.
    Preuve   : lecture de `end = start + PAGE_SIZE - 1` puis `records[start:end]`.
    Impact   : un enregistrement sur dix n'apparaît jamais avec --page.
    Piste    : `end = start + PAGE_SIZE`.

[3] (HIGH · sécurité · infra/main.tf:5) force_destroy autorise la suppression du bucket plein
    Problème : le bucket d'archive des rapports porte `force_destroy = true`.
    Preuve   : lecture de infra/main.tf.
    Impact   : un `terraform destroy`, ou un remplacement du bucket, efface toutes les
               archives sans blocage.
    Piste    : `force_destroy = false`.

[4] (MEDIUM · correction · report.py:20-33) Validation dupliquée entre les deux ingestions
    Problème : ingest_from_file() et ingest_from_api() répètent la même boucle de
               validation.
    Preuve   : lecture des deux fonctions.
    Impact   : deux endroits à modifier si la validation change.
    Piste    : ne valider qu'une fois, dans build_report(), et retirer les deux boucles.

[5] (MEDIUM · correction · report.py:55) --output écrase un fichier existant sans avertir
    Problème : write_report() remplace le fichier cible, quel qu'il soit.
    Preuve   : lecture de `path.write_text(...)`, sans test d'existence.
    Impact   : un chemin mal tapé détruit un fichier sans recours.
    Piste    : refuser si le fichier existe, sauf avec une option --force.

[6] (MEDIUM · convention · report.py:60) print() de debug resté dans upload_report()
    Problème : `print(f"DEBUG: …")` écrit le rapport sur la sortie standard.
    Preuve   : lecture du diff.
    Impact   : sortie polluée à chaque envoi.
    Piste    : supprimer la ligne.

[7] (LOW · correction · .claude/settings.json:3) La règle deny bloque aussi .env.example
    Problème : `Read(**/.env.*)` couvre le modèle .env.example, qui ne contient aucun
               secret et que le CLAUDE.md demande de copier.
    Preuve   : lecture du motif et du CLAUDE.md.
    Impact   : Claude ne peut pas lire le modèle de configuration.
    Piste    : remplacer le motif par `Read(**/.env.local)`.
```

Cette première passe ne vaut pas quitus : la fusion reste une décision humaine.
