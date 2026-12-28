# TP Trello et Confluence : RoomBook

**Équipe :** sans numéro attribué

**Membres :** Abdessamad El jazouly (Scrum Master, développeur), Mohamed Yawina (Product Owner, développeur, rédacteur du premier sprint)

## Adresses

- Tableau Trello : <https://trello.com/b/I4yqI85p/roombook-sprint-1>
- Espace Confluence : <https://eljazouly.atlassian.net/wiki/spaces/ROOM/overview>

Aucune invitation n'a été envoyée. Le tableau et l'espace restent privés ; l'accès peut être donné sur demande.

## Captures d'écran

### 1. Tableau Trello « RoomBook – Sprint 1 »

![Tableau Trello et ses cinq listes](captures/1-tableau-trello.jpg)

### 2. Arborescence de l'espace Confluence

![Arborescence dépliée dans la barre latérale](captures/2-arborescence-confluence.jpg)

### 3. Page « Installer le projet en local »

![Sommaire et prérequis](captures/3-installer-le-projet-1.jpg)

![Étapes et avertissement sur les secrets](captures/3-installer-le-projet-2.jpg)

## Question : pourquoi une liste « En revue » distincte de « En cours » ?
« En cours » signifie qu'un développeur écrit encore le code. « En revue » signifie que son travail est fini et qu'il attend une action de quelqu'un d'autre : relecture ou test. Séparer les deux montre qui doit agir et rend visibles les goulots d'étranglement : si « En revue » se remplit, l'équipe doit relire avant de commencer de nouvelles cartes.

Cette liste correspond à la vie d'une pull request. Le développeur pousse sa branche, ouvre la pull request et déplace la carte dans « En revue ». Si le relecteur demande des changements, la carte peut revenir dans « En cours ». Une fois la pull request approuvée et fusionnée dans `main`, le relecteur place la carte dans « Terminé ».

## Automatisation : règles et justification
- **Carte déplacée dans « Terminé »** : l'échéance est marquée comme terminée et la checklist cochée. Le tableau reste cohérent sans saisie répétée. La règle ne remplace pas la relecture : le relecteur vérifie chaque point avant de déplacer la carte.
- **Carte ajoutée à « En cours »** : la personne qui la déplace en devient membre. Aucune carte en cours ne reste sans responsable.

## Synthèse : bug de double réservation

- Carte : <https://trello.com/c/MB9zHfnt>
- Post-mortem : <https://eljazouly.atlassian.net/wiki/spaces/ROOM/pages/196632>
- Test de non-régression : <https://github.com/Eljazou/devops-tps/blob/main/tp3-trello-confluence/tests/double-reservation.sh>

L'incident est fictif. Le test montre que deux demandes simultanées créent deux réservations sans règle dans la base, et une seule avec la contrainte d'exclusion PostgreSQL. La relecture par un coéquipier est simulée.
