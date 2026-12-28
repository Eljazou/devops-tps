# TP 1 : Git

Module DevOps, Pr. Imane Chlioui

## Conditions de réalisation

- **Parties 1 et 2** : réalisées sous Windows avec Git 2.51.1, dans `Desktop\TP1-Git\HelloGit`, et avec le dépôt GitHub privé `Eljazou/HelloGit`. Les sorties complètes sont sur le PC, dans `Desktop\TP1-Git\journal-windows.txt`. Les commandes ont été lancées par script.
- **Essais complémentaires** : réalisés sous Linux avec Git 2.43.0 et un dépôt distant local ([journal-commandes.txt](journal-commandes.txt)). Ils sont signalés par « sous Linux ».
- **Partie 3** : réalisée avec Eclipse 4.37, EGit 7.4 et le dépôt GitHub privé `Eljazou/HelloGitEclipse`. Une partie des étapes a été faite en ligne de commande ; c'est précisé à chaque fois.
- Les étapes marquées **[Non réalisé dans Eclipse]** n'ont pas été exécutées. Leur réponse s'appuie sur la documentation et le code source d'EGit (voir [Sources](#sources)).
- Les adresses e-mail personnelles sont masquées en gris sur les captures.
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

![Git Bash](captures/01-version-git-bash.png)

![cmd](captures/02-version-cmd.png)

### Configuration (Q8 à Q18)

**Q8.**
- a) `git config --list` affiche tous les paramètres actifs, tous niveaux confondus, sous la forme `clé=valeur`.
- b) Ici, c'est `vi` (Vim) : `git var GIT_EDITOR` répond `vi`, car aucun `core.editor` n'est configuré. Avec le choix montré dans l'énoncé, ce serait Notepad++.

**Q9.** Sous Linux, `--system` et `--global` seuls affichent l'aide de `git config` : ces options choisissent un niveau, mais il manque l'action (`--list`, `--edit`...). Sous Windows, `git config --local --list` hors d'un dépôt donne :

```
fatal: --local can only be used inside a git repository
```

**Q10.** Sur ce PC, le fichier est `C:\Program Files\Git\etc\gitconfig`, et non dans `mingw64\etc`.
- a) Il n'a pas d'extension. C'est un fichier texte.
- b) Il contient les réglages communs à tous les utilisateurs, dont :

```
http.sslbackend=schannel
core.autocrlf=true
core.symlinks=true
pull.rebase=false
credential.helper=manager
init.defaultbranch=master
```

- c-d) `git config --system --edit` ouvre ce même fichier dans l'éditeur, et l'enregistrer demande les droits administrateur. Cette commande n'a pas été lancée ; sur la capture, le fichier est ouvert dans Vim en lecture seule.

![Fichier gitconfig](captures/03-gitconfig-system.png)

**Q11.**
- a) Le fichier est `C:\Users\user\.gitconfig`.
- b) Il contient seulement la section `[user]`, avec le nom et l'adresse.
- c-d) `git config --global --edit` ouvre ce même fichier. Cette commande n'a pas été lancée ; sur la capture, le fichier est ouvert dans Vim en lecture seule.

![Fichier .gitconfig](captures/04-gitconfig-global.png)

**Q12.** `gitconfig` (niveau system) s'applique à tous les utilisateurs de la machine. `.gitconfig` (niveau global) s'applique à un seul utilisateur et est prioritaire sur le premier.

