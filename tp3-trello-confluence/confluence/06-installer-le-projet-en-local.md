# Installer le projet en local

Cette page permet de lancer RoomBook sur son poste en moins de 15 minutes.

> [!NOTE]
> **Prérequis**
>
> - Git 2.40 ou plus récent : `git --version`
> - Docker Desktop, ou Docker Engine avec Compose v2 : `docker compose version`
> - Le port 8000 libre
> - Un accès au dépôt GitHub

## 1. Cloner le dépôt

```bash
git clone https://github.com/Eljazou/roombook.git
cd roombook
```

## 2. Créer le fichier de configuration

```bash
cp .env.example .env
```

Ouvrir ensuite `.env` et remplacer les valeurs d'exemple par les siennes.

> [!CAUTION]
> **Secrets**
>
> Ne jamais committer le fichier `.env`, un mot de passe, un jeton ou une clé privée. Seul `.env.example`, avec des valeurs factices, est versionné. Un secret poussé par erreur doit être changé tout de suite : le supprimer dans un nouveau commit ne l'efface pas de l'historique.

## 3. Lancer l'application et sa base de données

```bash
docker compose up -d --build
docker compose ps
```

Attendre que les services `proxy`, `api`, `db` et `cache` soient affichés `healthy`.

## 4. Vérifier que tout fonctionne

```bash
curl http://localhost:8000/sante
curl http://localhost:8000/salles
```

La première commande répond `{"statut":"ok"}`. La seconde renvoie la liste des salles.

## 5. Arrêter l'application

```bash
docker compose down
```

Les données sont conservées. L'option `-v` les supprime.

## Problèmes fréquents

<details>
<summary>Voir les erreurs courantes</summary>

| Message | Cause | Solution |
|---|---|---|
| `port is already allocated` | Un autre programme utilise le port | Arrêter ce programme ou changer le port publié |
| `variable is not set` | `.env` absent ou incomplet | Reprendre l'étape 2 |
| `password authentication failed` | Mot de passe changé après la création de la base | `docker compose down -v`, puis étape 3 (efface les données locales) |
| `Cannot connect to the Docker daemon` | Docker n'est pas démarré | Lancer Docker Desktop |
| Code modifié sans effet | Image non reconstruite | `docker compose up -d --build` |

</details>

Test de la procédure par un coéquipier : `À faire`
