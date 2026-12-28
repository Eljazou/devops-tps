# TP 2 : Azure Repos (Git)

| | |
|---|---|
| Dépôt Azure (privé) | [tp2-git](https://dev.azure.com/AbdessamadEljazouly/devops-tps/_git/tp2-git) |
| Pull request (complétée) | [Add new Help documentation](https://dev.azure.com/AbdessamadEljazouly/devops-tps/_git/tp2-git/pullrequest/2) |
| Commandes Git | [tp2.sh](tp2.sh) |
| Sortie réelle des commandes | [sortie-git.txt](sortie-git.txt) |

## Conditions de réalisation

- **Connexion Git :** la connexion Microsoft depuis Git ne passe pas sur ce poste. Les commandes ont donc été exécutées avec un dépôt GitHub comme serveur, puis les branches ont été importées dans Azure Repos avec **Import repository**. Les identifiants de commits sont les mêmes des deux côtés.
- **Ligne de commande :** elle remplace Visual Studio, comme l'énoncé le permet pour le clonage.
- **Collègue :** le conflit a été provoqué avec un second clone, et la pull request a été relue et approuvée avec mon propre compte. Il n'y a pas eu de relecture par une autre personne.

## 1. Création du dépôt

Un dépôt se crée depuis **Repos > New repository**, avec un README et un `.gitignore` VisualStudio. Ce fichier évite de versionner les fichiers générés (`bin/`, `obj/`).

![Création du dépôt](captures/01-creation-depot.jpg)

Le bouton **Clone** donne l'URL à utiliser avec `git clone`.

![Fenêtre Clone](captures/02-clone.jpg)

Ces deux captures montrent le premier dépôt créé, `tp2-azure-repos`. Le travail importé est dans `tp2-git`.

## 2. Premier commit

Le fichier `test.txt` est ajouté, committé (« mon premier commit ») et poussé sur `main`.

- *Commit* enregistre seulement en local.
- *Commit and Push* envoie aussi le commit au serveur.
- *Commit and Sync* récupère d'abord les commits du serveur, puis pousse.

## 3. Branche develop

`git switch -c develop` crée la branche et s'y place. Après le commit de `develop.txt`, un simple `git push` est refusé :

```
fatal: The current branch develop has no upstream branch.
```

Le serveur ne connaît pas encore la branche. `git push -u origin develop` la publie et la lie à la branche distante. C'est l'erreur montrée à l'étape 14 de l'énoncé.

## 4. Fusion de features/login dans develop

```bash
git switch develop
git merge --no-ff features/login
git push
```

`--no-ff` crée un commit de fusion même quand Git pourrait simplement avancer la branche. La fusion reste ainsi visible dans l'historique :

```
*   967c6ce Fusion de features/login dans develop
|\
| * d98afd9 Ajout de login
|/
* 6e0a313 Mon second commit
```

Les quatre branches dans Azure Repos :

![Branches](captures/03-branches.jpg)

## 5. Branche feature/addhelp

Le projet C# `MyConsole` est placé sur `develop`. La branche `feature/addhelp` ajoute l'aide du programme en deux commits : l'aide complète, puis la suppression des options `-c` et `-d`.

## 6. Conflit et résolution

Pendant ce temps, le second clone pousse une autre ligne d'usage sur `develop`. `git merge origin/develop` signale alors :

```
CONFLICT (content): Merge conflict in MyConsole/Program.cs
Automatic merge failed; fix conflicts and then commit the result.
```

```
<<<<<<< HEAD
            Console.WriteLine("usage: app_name [options] required_input");
            Console.WriteLine("  options:");
            Console.WriteLine("    -a, --argument    Does something");
            Console.WriteLine("    -b required       Does something with required");
=======
            Console.WriteLine("usage: app_name [options]");
>>>>>>> origin/develop
```

La partie du haut (`HEAD`) est la version de `feature/addhelp`, celle du bas vient de `develop`. La première est gardée, car elle contient l'aide complète. Les marqueurs sont supprimés, puis le résultat est validé avec `git add`, `git commit` et `git push`.

La fusion se fait de `develop` vers la branche de fonctionnalité : le conflit est réglé sans perturber la branche commune.

![Historique après résolution du conflit](captures/05-fusion-apres-conflit.jpg)

## 7. Pull request

La pull request va de `feature/addhelp` vers `develop`, avec un titre et une description.

![Création de la pull request](captures/06-creation-pull-request.jpg)

Un commentaire de relecture est ajouté puis résolu, et la pull request est approuvée.

![Commentaire résolu et approbation](captures/07-commentaire-approbation.jpg)

Elle est complétée avec **Squash commit** : les commits de la branche deviennent un seul commit sur `develop`.

![Choix de Squash commit](captures/08-squash-commit.jpg)

![Pull request complétée](captures/09-pull-request-completee.jpg)

La branche `feature/addhelp` est conservée pour garder la trace du conflit. Azure recommande normalement de la supprimer après un squash.

## 8. Résultat

L'historique de `develop` se termine par le commit `619caa8` de la pull request :

![Historique de develop](captures/04-historique-develop.jpg)

`Program.cs` sur `develop` contient l'aide complète :

![Program.cs](captures/10-program-cs.jpg)

## Conclusion

La branche `develop` rassemble le travail commun. Chaque fonctionnalité avance dans sa propre branche, et la pull request permet une relecture avant la fusion.