**Q13.** La liste de la Q8 réunit le contenu des deux fichiers : 13 lignes viennent de `gitconfig` et 2 de `.gitconfig`, comme le montre `git config --list --show-origin`. (L'énoncé renvoie à la Q10, mais la comparaison porte sur la liste de la Q8.)

**Q14.** Hors d'un dépôt, on obtient la même erreur qu'à la Q9. Dans un dépôt, la commande ouvre `.git/config`. L'ordre de priorité est : local, puis global, puis system.

**Q15.** Ces commandes définissent l'identité inscrite dans chaque commit. Elle était déjà configurée sur le PC et n'a pas été modifiée. Les commandes corrigées sont :

```
git config --global user.name "Votre_nom"
git config --global user.email "email@domaine"
```

**Q16.** Sans valeur, ces commandes affichent le nom et l'adresse enregistrés. Sur ce PC, le nom est `Eljazou`.

**Q17.** Sur un PC sans identité, `user.name` et `user.email` s'ajoutent à la liste de la Q8 (vérifié sous Linux). Ici, elles y figuraient déjà.

**Q18.** `.gitconfig` contient la section `[user]` avec `name` et `email`. Modifier le fichier à la main ou passer par `git config --global --edit` revient au même.

### Création d'un dépôt (Q19 à Q24)

**Q19-22.** Depuis `cmd` comme depuis Git Bash, `git init` crée le même dossier caché `.git`, contenant `HEAD`, `config`, `description`, `hooks`, `info`, `objects` et `refs`. Supprimer le dossier supprime aussi le dépôt et son historique.

**Q23-24.** La console confirme la création d'un dépôt vide :

```
Initialized empty Git repository in C:/Users/user/Desktop/TP1-Git/HelloGit/.git/
```

La branche s'appelle `master`, comme dans l'énoncé (`init.defaultbranch=master`). Dans Git Bash, l'invite affiche la branche entre parenthèses, `(master)`, comme sur la capture de la Q7.

### Suivi des fichiers et commits (Q25 à Q40)

**Q25.** On est sur `master`, sans commit et sans fichier à valider : `nothing to commit`.

**Q26.** `touch` crée un fichier vide s'il n'existe pas, sinon met à jour sa date. Comme le texte contient une apostrophe, il faut des guillemets doubles : `echo "Hi Git, I'm using you" > README.txt`.

**Q27.** `README.txt` apparaît dans `Untracked files` : Git le voit mais ne le suit pas.

**Q28.** Il passe dans `Changes to be committed` (`new file: README.txt`) : il est dans l'index, prêt à être validé. Windows affiche aussi un avertissement `LF will be replaced by CRLF` : avec `core.autocrlf=true`, Git adapte les fins de ligne. Ce n'est pas une erreur.

**Q29.** Il redevient `untracked`. `git rm --cached` le retire de l'index sans le supprimer du disque.

**Q30-31.** Les trois fichiers sont `untracked`.

**Q32.** Seul `secondfile.txt` est dans l'index. Les deux autres restent non suivis.

**Q33-34.** `git add *.txt` ajoute `README.txt` et `secondfile.txt`. `index.html` ne correspond pas au motif et reste non suivi.

**Q35.** `git add .` ajoute tout le dossier courant. `git add` sert à choisir ce qui entrera dans le prochain commit.

**Q36.**
- a-d) `git commit` ouvre l'éditeur. Fermé sans message, il donne `Aborting commit due to empty commit message.`
- e-f) Rien n'est perdu : les fichiers sont toujours dans l'index.
- g-i) La ligne 7 du modèle est `# Initial commit`. Sans le `#`, elle devient le message (testé sous Linux). Sous Windows, le même message a été donné avec `-m` :

```
[master (root-commit) f52bb5b] Initial commit
 3 files changed, 3 insertions(+)
```

- j-k) `nothing to commit, working tree clean` : le dossier est identique au dernier commit.

**Q37.** `README.txt` est `modified` dans `Changes not staged for commit` : le fichier est suivi, mais sa modification n'est pas dans l'index.

**Q38.** Le commit est refusé (`no changes added to commit`), car Git ne valide que le contenu de l'index. Il faut refaire `git add`, ou utiliser `git commit -a`.

**Q39-40.** `-m` donne le message directement, sans ouvrir l'éditeur. Après le commit, le dossier de travail est propre.

### Fichier .gitignore (Q41 à Q50)

**Q41.** `.gitignore` liste les fichiers et dossiers que Git ne doit pas suivre : journaux, fichiers compilés, secrets...

**Q42-43.** `.gitignore` et `log.txt` sont `untracked`.

