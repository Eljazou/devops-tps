# TP Trello et Confluence : RoomBook, équipe {{N}}

**Membres :** {{noms et rôles}}

## Adresses
- Tableau Trello : https://trello.com/b/I4yqI85p/roombook-sprint-1
- Espace Confluence : {{adresse}}

L'enseignante a été invitée sur les deux outils le {{date}}.

## Captures d'écran
1. Tableau Trello « RoomBook – Sprint 1 » : {{capture}}
2. Arborescence de l'espace Confluence : {{capture}}
3. Page « Installer le projet en local » : {{capture}}

## Question : pourquoi une liste « En revue » distincte de « En cours » ?
« En cours » signifie qu'un développeur écrit encore le code. « En revue » signifie que son travail est fini et qu'il attend une action de quelqu'un d'autre : relecture ou test. Séparer les deux montre qui doit agir et rend visibles les goulots d'étranglement : si « En revue » se remplit, l'équipe doit relire avant de commencer de nouvelles cartes.

Cette liste correspond à la vie d'une pull request. Le développeur pousse sa branche, ouvre la pull request et déplace la carte dans « En revue ». Si le relecteur demande des changements, la carte peut revenir dans « En cours ». Une fois la pull request approuvée et fusionnée dans `main`, le relecteur place la carte dans « Terminé ».

## Automatisation : règles et justification
- **Carte déplacée dans « Terminé »** : l'échéance est marquée comme terminée et la checklist cochée. Le tableau reste cohérent sans saisie répétée. La règle ne remplace pas la relecture : le relecteur vérifie chaque point avant de déplacer la carte.
- **Carte ajoutée à « En cours »** : la personne qui la déplace en devient membre. Aucune carte en cours ne reste sans responsable.
