# TP 4 : Docker, commandes de base et Docker Hub

Module DevOps, Pr. Imane Chlioui

**Environnement des sorties :** PC Windows, Docker Desktop 4.97.0 (moteur 29.9.2, WSL 2), le 24 décembre 2026. La répétition sur registre local et les sorties texte de l'exercice 19 (partie 6) viennent d'une machine Linux de test. Sur les captures du PC, la barre de favoris est masquée. Les sorties complètes sont dans [`sorties/`](sorties/).

| Exercices | État |
|---|---|
| 1 à 11, 20 | exécutés |
| 16 (compte et jeton) | compte `abdessamademsi` ; jeton `tp-devops` créé |
| 17 (commit, tag, push) | fait, image publique |
| 19 (image d'un camarade) | fait avec l'image de `achraal`, sur le PC et sur une machine Linux de test |
| 12 à 15, 18 | absents de l'énoncé |

## Partie 1 : premiers pas

**Ex. 1.** `docker version` affiche une partie Client et une partie Server, donc le démon est bien démarré. Le client est en `windows/amd64` et le serveur en `linux/amd64` : sous Windows, le démon tourne dans WSL 2. [Sortie](sorties/ex01.txt)

**Ex. 2.** `docker run hello-world` : l'image n'est pas présente en local (`Unable to find image 'hello-world:latest' locally`). Le démon la télécharge, crée le conteneur, l'exécute et renvoie sa sortie au client. [Sortie](sorties/ex02.txt)

## Partie 2 : les images

**Ex. 3.** [Sortie](sorties/ex03.txt)

```
$ docker images
IMAGE                ID             DISK USAGE   CONTENT SIZE
hello-world:latest   8c1bdbe92e92       25.9kB         9.49kB
nginx:alpine         25a0ee122bb0        103MB         29.7MB
nginx:latest         d7651a0bea49        244MB         66.9MB
```

- `nginx` équivaut à `docker.io/library/nginx:latest` : registre, compte et tag par défaut.
- La variante `alpine` occupe moins de la moitié de la place de `latest`.
- Les tailles diffèrent de l'énoncé (~50 Mo et ~190 Mo). Cette version de Docker affiche deux colonnes : `CONTENT SIZE` (contenu compressé) et `DISK USAGE` (contenu compressé et décompressé).

**Ex. 4.** Champs relevés dans `docker image inspect nginx:alpine` : [Sortie](sorties/ex04.txt)

| Champ | Valeur | Rôle |
|---|---|---|
| `Cmd` | `nginx -g "daemon off;"` | commande par défaut ; nginx reste au premier plan, sinon le conteneur s'arrêterait |
| `ExposedPorts` | `80/tcp` | port documenté ; il n'est pas publié sans `-p` |
| `Env` | `PATH`, `NGINX_VERSION=1.31.11`, etc. | variables d'environnement du conteneur |

`docker history` montre une ligne par instruction du Dockerfile. Seules celles qui modifient des fichiers (`ADD`, `COPY`, `RUN`) ont une taille ; `ENV`, `CMD` et `EXPOSE` font 0 octet. `nginx:latest` a ensuite été supprimée avec `docker rmi`.

## Partie 3 : les conteneurs

**Ex. 5.** Commandes lancées en une seule fois avec `docker run --rm ubuntu:24.04 bash -xc "…"`, sans session interactive `-it`. `ps aux` ne liste que `bash` (PID 1) et `ps` : le conteneur ne voit pas les processus de l'hôte. `hostname` renvoie l'identifiant du conteneur. Avec `--rm`, il disparaît à la fin. [Sortie](sorties/ex05.txt)

**Ex. 6.** nginx tourne en arrière-plan. `0.0.0.0:8080->80/tcp` relie le port 8080 de l'hôte au port 80 du conteneur, et la page « Welcome to nginx! » répond. [Sortie](sorties/ex06.txt)

**Ex. 7.** Chaque requête HTTP ajoute une ligne au journal (`"GET / HTTP/1.1" 200`). Au repos, le conteneur utilise environ 13 Mio de mémoire. [Sortie](sorties/ex07.txt)
Options `--tail 5` et `--no-stream` utilisées ici à la place de l'affichage continu.

**Ex. 8.** Après modification de `index.html` avec `docker exec` : [Sortie](sorties/ex08.txt)

```
$ curl -s http://localhost:8080
<h1>Bonjour depuis mon conteneur</h1>
```

![Page modifiée sur le port 8080](captures/page-web-8080.png)

`exec` agit dans le conteneur existant, alors que `run` en crée un nouveau.

**Ex. 9.** L'énoncé utilise `web2` sans le créer. Il a donc été lancé avec `docker run -d --name web2 -p 8081:80 nginx:alpine`. [Sortie](sorties/ex09.txt)

| Commande | Résultat |
|---|---|
| `docker stop web2` | absent de `docker ps`, `Exited (0)` dans `docker ps -a` |
| `docker start web2` | le même conteneur redémarre |
| `docker rm web2` | refusé : `container is running` |
| `docker rm -f web2` | arrêté puis supprimé |

## Partie 4 : volumes

**Ex. 10.** Le fichier écrit dans `essai` n'existe pas dans un nouveau conteneur (`No such file or directory`) : la couche d'écriture est propre à chaque conteneur et disparaît avec lui. [Sortie](sorties/ex10.txt)

**Ex. 11.** Avec le volume `donnees`, un autre conteneur relit bien le texte écrit par le premier (`note persistante`). Le volume est stocké hors des conteneurs, dans `/var/lib/docker/volumes/donnees/_data`, et leur survit. [Sortie](sorties/ex11.txt)

## Partie 6 : partager sur Docker Hub

**Ex. 17, corrections de l'énoncé.** `docker commit` donne déjà son nom à l'image. La ligne `docker tag monapp:1.1 …` est donc inutile (et `monapp` vient d'un exercice absent). L'espace dans `etudiant-a/ nginx-perso:1.0` est à retirer.

**Commit sur le PC :** `docker commit -m "Page d'accueil personnalisée" web nginx-perso:1.0` ajoute une couche de 81,9 ko au-dessus de `nginx:alpine`. [Sortie](sorties/ex17.txt)

**Répétition sur un registre local** (`registry:2`, port 5000), sans Docker Hub : [Sortie](sorties/ex17-19-repetition-locale.txt)

1. `docker commit` ajoute une seule couche (65,5 ko) au-dessus de `nginx:alpine`.
2. `docker push` envoie l'image au registre.
3. Après suppression de l'image locale, `docker run` la télécharge de nouveau. Seule la couche modifiée est transférée, les autres sont `Already exists`.
4. La page servie sur le port 8083 est bien « Bonjour depuis mon conteneur ».

`docker commit` convient à une démonstration, mais ne garde pas la trace des modifications. Un Dockerfile est reproductible (TP 5).

**Ex. 16.** Le push a utilisé la session déjà ouverte dans Docker Desktop, sans `docker login`. L'énoncé signale cette possibilité. Le jeton `tp-devops` a été créé ensuite, le 28 décembre. Il permet de limiter les droits et peut être révoqué sans changer le mot de passe. Il n'est enregistré dans aucun fichier du dépôt.

**Image publiée :** [abdessamademsi/nginx-perso:1.0](https://hub.docker.com/r/abdessamademsi/nginx-perso) (publique). [Sortie du push](sorties/ex17-push.txt)

Vérification depuis une autre machine, sans connexion à Docker Hub : [Sortie](sorties/ex19-verification-pull.txt)

- L'image se télécharge, avec le même digest que celui du push.
- Cette machine n'a pas d'IPv6, et nginx s'y arrête : `socket() [::]:80 failed (97: Address family not supported by protocol)`. Au premier démarrage sur le PC, le script d'entrée de l'image nginx avait ajouté l'écoute IPv6 à la configuration, et `docker commit` a figé cette modification.
- Une fois la ligne IPv6 retirée au lancement, la page « Bonjour depuis mon conteneur » s'affiche.

![Page de l'image sur Docker Hub](captures/docker-hub.jpg)

`docker commit` enregistre donc tout l'état du conteneur, y compris des réglages propres à la machine.

**Ex. 19, image du camarade :** [achraal/nginx-perso:1.0](https://hub.docker.com/r/achraal/nginx-perso), lancée sur le port 8083. [Sortie](sorties/ex19.txt)

- Sur le PC, `docker run -d --name voisin-web -p 8083:80 achraal/nginx-perso:1.0` suffit : la page s'affiche (capture ci-dessous).
- L'image est téléchargée automatiquement par `docker run`.
- Sur la machine de test sans IPv6, lancée telle quelle, elle s'arrête avec la même erreur que la mienne : elle a aussi été créée avec `docker commit`.
- Une fois la ligne IPv6 retirée, elle répond `200 OK` et affiche la même page, puisque le TP fait écrire le même texte à tout le monde. `Last-Modified: Fri, 13 Nov 2026` montre qu'il s'agit bien de son image.

![Page du camarade sur le port 8083](captures/page-camarade-8083.png)

Les lignes `monapp` de l'énoncé dépendent d'un exercice absent et n'ont pas été faites.

## Partie 7 : nettoyage

**Ex. 20.** Conteneurs `tp4-hello`, `web2`, `essai` et volume `donnees` supprimés. Le conteneur `web` a été conservé. `web-dev`, `serveur` et le réseau `labo` viennent d'exercices absents, donc rien à supprimer pour eux. [Sortie](sorties/ex20.txt)
