# TP 1 : Git

Module DevOps, Pr. Imane Chlioui

## Conditions de réalisation

- **Parties 1 et 2** : réalisées sous Windows avec Git 2.51.1, dans `Desktop\TP1-Git\HelloGit`, et avec le dépôt GitHub privé `Eljazou/HelloGit`. Les sorties complètes sont sur le PC, dans `Desktop\TP1-Git\journal-windows.txt`. Les commandes ont été lancées par script.
- **Essais complémentaires** : réalisés sous Linux avec Git 2.43.0 et un dépôt distant local ([journal-commandes.txt](journal-commandes.txt)). Ils sont signalés par « sous Linux ».
- Les étapes marquées **[À faire sur le poste]** (`git gui`, Eclipse, captures restantes) n'ont pas été exécutées. Leur réponse décrit le comportement attendu, à confirmer.
- Coquilles de l'énoncé corrigées : `git --version` (sans espace), `--list`, `--edit`, `--global` (deux tirets) et `user.name` (au lieu de `use.name`).

## Partie 1 : Git en local

### Installation et consoles (Q1 à Q7)

**Q1-2.** Git for Windows était déjà installé sur le PC (version 2.51.1). L'installation n'a donc pas été refaite.

**Q3-4.** `ReleaseNotes.html` (« Git for Windows v2.51.1 Release Notes ») présente la version installée. Ses rubriques sont : introduction, problèmes connus, licences, puis les nouveautés et corrections de chaque version.

**Q5.**
- a) Git Bash sert à exécuter les commandes Git et les commandes Unix (`ls`, `touch`, `rm`, `cat`) sous Windows.
- b) Git Bash utilise l'interpréteur Bash, avec des chemins de type `/c/Users/...`, et affiche la branche courante dans l'invite. `cmd` est l'interpréteur de Windows (`dir`, `del`, `C:\Users\...`). Git fonctionne dans les deux si son dossier est dans le `PATH`.

**Q6.** `git --version` affiche la version installée : `git version 2.51.1.windows.1`. Écrite avec un espace (`git -- version`), la commande échoue avec `unknown option: --` (testé sous Linux).

**Q7.** Dans `cmd`, le résultat est identique, car il s'agit du même programme.

### Configuration (Q8 à Q18)

**Q8.**
- a) `git config --list` affiche tous les paramètres actifs, tous niveaux confondus, sous la forme `clé=valeur`.
- b) Ici, c'est `vi` (Vim) : `git var GIT_EDITOR` répond `vi`, car aucun `core.editor` n'est configuré. Avec le choix montré dans l'énoncé, ce serait Notepad++.

**Q9.** Sous Linux, `--system` et `--global` seuls affichent l'aide de `git config` : ces options choisissent un niveau, mais il manque l'action (`--list`, `--edit`...). Sous Windows, `git config --local --list` hors d'un dépôt donne :

```
fatal: --local can only be used inside a git repository
```

**Q10.** La page affiche les 5 fichiers et les 4 commits de `master`, avec le dernier message de commit de chaque fichier. `log.txt` et `Build` sont absents, car ignorés.

![État du dépôt au premier push](captures/github-2-etat-premier-push.jpg)

*Capture prise après coup, en affichant sur GitHub le commit `56d3d1b`, dernier commit du premier push.*

**Q11-12.** Onglets du dépôt :

| Onglet | Rôle |
|---|---|
| Code | fichiers, branches, commits |
| Issues | bogues et tâches |
| Pull requests | proposition et relecture de modifications avant fusion |
| Agents | tâches confiées à des agents de développement |
| Actions | automatisation (tests, CI/CD) |
| Projects | tableaux de suivi |
| Security and quality | alertes de sécurité et de qualité du code |
| Insights | statistiques d'activité |
| Settings | réglages, accès, suppression |

**Q13-16.** Après modification, `git add` et `git commit`, la version sur GitHub n'a pas changé (vérifié). Le commit est seulement local : `Your branch is ahead of 'origin/master' by 1 commit.`

**Q17.** Après `git push`, la version sur GitHub contient la nouvelle ligne (vérifié).

**Q18-19.** `git mv README.txt README.md` renomme le fichier, et Git reconnaît le renommage : `rename README.txt => README.md (81%)`. En `.txt`, GitHub affichait le texte brut. En `.md`, il le met en forme : les trois lignes forment un paragraphe et `My App` devient un vrai titre, car GitHub interprète le Markdown et une partie du HTML.

![README.md mis en forme](captures/github-4-readme-md.jpg)

**Q20-24.** `git clone` crée un dossier `HelloGit` avec les fichiers, tout l'historique et `origin` déjà configuré. `log.txt` et `Build` n'y sont pas.

**Q25-26.** `git pull` récupère le commit distant et met à jour `index.html`, qui contient alors la ligne ajoutée à distance. La modification a été faite directement sur GitHub par son API, et non avec le bouton *Edit* du site.

