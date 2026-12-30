# Docker : passer entièrement à Engine — à faire après le rendu de `nova_shop`

Relevé du 2026-12-30. Rien n'a été modifié ce jour-là. **Condition : `nova_shop` est rendu**, prévu le
2027-01-06, plus tôt si possible.

**Déclencheur** : `remind-docker-engine.timer`, notification chaque jour à 9 h 30 (ou à la connexion suivante) dès que
`~/dotfiles-post-nova` est supprimé (fin de `nova_shop`), au plus tard le 2027-01-07 ; tant que Desktop est installé, puis pour l'étape 6. Il lit l'état du PC et ne modifie rien.

**Pour Claude, en ouvrant ce plan** : demander si `nova_shop` est rendu, revérifier les faits ci-dessous, puis avancer
étape par étape ; Greg lance lui-même les commandes `sudo`.

## Décisions (Greg, 2026-12-30)

- Garder Docker Engine seul, dans une configuration moderne et robuste, sans casser l'existant.
- `valid_tva` est achevé : ses verdicts VIES (volume de Desktop) sont abandonnés, sans export.

Reste à confirmer au moment d'agir : la désinstallation de Desktop et l'effacement de son disque.

## Faits vérifiés

- Engine 29.10.2, Compose 5.8.1, Buildx 0.39.1 : dernières versions du dépôt apt de Docker, déjà installées.
- Compose et Buildx utilisés sont pourtant ceux de Desktop (2.40.3 et 0.30.1). Ordre de recherche :
  `~/.docker/cli-plugins`, `/usr/lib/docker/cli-plugins` (Desktop), `/usr/libexec/docker/cli-plugins` (Engine).
  **Supprimer les liens de `~/.docker/cli-plugins` ne suffit pas** : le deuxième dossier prend le relais.
- Compose 5 calcule d'autres empreintes : au premier `up`, il **recrée les six conteneurs de `nova_shop`**
  (simulé par `--dry-run`). Les volumes nommés sont conservés.
- 12 fichiers Compose sur 13 valides en version 5 ; `learning-airflow-for-dbt/lab` échoue aussi en version 2 (`.env` absent).
- `credsStore: desktop` : sans cet outil, même un `pull` public échoue. Sans la ligne `credsStore`, il réussit.
  Seul identifiant enregistré : un registre Azure dont le nom ne se résout plus.
- Volumes de Desktop : rien à garder (`scraping` se recharge depuis `data/books.jsonl`, versionné).
- Journaux des conteneurs : pilote `json-file` sans limite de taille.

## Marche à suivre

### 1. Filet de sécurité

```bash
cd ~/Documents/de/nova_shop
ops/backup.sh full && ops/backup.sh snapshots && ops/check_restore.sh
cp -p ~/.docker/config.json ~/.docker/config.json.avant-engine
```

### 2. Retirer l'outil d'identifiants de Desktop

```bash
jq 'del(.credsStore) | del(.auths["acrnyctaxidevrjhg1l.azurecr.io"])' \
  ~/.docker/config.json.avant-engine > ~/.docker/config.json
docker pull hello-world          # doit réussir
```

`docker login` écrirait ensuite le mot de passe en base64 dans ce fichier : installer d'abord un gestionnaire
(`golang-docker-credential-helpers`, à évaluer ce jour-là).

### 3. Limiter les journaux des conteneurs

`/etc/docker/daemon.json` n'existe pas. Le créer avec :

```json
{ "log-driver": "local" }
```

Ce pilote limite et compresse les journaux de lui-même. Il ne vaut que pour les conteneurs créés ensuite :
la recréation de l'étape 5 l'appliquera.

```bash
sudo dockerd --validate --config-file /etc/docker/daemon.json
sudo systemctl restart docker    # coupe brièvement tous les conteneurs
```

### 4. Désinstaller Desktop

```bash
sudo apt remove docker-desktop   # lire la liste avant d'accepter : docker-desktop seul
find ~/.docker/cli-plugins -xtype l -print     # liens devenus morts
find ~/.docker/cli-plugins -xtype l -delete
docker context rm desktop-linux
docker compose version           # attendu : v5.x
docker buildx version            # attendu : sans « desktop »
```

`apt autoremove` proposera ensuite QEMU et ses dépendances : à lire avant d'accepter.

### 5. Relancer `nova_shop` avec Compose 5

```bash
cd ~/Documents/de/nova_shop
docker compose up -d --wait      # recrée les conteneurs, garde les volumes
ops/check_foundation.sh && ops/check_airflow.sh
```

**Jamais `docker compose down -v`** : `-v` efface les volumes.

### 6. Une semaine plus tard, si tout va bien

Effacer `~/.docker/desktop` (19 Go, irréversible) et `~/.docker/config.json.avant-engine`.
**Ne pas effacer `~/.docker`** : il contient aussi `sbx` et la configuration courante.

Puis retirer le rappel, qui se sera désactivé de lui-même au passage suivant :

```bash
systemctl --user disable --now remind-docker-engine.timer
rm ~/.config/systemd/user/remind-docker-engine.{service,timer}
git rm scripts/remind-docker-engine.{sh,service,timer}
```

## Retour en arrière

- Avant l'étape 4 : remettre `config.json.avant-engine` en place, supprimer `/etc/docker/daemon.json`, redémarrer Docker.
- Après l'étape 4 : réinstaller le paquet Desktop ; son disque est intact jusqu'à l'étape 6.

## Lien avec Ubuntu 24.04

Les volumes d'Engine sont dans `/var/lib/docker`, sur la partition système : une réinstallation propre les efface,
même en gardant `/home`. Avant : `ops/backup.sh full` et `ops/backup.sh snapshots`, dont les fichiers sont dans `/home`.
