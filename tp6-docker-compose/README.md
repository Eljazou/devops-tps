# TP Docker Compose : exercices 1 à 8

Relevés obtenus sous Linux avec Docker 29.10.2 et Compose 5.8.1, le 24 décembre 2026.
Les identifiants de conteneurs et les durées seront différents sur un autre poste.
L’énoncé ne contient pas d’exercice 9. L’exercice 10 est dans un dépôt séparé :
<https://github.com/Eljazou/roombook>.

Le `compose.yaml` de chaque dossier est la version finale. Les versions intermédiaires
sont dans `etapes/` et se lancent depuis le dossier de l'exercice :

```bash
docker compose --project-directory . -f etapes/compose-v1.yaml up -d
```

## Exercice 1 : premier fichier
`up -d` crée le réseau `ex1_default` et le conteneur `ex1-web-1` ; la page d'accueil de
nginx répond sur le port 8080. `down` supprime le conteneur et le réseau.

## Exercice 2 : cycle de vie
1. Oui, la modification de `site/index.html` est visible sans redémarrage : le dossier est
   monté dans le conteneur, pas copié dans l'image. Le montage `:ro` interdit d'y écrire
   depuis le conteneur (`Read-only file system`).
2. Après passage à `8081:80`, `up -d` affiche `Recreate` puis `Recreated` : les ports d'un
   conteneur sont fixés à sa création. Le site répond sur 8081 et plus sur 8080.
3. Sans changement, `up -d` affiche `Running` : Compose compare la configuration à l'existant.

## Exercice 3 : deux services
`SELECT * FROM salles;` renvoie Amphi A (200) et Salle 12 (40). Adminer joint la base avec le
nom `db`, car Compose crée un réseau où chaque nom de service est résolu en adresse.

## Exercice 4 : volume
- Sans volume nommé, après `down` puis `up -d` : `ERROR: relation "salles" does not exist`.
- Avec `pgdata`, les deux lignes sont conservées. Le nom réel du volume est `ex3_pgdata`
  (nom du projet, puis nom du volume).
- Après `down -v`, le volume est supprimé et la même erreur revient.

## Exercice 5 : fichier .env
Créer le fichier avec `cp .env.example .env`, puis changer les valeurs.

- `docker compose config` affiche les valeurs du `.env` à la place des variables, mot de passe
  compris : ne pas partager cette sortie.
- Sans `ADMINER_PORT`, le port est 8080 : `${ADMINER_PORT:-8080}` donne la valeur par défaut
  quand la variable est absente ou vide.
- Sans `down -v`, le nouveau mot de passe est refusé (`password authentication failed for user
  "etudiant"`) : PostgreSQL ne lit `POSTGRES_PASSWORD` qu'à la création de la base. Après
  `down -v`, la connexion réussit.

## Exercice 6 : construire ses images
Le compteur passe de 1 à 2 entre deux appels. L'image `compteur-api:1.0` fait 204 Mo.

1. Après modification du message, `up -d` seul ne change rien : l'image n'est pas reconstruite.
2. Avec `--build`, le nouveau message apparaît. `WORKDIR`, `COPY requirements.txt` et
   `pip install` sont `CACHED` ; seules les étapes à partir de `COPY . .` sont refaites.
3. Après `down` puis `up -d`, le compteur repart à 1 : Redis n'a pas de volume nommé,
   ses données disparaissent avec le conteneur.

## Exercice 7 : santé et redémarrage
1. `cache` passe à `Healthy` avant le démarrage de `api`.
2. Les deux services sont `(healthy)` après environ 17 secondes.
3. `docker compose exec api kill 1` échoue : `exec: "kill": executable file not found in $PATH`.
   L'image slim n'a pas de programme `kill`, seulement la commande interne du shell. Il faut :

   ```bash
   docker compose exec api sh -c "kill 1"
   ```

   L'API repart aussitôt : `Up Less than a second (health: starting)`, avec un `RestartCount`
   de 1. C'est l'effet de `restart: unless-stopped`.

## Exercice 8 : reverse proxy et réseaux
- `localhost:8000` répond ; `localhost:5000` est refusé, l'API n'étant plus publiée.
- Depuis le proxy, `http://api:5000/sante` renvoie `{"statut":"ok"}`.
- `ping cache` depuis le proxy : `bad address 'cache'`. Le proxy est sur `frontend` et Redis sur
  `backend` : sans réseau commun, le nom n'est pas résolu.
- `docker network ls` montre `ex6_frontend` et `ex6_backend`.
- L'énoncé abrège les healthchecks de cette version avec la mention « inchangé » : `timeout`
  et `retries` de l'exercice 7 sont donc conservés.

## Exercice 10 : recette du projet RoomBook

Code : <https://github.com/Eljazou/roombook>.
Image : `abdessamademsi/roombook-api:1.0` sur Docker Hub.

Tests faits le 24 décembre 2026 sur le PC Windows (Docker Desktop) :

| Test | Résultat obtenu |
|---|---|
| Démarrage | proxy, api, db et cache sont `healthy` |
| Fonctionnement | trois salles, compteur de visites à 1 puis 2 |
| Isolation | `ping db` depuis le proxy : `bad address 'db'` |
| Ports | `localhost:5000` : connexion refusée |
| Persistance | après `down` puis `up -d` : trois salles conservées, compteur à 3 |
| Mise à l'échelle | 60 appels répartis 16 / 24 / 20 sur trois conteneurs, compteur partagé |
| Profil | Adminer accessible, connexion à `db` réussie |

Adminer a été testé sur le port 18080, car un autre conteneur occupait 8080.

**Partage.** Le 28 décembre 2026, sur une machine Linux autre que le PC de développement :
clone du dépôt, création du `.env`, puis `docker compose up -d`. L'image a été téléchargée
depuis Docker Hub, les quatre services sont `healthy` et `/salles` renvoie les trois salles.
Le dépôt était encore privé et le clone a été fait avec un accès autorisé.
Le dépôt est public depuis le 28 décembre 2026.

**Partage sur la machine du binôme : en attente** (binôme indisponible).

| À relever | Résultat |
|---|---|
| Date et système | à compléter |
| `docker compose ps` : quatre services `healthy` | à compléter |
| `/salles` : trois salles affichées | à compléter |