```
Updating d7b8fee..2bac407
Fast-forward
 index.html | 1 +
```

**Q27.** `Already up to date.` : il n'y a rien de nouveau à récupérer.

**Q28.** `git log` liste les commits du plus récent au plus ancien : identifiant, auteur, date et message. GitHub affiche le même historique :

![Historique sur GitHub](captures/github-5-commits.jpg)

**Q29.** `git log index.html` garde seulement les commits qui ont modifié ce fichier, soit 3 sur 7 : `Update index.html`, `from branch` et `Initial commit`.

**Q30.** `--oneline` affiche un commit par ligne, avec l'identifiant abrégé et le message.

**Q31.** `--graph` dessine à gauche les branches et les fusions. Ici la ligne est droite, car la fusion était un *fast-forward*.

**Q32.** Les deux options donnent un graphe compact :

```
* 2bac407 Update index.html
* d7b8fee Rename README to markdown
* a92764c Update README.txt
* 56d3d1b from branch
* 37d69ef changed
* 2576118 Readme file was changed
* f52bb5b Initial commit
```

**Q33.** `git log -1` affiche seulement le dernier commit. `-n` limite l'affichage à n commits.

**Q34. [À faire sur le poste]** `git gui` et `gitk` sont installés sur le PC. `git gui` ouvre une interface graphique avec quatre zones : modifications non indexées, modifications indexées, différences du fichier choisi et message de commit. *Voir l'historique de toutes les branches* ouvre `gitk` : graphe des commits avec auteurs et dates en haut, différences du commit choisi en bas à gauche, liste des fichiers modifiés en bas à droite.

## Partie 3 : Git et Eclipse

**[À faire sur le poste]** pour toute la partie. Seul le code Java a été compilé et exécuté, avec Java 21. Les deux classes affichent `Hello Git !`.

**Q1-3.** Eclipse 4.37 (2025-09) et EGit 7.4.0 sont déjà installés sur le PC : l'installation par *Help > Install New Software* n'est pas nécessaire. Il reste à ouvrir la vue *Git Repositories* par *Window > Show View > Other > Git*.

**Q4.** Les icônes principales servent à ajouter un dépôt local, à cloner un dépôt distant, à créer un dépôt et à actualiser la vue.

**Q5-7.** Une fois `HelloGit` ajouté, la vue affiche :

| Élément | Rôle |
|---|---|
| Branches | branches locales et distantes |
| Tags | versions marquées |
| References | pointeurs, dont `HEAD` (position actuelle) |
| Remotes | dépôts distants, dont `origin` |
| Working Tree | fichiers du dossier de travail |

**Q8-9.** Dans *Preferences > Version Control (Team) > Git > Configuration*, renseigner `user.name` et `user.email`. EGit utilise le même `.gitconfig` que la ligne de commande.

**Q10-15.** Créer un second dépôt GitHub, copier son adresse, puis *Clone a Git repository*. Utiliser un jeton d'accès à la place du mot de passe et choisir le dossier local.

**Q16-18.** Code : [HelloGit.java](eclipse/HelloGitEclipse/src/ma/estem/git/HelloGit.java).

```java
package ma.estem.git;

public class HelloGit {

    public void printHello() {
        System.out.println("Hello Git !");
    }

    public static void main(String[] args) {
        new HelloGit().printHello();
    }
}
```

**Q19.** Le projet est au départ dans le *workspace* d'Eclipse.

**Q20-24.** Après *Team > Share Project*, le projet est déplacé dans le dossier du dépôt cloné.

**Q25.** Le nom du dépôt et la branche apparaissent à côté du projet. Les fichiers non suivis portent un `?`.

**Q26.** Rien ne change sur GitHub : partager le projet ne fait ni commit ni push.

**Q27-30.** Dans la vue *Git Staging*, passer les fichiers de *Unstaged* à *Staged*. Sans message, Eclipse ne valide pas le commit. Écrire un message, vérifier l'auteur, puis valider.

**Q31.** Les `?` disparaissent, et une flèche vers le haut signale le commit restant à envoyer.

**Q32-35.** Après *Team > Push to Upstream*, le projet est visible sur GitHub.

**Q36.** Le message se trouve sur GitHub à côté de chaque fichier et dans la liste des commits. Dans Eclipse, il est dans *Team > Show in History*.

**Q37-38.** [TestGit.java](eclipse/HelloGitEclipse/src/ma/estem/git/TestGit.java) apparaît avec un `?`, car il n'est pas suivi. Ses dossiers parents et le projet sont marqués comme modifiés (`>`).

## Captures à ajouter

1. `git --version` dans Git Bash et dans `cmd`.
2. Les deux fichiers de configuration Windows.
3. `git gui` et l'historique de toutes les branches.
4. Eclipse : vue *Git Repositories*, *Git Staging*, projet après le commit, puis après l'ajout de `TestGit.java`.
