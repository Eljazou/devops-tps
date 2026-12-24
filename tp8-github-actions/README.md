# TP 8 : CI/CD avec GitHub Actions

Projet : RoomBook API (Java 17, Maven, JUnit 5, JaCoCo). Workflow final : [`.github/workflows/ci.yml`](https://github.com/Eljazou/roombook-api/blob/main/.github/workflows/ci.yml). Le dossier [`etapes/`](etapes/) contient la version du fichier à la fin de chaque exercice.

Les liens mènent aux exécutions réelles. Les captures d'écran sont à ajouter si elles sont demandées.

## Choix par rapport à l'énoncé

- **Versions des actions.** L'énoncé utilise `checkout@v4`, `setup-java@v4`, etc., qui déclarent Node 20. GitHub a annoncé en septembre 2026 que Node 20 n'est plus disponible sur les runners et demande de passer aux versions compatibles Node 24 ([annonce](https://github.blog/changelog/2026-09-23-node-20-is-no-longer-available-in-github-actions)). Versions utilisées : `checkout@v7`, `setup-java@v6`, `upload-artifact@v7`, `download-artifact@v8`, `login-action@v4`, `setup-buildx-action@v4`, `build-push-action@v7`.
- **Permissions.** `contents: read` par défaut ; seul le job `release` reçoit `contents: write`.
- **Job `release`.** Il figure dans les objectifs et sur la figure 1, mais aucun exercice ne le décrit. Il a été ajouté : sur un tag `v*`, il publie le JAR dans une release GitHub.

## Exercice 1 : dépôt

Dépôt public `roombook-api`, branche `main`.

Lien : https://github.com/Eljazou/roombook-api

## Exercice 2 : premier workflow

Fichier : `etapes/ex2-bonjour.yml`, à placer dans `.github/workflows/bonjour.yml`. Il se déclenche à chaque push et à la main (`workflow_dispatch`). Il est supprimé ensuite pour ne pas consommer de minutes.

- [Exécution par push](https://github.com/Eljazou/roombook-api/actions/runs/51606647310) : réussie
- [Exécution manuelle](https://github.com/Eljazou/roombook-api/actions/runs/51606667654) : réussie

## Exercice 3 : build et tests

Fichier : `etapes/ex3-ci.yml`. `cache: maven` conserve `~/.m2` entre deux exécutions ; la clé dépend du contenu de `pom.xml`. La première exécution remplit le cache, la seconde le restaure.

| Exécution | Étape « Build et tests » | Job complet |
|---|---|---|
| [Premier commit](https://github.com/Eljazou/roombook-api/actions/runs/51606803691) | 17 s | 22 s |
| [Second commit](https://github.com/Eljazou/roombook-api/actions/runs/51606901410) | 7 s | 12 s |

Le build est nettement plus court au second passage, ce qui correspond à l'effet attendu du cache.

## Exercice 4 : rapports et résumé

Fichier : `etapes/ex4-ci.yml`. `if: always()` exécute le résumé et l'envoi des rapports même si les tests échouent.

Bug introduit, tel que dans l'énoncé :

```java
return salle.equals(autre.salle) && !debut.isAfter(autre.fin) && autre.debut.isBefore(fin);
```

**Avec les 7 tests du projet fourni, ce bug ne fait échouer aucun test.** `ServiceReservation.reserver` appelle `existante.chevauche(demande)` : la comparaison modifiée ne compte que si la nouvelle réservation se termine à l'heure où une réservation existante commence, cas qu'aucun test ne couvrait. Le test `accepteUnCreneauQuiPrecedeUneReservation`, ajouté au TP 7, couvre ce cas.

| Tests présents | Résultat avec le bug |
|---|---|
| 7 tests d'origine | 7 réussis, bug non détecté |
| 10 tests du projet actuel | 1 en erreur : `accepteUnCreneauQuiPrecedeUneReservation` (`ReservationRefuseeException`) |

- [Exécution rouge](https://github.com/Eljazou/roombook-api/actions/runs/51607024488) : build en échec, résumé et envoi des rapports exécutés quand même
- [Exécution verte après correction](https://github.com/Eljazou/roombook-api/actions/runs/51607031231)

## Exercice 5 : protection de `main`

Règle sur `main` : *Require a pull request before merging* et *Require status checks to pass*, check `build`. En travaillant seul, laisser le nombre d'approbations requises à 0, car on ne peut pas approuver sa propre PR.

```bash
git switch -c fix/chevauchement
# introduire le bug de l'exercice 4
git commit -am "Simplifie la détection de chevauchement"
git push -u origin fix/chevauchement
# ouvrir la PR, constater le blocage, rétablir le code
git commit -am "Rétablit la détection de chevauchement"
git push
```

Selon la configuration de la règle, un administrateur peut la contourner : interdire le contournement pour que le push direct soit bien refusé.

- Push direct sur `main` refusé : `Changes must be made through a pull request` et `Required status check "build" is expected`
- [PR 1](https://github.com/Eljazou/roombook-api/pull/1), [check en échec](https://github.com/Eljazou/roombook-api/actions/runs/51609187840) : fusion bloquée
- [Check vert après correction](https://github.com/Eljazou/roombook-api/actions/runs/51609491005), puis PR fusionnée

## Exercice 6 : matrice

Fichier : `etapes/ex6-ci.yml`. Deux systèmes et deux versions de Java donnent quatre jobs. `fail-fast: false` laisse finir les autres si l'un échoue. Chaque artefact porte un nom unique. `shell: bash` rend `grep` utilisable sous Windows.

Le check `build` n'existe plus : exiger `Build (ubuntu-latest, Java 17)` dans la règle, sinon les PR attendent un check qui n'arrivera jamais.

[Exécution dans la PR 2](https://github.com/Eljazou/roombook-api/actions/runs/51609193302) :

| Job | Durée |
|---|---|
| ubuntu-latest, Java 17 | 10 s |
| ubuntu-latest, Java 21 | 16 s |
| windows-latest, Java 17 | 42 s |
| windows-latest, Java 21 | 37 s |

Windows est deux à quatre fois plus lent que Linux.

## Exercice 7 : artefacts et couverture

Fichier : `etapes/ex7-ci.yml`. `needs: build` fait attendre la réussite des quatre jobs. Couverture des lignes calculée en local avec la même commande `awk` : **73,0 %** (27 lignes couvertes sur 37). Les 10 lignes de `App` ne sont pas testées.

Sortie du JAR : `RoomBook 1.0.0-SNAPSHOT : 1 reservation(s) enregistree(s).`

- Artefacts `app` et `couverture` publiés sur `main` : [exécution](https://github.com/Eljazou/roombook-api/actions/runs/51609755757)

## Exercice 8 : déploiement avec approbation

Fichier : `etapes/ex8-ci.yml`. Créer l'environnement `recette` avec *Required reviewers* **avant** la fusion : sinon GitHub le crée sans protection et le job part sans approbation.

**Pourquoi `deploy-recette` est-il ignoré dans une PR ?** Sa condition est `github.ref == 'refs/heads/main'`. Pour l'événement `pull_request`, `github.ref` vaut `refs/pull/<numéro>/merge` : la condition est fausse. C'est voulu, car le code d'une PR n'est pas encore accepté et ne doit pas être déployé.

- [Exécution sur `main`](https://github.com/Eljazou/roombook-api/actions/runs/51609755757) : `deploy-recette` mis en attente d'approbation
- Après approbation, le job lance le JAR : `RoomBook 1.0.0-SNAPSHOT : 1 reservation(s) enregistree(s).`
- Job ignoré dans la [PR 2](https://github.com/Eljazou/roombook-api/actions/runs/51609193302)

## Exercice 9 : image Docker

Fichier : `etapes/ex9-ci.yml`. `DOCKERHUB_USERNAME` est une variable, `DOCKERHUB_TOKEN` un secret masqué dans les journaux. L'image reçoit deux tags : l'empreinte du commit, qui identifie une version précise, et `latest`.

Le nom `roombook-api` sert aussi à l'image Python du TP 6 (tag `1.0`). Ce workflow n'écrit que l'empreinte du commit et `latest`, donc il ne remplace pas `1.0`.

La première tentative du job `docker` a échoué à la connexion, car le secret `DOCKERHUB_TOKEN` n'existait pas encore. Relancé après son ajout, il a réussi ([exécution](https://github.com/Eljazou/roombook-api/actions/runs/51609755757)).

- Tags sur [Docker Hub](https://hub.docker.com/r/abdessamademsi/roombook-api/tags) : `latest`, `d1397f421be6b511116d369f782e51f6a3ff88c2` et `1.0` (TP 6)
- `docker run --rm abdessamademsi/roombook-api:latest` affiche `RoomBook 1.0.0-SNAPSHOT : 1 reservation(s) enregistree(s).`

## Complément : release sur un tag

```bash
git switch main && git pull
git tag v1.0.0
git push origin v1.0.0
```

- [Release `v1.0.0`](https://github.com/Eljazou/roombook-api/releases/tag/v1.0.0) avec `roombook-api-1.0.0-SNAPSHOT.jar`, publiée par [le workflow](https://github.com/Eljazou/roombook-api/actions/runs/51616626241)

## Vérifications locales, avant GitHub

| Vérification | Résultat |
|---|---|
| Syntaxe des 8 fichiers YAML avec actionlint 1.7.12 | aucune erreur |
| `mvn -B -ntp clean verify`, projet actuel, Linux, JDK 21 | 10 tests réussis |
| Même commande, projet d'origine, Linux, JDK 17 et 21 | 7 tests réussis |
| Commandes du résumé et de la couverture, extraites de `ci.yml` | sortie correcte, y compris avec un test en erreur |
| Construction et lancement de l'image, projet d'origine (Dockerfile adapté au proxy de la machine de test) | message attendu, utilisateur non root |