**Q44-45.** L'énoncé écrit `Log.txt`, alors que le fichier s'appelle `log.txt`. Sous Windows, il est quand même ignoré, car `git init` a réglé `core.ignorecase=true` :

```
$ git check-ignore -v log.txt
.gitignore:1:Log.txt	log.txt
```

Sous Linux, la casse compte et `log.txt` reste visible. Écrire `log.txt` fonctionne partout.

**Q46.** Rien ne change : Git suit des fichiers, pas des dossiers vides.

**Q47-48.** `Build/` apparaît dans `Untracked files`, car il contient maintenant un fichier.

**Q49-50.** Avec `/Build`, le dossier disparaît du statut. Il ne reste que `.gitignore`. `git add` seul n'ajoute rien (`Nothing specified, nothing added.`), il faut `git add .`. Le commit `changed` ne contient que `.gitignore`.

### Branches et fusion (Q51 à Q59)

**Q51.** `git branch firstBranch` crée la branche sans s'y placer : le statut indique toujours `On branch master`.

**Q52.** `Switched to branch 'firstBranch'`. `git checkout` change de branche et met à jour les fichiers du dossier.

**Q53-55.** `index.html` est `modified` et `Secondhtlmfile.html` est `untracked`.

**Q56.** On enregistre ces changements sur `firstBranch` seulement (avec `git add .`). `master` n'est pas modifiée.

**Q57.** Sur `master`, `Secondhtlmfile.html` a disparu du dossier et `index.html` a retrouvé son ancien contenu.

**Q58.** Sur `firstBranch`, le fichier et la modification reviennent. `log.txt` et `Build`, ignorés, sont présents sur les deux branches.

**Q59.** Lancée depuis `firstBranch`, la commande répond `Already up to date.` (testé sous Linux), car on fusionne la branche avec elle-même. Il faut d'abord revenir sur `master` :

```
$ git checkout master
$ git merge firstBranch
Updating 37d69ef..56d3d1b
Fast-forward
```

- b) Aucun éditeur ne s'ouvre et il n'y a pas de ligne à décommenter, car la fusion est un *fast-forward*. L'éditeur s'ouvre quand un commit de fusion est créé, par exemple avec `git merge --no-ff firstBranch`.
- c) `master` contient maintenant `Secondhtlmfile.html` et le nouvel `index.html`.
- d) `git merge` intègre les commits d'une branche dans la branche courante. Si celle-ci n'a pas avancé, Git déplace simplement son pointeur (*fast-forward*). Si les deux ont avancé, il combine les versions à partir de leur ancêtre commun et crée un commit de fusion. Deux modifications des mêmes lignes provoquent un conflit à résoudre à la main.

Essai avec `--no-ff`, sous Linux, dans une copie du dépôt :

```
*   bc7b1cb Merge branch 'firstBranch'
|\
| * 94c85aa from branch
|/
* ef5d00d changed
```

## Partie 2 : GitHub

**Q1-3.** Le compte existait déjà. Le dépôt privé `HelloGit` a été créé **vide** (sans README, `.gitignore` ni licence). Avec un fichier initial, le premier `push` serait refusé.

**Q4.** La figure citée ne figure pas dans le PDF fourni. En supposant qu'il s'agit de la page d'un dépôt vide, ses sections sont :
- *Start coding with Codespaces* : travailler dans un environnement en ligne ;
- *Add collaborators to this repository* : inviter d'autres personnes ;
- *Quick setup* : l'adresse du dépôt, en HTTPS ou en SSH ;
- *create a new repository on the command line* : les commandes pour partir de zéro ;
- *push an existing repository from the command line* : les commandes pour envoyer un dépôt existant, ce qui est notre cas.

