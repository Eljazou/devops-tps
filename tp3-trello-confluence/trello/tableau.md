# Tableau Trello

## Espace de travail et tableau
- Espace : `RoomBook – Équipe` (ajouter le numéro), type Ingénierie / Informatique
- Description : `Projet fil rouge du module DevOps`
- Tableau : `RoomBook – Sprint 1`, visibilité **Espace de travail** (pas Public)

## Listes, de gauche à droite
1. Backlog
2. À faire (Sprint)
3. En cours
4. En revue
5. Terminé

## Étiquettes

| Nom | Couleur |
|---|---|
| Front | bleu |
| Back | orange |
| Bug | rouge |
| Doc | vert olive |
| DevOps | violet |

## Automatisation
**Règle 1.** Déclencheur : une carte est déplacée dans la liste « Terminé ». Actions : marquer la date d'échéance comme terminée, puis cocher tous les éléments de la checklist « Définition de terminé ».

**Règle 2.** Déclencheur : une carte est ajoutée à la liste « En cours ». Action : ajouter à la carte le membre qui l'a déplacée.

Test de la règle 1 : déplacer une carte dont la checklist est à 2/3 vers Terminé. Elle doit passer à 3/3 avec une échéance verte.

## Proposition de sprint
Choix du Scrum Master, à valider avec l’équipe.

| Priorité | Carte | Liste proposée | Raison |
|---|---|---|---|
| 1 | Configurer le dépôt Git | À faire (Sprint) | tout le reste en dépend |
| 2 | Rédiger le README | À faire (Sprint) | chacun doit pouvoir installer le projet |
| 3 | Maquette de la page d'accueil | À faire (Sprint) | précède le développement de l'interface |
| 4 | Créer un compte utilisateur | À faire (Sprint) | nécessaire pour se connecter |
| 5 | Se connecter | À faire (Sprint) | nécessaire pour réserver |
| 6 | Réserver une salle | À faire (Sprint) | cœur du service |
| 7 | Rechercher une salle libre | Backlog | une liste simple des salles suffit au départ |
| 8 | Annuler une réservation | Backlog | dépend de la réservation |

## Simulation de l'avancement
Commentaires possibles, à adapter à ce qui se passe réellement :
- vers En cours : `Je commence, branche feature/connexion créée.`
- vers En revue : `Pull request ouverte, prête à être relue.`
- vers Terminé, par le relecteur : `Critères d'acceptation vérifiés, checklist validée.`

Essayer ensuite le filtre (touche F) sur un membre puis sur l'étiquette Back, et ouvrir Menu → Activité.

## Power-Ups à ajouter
Calendrier : ajouté. GitHub et Confluence demandent une autorisation de compte et ne sont pas activés.
