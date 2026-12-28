# TP 5 : Écrire de bons Dockerfiles

Mesures relevées le 24 décembre 2026 sous Linux avec Docker 29.10.2, sauf les images Debian de l'exercice 6 (voir plus bas). Les temps et les tailles varient selon la machine et la version des images.

| Dossier | Sujet |
|---|---|
| `ex1` | Site statique nginx |
| `ex2` | CMD, ENTRYPOINT, formes exec et shell |
| `ex3` | ARG et ENV |
| `ex4` | Ordre des instructions et cache, puis `.dockerignore` (exercice 5) |
| `ex6` | Réduire la taille d'une image |

Les commandes sont écrites pour bash (Git Bash ou WSL sous Windows, car `time` n'existe pas dans PowerShell).

## Exercice 1 : page web statique

```bash
cd ex1
docker build -t monsite:1.0 .
docker run -d --name site -p 8080:80 monsite:1.0
curl -i http://localhost:8080
docker image inspect --format "{{.Config.Labels}}" monsite:1.0
docker history monsite:1.0
docker rm -f site
```

La page répond `200 OK` et le label `org.opencontainers.image.authors` apparaît dans l'image.

**Pourquoi nginx démarre-t-il sans CMD ni ENTRYPOINT ?** Ces instructions sont héritées de l'image de base. `docker history` montre dans les couches de `nginx:alpine` :

```
CMD ["nginx" "-g" "daemon off;"]
ENTRYPOINT ["/docker-entrypoint.sh"]
```

**Le site est-il accessible sans `EXPOSE 80` ?** Oui, `Dockerfile.sans-expose` répond aussi `200`. Ce test seul ne prouve pas tout, car `nginx:alpine` déclare déjà `EXPOSE 80` et l'image finale en hérite. Deux vérifications complètent la réponse :

- un serveur lancé depuis `python:3.12-alpine`, qui n'a aucun EXPOSE, répond `200` avec `-p 8081:8000` ;
- `monsite:1.0` lancé sans `-p` ne publie aucun port (`docker port` est vide).

EXPOSE est donc une documentation du port écouté. C'est `-p` qui publie le port.

## Exercice 2 : CMD, ENTRYPOINT, exec et shell

```bash
cd ex2
docker build -t salut:cmd   -f Dockerfile.cmd .
docker build -t salut:entry -f Dockerfile.entry .
docker build -t ping:shell  -f Dockerfile.shell .
docker build -t ping:exec   -f Dockerfile.exec .
```

| Commande | Sortie |
|---|---|
| `docker run --rm salut:cmd` | `Bonjour le monde` |
| `docker run --rm salut:cmd date` | la date : CMD est remplacée |
| `docker run --rm salut:entry` | `Bonjour le monde` |
| `docker run --rm salut:entry les ingénieurs` | `Bonjour les ingénieurs` : les arguments remplacent CMD et s'ajoutent à ENTRYPOINT |

### Forme exec ou forme shell

L'énoncé supprime un conteneur `p2` sans le créer. `Dockerfile.exec` a été ajouté pour faire la comparaison.

```bash
docker run -d --name p1 ping:shell
docker run -d --name p2 ping:exec
docker exec p1 ps
docker exec p2 ps
time docker stop p1
time docker stop p2
docker rm -f p1 p2
```

| Cas | PID 1 | Durée de `docker stop` | Code de sortie |
|---|---|---|---|
| Forme shell | `ping localhost` | 10,1 s | 137 |
| Forme exec | `ping localhost` | 10,1 s | 137 |
| Forme shell avec `--init` | `docker-init` | 0,3 s | 143 |
| Forme exec avec `--init` | `docker-init` | 0,3 s | 143 |
| Forme exec, `--stop-signal SIGINT` | `ping localhost` | 0,3 s | 0 |
| `sh -c 'ping localhost; echo fin'`, `--stop-signal SIGINT` | `sh -c ...` | 10,7 s | 137 |

Ici, les deux formes se comportent de la même façon, et cela s'explique :

- la commande configurée est bien `/bin/sh -c "ping localhost"` en forme shell, mais le shell d'Alpine se remplace lui-même par `ping` quand la commande est unique ;
- `ping` devient donc le PID 1 dans les deux cas. Or le noyau ignore SIGTERM pour un PID 1 qui n'a pas prévu de le traiter. Docker attend 10 s puis envoie SIGKILL (137 = 128 + 9).

La différence apparaît quand le shell reste PID 1, comme sur la dernière ligne : il ne transmet pas le signal à `ping`, alors que la forme exec s'arrête en 0,3 s avec le même signal.

**Conclusion :** la forme exec garantit que l'application est le PID 1 et reçoit les signaux, sans dépendre du shell. Il faut aussi que l'application traite SIGTERM, ou lancer le conteneur avec `--init`. Docker signale d'ailleurs la forme shell à la construction (`JSONArgsRecommended`).

## Exercice 3 : ARG et ENV

```bash
cd ex3
docker build -t params:1 .
docker run --rm params:1
docker build -t params:2 --build-arg ALPINE_VERSION=3.19 --build-arg BUILD_DATE=2026-11-12 .
docker run --rm params:2
docker run --rm -e APP_ENV=recette params:2
```

| Exécution | Environnement | Message | Alpine |
|---|---|---|---|
| `params:1` | production | Image construite le inconnue | 3.20.10 |
| `params:2` | production | Image construite le 2026-11-12 | 3.19.9 |
| `params:2` avec `-e APP_ENV=recette` | recette | Image construite le 2026-11-12 | 3.19.9 |

`docker run --rm params:2 env` affiche `APP_ENV` et `APP_MESSAGE`, mais pas `BUILD_DATE` : un ARG n'existe que pendant la construction. Sa valeur survit ici parce qu'elle a été recopiée dans un ENV.

ARG sert à paramétrer la construction, ENV à configurer l'exécution. Aucun des deux ne convient à un secret : un ENV se lit dans l'image et un ARG peut rester visible dans `docker history`.

## Exercice 4 : ordre des instructions et cache

```bash
cd ex4
docker build -t api:lent -f Dockerfile.lent .
docker build -t api:rapide .
# modifier le message dans server.js, puis :
time docker build -t api:lent -f Dockerfile.lent .
time docker build -t api:rapide .
docker run -d --name api -p 3000:3000 api:rapide
curl http://localhost:3000
docker rm -f api
```

Temps de reconstruction après une modification de `server.js` :

| Dockerfile | Essai 1 | Essai 2 | Essai 3 | `npm install` |
|---|---|---|---|---|
| `Dockerfile.lent` | 3,48 s | 3,53 s | 3,63 s | relancé à chaque fois |
| `Dockerfile` | 0,78 s | 0,75 s | 0,84 s | lu dans le cache |

L'API répond `{"message":"API des salles v3","conteneur":"7f9298abc505"}`.

Une couche modifiée invalide toutes les suivantes. Dans `Dockerfile.lent`, `COPY . .` précède `npm install` : changer une ligne de code réinstalle tout. En copiant d'abord `package*.json`, l'installation reste en cache tant que les dépendances ne changent pas. L'écart grandit avec le nombre de dépendances et la lenteur du réseau.

## Exercice 5 : `.dockerignore`

Le fichier `ex4/.dockerignore` est déjà présent. Pour refaire la mesure « sans », il faut le renommer temporairement.

```bash
cd ex4
npm install
mkdir -p logs && echo "debug" > logs/app.log
echo "DB_PASSWORD=secret123" > .env
mv .dockerignore dockerignore.off
docker build --no-cache --progress=plain -t api:ctx . 2>&1 | grep -i "transferring context"
docker run --rm api:ctx ls -a /app
mv dockerignore.off .dockerignore
docker build --no-cache --progress=plain -t api:ctx . 2>&1 | grep -i "transferring context"
docker run --rm api:ctx ls -a /app
```

| | Sans `.dockerignore` | Avec `.dockerignore` |
|---|---|---|
| Contexte transféré | 2,60 Mo | 30,21 ko |
| Contenu de `/app` | `.env`, `Dockerfile`, `Dockerfile.lent`, `logs`, `node_modules`, `package*.json`, `server.js` | `node_modules`, `package*.json`, `server.js` |

- Sans `.dockerignore`, le fichier `.env` et son mot de passe se retrouvent dans l'image : `docker run --rm api:ctx cat /app/.env` l'affiche.
- Avec le filtre, `node_modules` est toujours présent dans `/app`, mais il vient du `RUN npm install` et non du poste.
- BuildKit ne transfère que les fichiers changés depuis la construction précédente. Une deuxième mesure dans le même dossier peut donc afficher une taille très faible (100 octets ici). Les valeurs du tableau viennent de deux copies neuves du dossier.

Le `.env` contient un faux secret. Il est exclu de Git par `.gitignore`.

## Exercice 6 : réduire la taille d'une image

### Images de base

```bash
docker pull python:3.12
docker pull python:3.12-slim
docker pull python:3.12-alpine
docker images python
```

| Image | Espace disque | Taille compressée | Contenu |
|---|---|---|---|
| `python:3.12` | 1,62 Go | 431 Mo | Debian complet, compilateurs et outils |
| `python:3.12-slim` | 180 Mo | 45,5 Mo | Debian réduit au nécessaire |
| `python:3.12-alpine` | 74,9 Mo | 18,8 Mo | Alpine Linux, musl au lieu de glibc |

`slim` est un bon choix par défaut. `alpine` est plus petite, mais certains paquets Python n'ont pas de version précompilée pour musl et doivent être compilés.

### Regrouper et nettoyer dans un même RUN

```bash
cd ex6
docker build -t curl:gros  -f Dockerfile.gros .
docker build -t curl:leger -f Dockerfile.leger .
docker images curl
docker history curl:gros
```

| Image | Base | Espace disque | Couches ajoutées |
|---|---|---|---|
| `curl:gros` | `debian:bookworm-slim` | 171 Mo | `update` 19,9 Mo, `install` 16 Mo, `rm` 20,5 ko |
| `curl:leger` | `debian:bookworm-slim` | 130 Mo | une seule couche de 11,8 Mo |
| variante `gros` | `ubuntu:24.04` | 229 Mo | `update` 57,2 Mo, `install` 10,7 Mo, `rm` 20,5 ko |
| variante `leger` | `ubuntu:24.04` | 127 Mo | une seule couche de 6,46 Mo |

La version `leger` économise 41 Mo, soit 24 %. La base `debian:bookworm-slim` occupe à elle seule 116 Mo.

Les deux images Debian ont été construites et mesurées le 28 décembre 2026 sur une machine GitHub Actions (Docker 29.4.2, stockage containerd), car le pare-feu du réseau local bloquait `apt` (erreur 403). Les variantes `ubuntu:24.04` avaient été mesurées avant, avec les mêmes instructions, et montrent le même effet.

Dans la version `gros`, `rm -rf` ne récupère rien : les listes d'apt restent dans la couche créée par `apt-get update`, et la suppression ne fait qu'ajouter une couche qui les masque. Pour réduire l'image, il faut nettoyer dans le même `RUN`. `--no-install-recommends` évite en plus les paquets facultatifs (sur Debian, 16 Mo pour l'installation seule contre 11,8 Mo).

## Nettoyage

```bash
docker rmi monsite:1.0 salut:cmd salut:entry ping:shell ping:exec params:1 params:2 \
  api:lent api:rapide api:ctx curl:gros curl:leger
```