![Page d'un dépôt vide (HelloGitEclipse)](captures/github-1-depot-vide.jpg)

**Q5.** `git remote` n'affiche rien : aucun dépôt distant n'est configuré.

**Q6-7.** Après `git remote add origin LIEN`, `git remote` affiche `origin`, le nom local du dépôt distant.

**Q8.** `git remote -v` ajoute l'adresse utilisée pour récupérer (`fetch`) et pour envoyer (`push`), ici `https://github.com/Eljazou/HelloGit.git`.

**Q9.** Le push crée la branche distante, et `-u` la lie à la branche locale. Ensuite, `git push` et `git pull` suffisent.

```
 * [new branch]      master -> master
branch 'master' set up to track 'origin/master'.
```

GitHub n'accepte plus le mot de passe du compte pour `git push` : se connecter par le navigateur ou utiliser un jeton d'accès. Sur ce PC, le push n'a pas été refusé (`credential.helper=manager` gère la connexion).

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

**Q34.** `git gui` ouvre une interface graphique.

![git gui](captures/05-git-gui.png)

| Zone | Rôle |
|---|---|
| Unstaged Changes | modifications non indexées |
| Staged Changes (Will Commit) | modifications qui entreront dans le prochain commit |
| Zone en haut à droite | différences du fichier choisi |
| Commit Message | message, avec *Amend Last Commit* pour corriger le dernier commit |

Les boutons sont *Rescan* (actualiser), *Stage Changed* (indexer les fichiers modifiés), *Sign Off* (ajouter une signature au message), *Commit* et *Push*.

Le menu *Repository > Visualize All Branch History* ouvre `gitk`. Ici, la fenêtre a été ouverte directement avec `gitk --all`.

![gitk, toutes les branches](captures/06-gitk-toutes-branches.png)

- En haut : le graphe des commits avec les branches (`master`, `firstBranch`, `remotes/origin/master`), les auteurs et les dates.
- En bas à gauche : le détail et les différences du commit choisi.
- En bas à droite : la liste des fichiers modifiés, avec les vues *Patch* (différences) et *Tree* (arborescence).

## Partie 3 : Git et Eclipse

**Q1-3.** Eclipse et EGit étaient déjà installés : l'installation par *Help > Install New Software* n'a pas été refaite. La vue *Git Repositories* a été ouverte avec la perspective Git.

**Q4.** Les icônes de la vue servent notamment à ajouter un dépôt local, à cloner un dépôt distant, à créer un dépôt et à actualiser la vue.

**Q5-7.** Une fois `HelloGit` ajouté, la vue affiche son arborescence :

![Vue Git Repositories](captures/07-eclipse-git-repositories.png)

| Élément | Rôle |
|---|---|
| Branches | branches locales et distantes |
| Tags | versions marquées |
| References | pointeurs, dont `HEAD` (position actuelle) |
| Remotes | dépôts distants, dont `origin` |
| Working Tree | fichiers du dossier de travail |

**Q8-9. [Non réalisé dans Eclipse]** La page est *Window > Preferences > Version Control (Team) > Git > Configuration*. Elle a trois onglets : *User Settings* (niveau global), *Repository Settings* (niveau local) et *System Settings* (niveau system). Dans *User Settings*, le bouton *Add Entry...* permet d'ajouter `user.name`, puis `user.email`, avec leur valeur. EGit utilise le même `.gitconfig` que la ligne de commande, donc l'identité est déjà définie. La vue *Properties* montre la configuration propre au dépôt `HelloGit` :

![Configuration du dépôt](captures/08-eclipse-properties-config-depot.png)

**Q10-15.** Le dépôt `HelloGitEclipse` a été créé sur GitHub, cloné en ligne de commande dans `TP1-Git\eclipse-repo`, puis ajouté à la vue.

**Q16-18.** Le projet Java contient la classe [HelloGit](eclipse/HelloGitEclipse/src/ma/estem/git/HelloGit.java) dans le package `ma.estem.git`. Ses fichiers ont été créés hors d'Eclipse, puis importés. L'exécution affiche `Hello Git !`.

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

**Q19-24.** Au départ, le projet se trouvait dans `workspace\HelloGitEclipse`. Il a été déplacé à la main dans `eclipse-repo\HelloGitEclipse`, puis importé dans Eclipse.

**[Non réalisé dans Eclipse]** L'énoncé demande de passer par *Team > Share Project*. L'assistant *Configure Git Repository* fait alors choisir le dépôt et affiche, pour chaque projet, l'emplacement actuel (*Current Location*) et le nouvel emplacement (*Target Location*). Avec *Finish*, il déplace le projet dans le dossier du dépôt. Le projet n'est donc plus dans le *workspace*, mais Eclipse continue de l'afficher.

**Q25.** Le projet affiche le nom du dépôt et la branche, `[eclipse-repo main]`. Le signe `>` indique des modifications non validées.

![Arborescence du projet](captures/09-eclipse-projet-arborescence.png)

**Q26.** Rien ne change sur GitHub : partager le projet ne fait ni commit ni push.

**Q27-28.** Dans la vue *Git Staging*, les 4 fichiers passent de *Unstaged Changes* à *Staged Changes*. `bin/` est ignoré.

![Fichiers indexés](captures/10a-eclipse-git-staging-indexes.png)

**Q29.** Sans message, le commit est refusé : `You must enter a commit message.`

![Commit sans message](captures/10b-eclipse-message-vide.png)

**Q30-31.** Avec le message `Add HelloGit class`, le commit est accepté (il a été lancé en ligne de commande). Les deux listes sont vides et le signe `>` disparaît du dépôt.

![Après le commit](captures/11-eclipse-apres-commit.png)

**Q32-33.** L'assistant de push propose d'envoyer `main` vers `origin`. EGit demande ensuite l'identifiant GitHub et un jeton d'accès. Sans eux, il répond `not authorized`. Le push a donc été fait en ligne de commande. **[Non réalisé dans Eclipse]** Avec un jeton saisi à la place du mot de passe, *Team > Push to Upstream* envoie les commits directement et affiche une fenêtre de confirmation.

![Assistant de push](captures/12a-eclipse-assistant-push.png)

![Push refusé sans identifiant](captures/12b-eclipse-push-non-autorise.png)

**Q34-35.** Après le push, le projet est visible sur GitHub.

![Projet sur GitHub](captures/github-6-eclipse.jpg)

**Q36.** Le message du commit apparaît sur GitHub à côté de chaque fichier et dans la liste des commits. Dans Eclipse, il est dans la vue *History*.

![Vue History](captures/14-eclipse-historique.png)

**Q37-38.** La classe [TestGit.java](eclipse/HelloGitEclipse/src/ma/estem/git/TestGit.java) apparaît dans *Unstaged Changes*, car elle n'est pas encore suivie. Le signe `>` revient devant le dépôt.

![TestGit.java non validé](captures/13-eclipse-testgit-non-valide.png)

## Étapes non réalisées dans Eclipse

| Questions | Étape | Ce qui a été fait à la place |
|---|---|---|
| Q8-9 | Page *Preferences > Git > Configuration* | Identité définie dans les fichiers de configuration Git, vue *Properties* du dépôt |
| Q12-15 | Clone par *Clone a Git repository* | `git clone` en ligne de commande, puis ajout du dépôt à la vue |
| Q16-18 | Création du projet et de la classe | Fichiers créés hors d'Eclipse, puis importés |
| Q20-24 | *Team > Share Project* | Projet déplacé à la main dans le dépôt, puis importé |
| Q30 | Commit avec message | `git commit` en ligne de commande |
| Q32-33 | Push depuis Eclipse | Assistant ouvert jusqu'à la demande d'identifiant, puis `git push` |

## Sources

- [EGit, guide utilisateur](https://github.com/eclipse-egit/egit/wiki/User-Guide)
- [EGit, guide des tâches](https://help.eclipse.org/latest/topic/org.eclipse.egit.doc/help/EGit/User_Guide/Tasks.html) : push et signes affichés dans l'arborescence
- [Code source d'EGit](https://github.com/eclipse-egit/egit) : `SharingWizard.java` et `uitext.properties`, pour le déplacement du projet et les libellés des fenêtres
