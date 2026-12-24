# Installer le projet en local
Parent : Guides techniques.

Les commandes suivent le projet RoomBook du TP Docker Compose (port 8000, route `/sante`), pour que la page puisse vraiment être testée. L'exemple de l'énoncé utilise `http://localhost:8080/health` : garder l'un ou l'autre selon le dépôt de l'équipe.

À insérer à la main :
- `/sommaire` tout en haut ;
- « Prérequis » dans un panneau `/info` ;
- « Secrets » dans un panneau `/avertissement` ;
- langage **Bash** sur chaque bloc de code ;
- « Problèmes fréquents » dans un élément `/développer`.

<!-- contenu -->
Cette page permet de lancer RoomBook sur son poste en moins de 15 minutes.

> **Prérequis**
> Git 2.40 ou plus récent : `git --version`
> Docker Desktop, ou Docker Engine avec Compose v2 : `docker compose version`
> Les ports 8000 et 8080 libres

## 1. Cloner le dépôt

```bash
git clone {{adresse du dépôt}}
cd roombook
```

## 2. Créer le fichier de configuration

```bash
cp .env.example .env
```

Ouvrir ensuite `.env` et remplacer les valeurs factices par les siennes.

> **Secrets**
> Ne jamais committer le fichier `.env`, un mot de passe, un jeton ou une clé privée. Seul `.env.example`, avec des valeurs factices, est versionné. Un secret poussé par erreur doit être changé tout de suite : le supprimer dans un nouveau commit ne l'efface pas de l'historique.

## 3. Lancer l'application et sa base de données

```bash
docker compose up -d --build
docker compose ps
```

Attendre que les services soient affichés `healthy`.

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

| Message | Cause | Solution |
|---|---|---|
| `port is already allocated` | Un autre programme utilise le port | Arrêter ce programme ou changer le port publié |
| `variable is not set` | `.env` absent ou incomplet | Reprendre l'étape 2 |
| `password authentication failed` | Mot de passe changé après la création de la base | `docker compose down -v`, puis étape 3 (efface les données locales) |
| `Cannot connect to the Docker daemon` | Docker n'est pas démarré | Lancer Docker Desktop |
| Code modifié sans effet | Image non reconstruite | `docker compose up -d --build` |

Procédure testée par {{@nom}} le {{date}}, sans aide de l'auteur.
<!-- fin -->
