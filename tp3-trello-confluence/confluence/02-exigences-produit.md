# Exigences produit
Parent : Spécifications. Modèle : **Exigences produit**.

À insérer à la main : `/statut` en haut de page, BROUILLON puis EN REVUE quand la page est prête.

<!-- contenu -->
| Rubrique | Valeur |
|---|---|
| Propriétaire du document | {{@Product Owner}} |
| Version cible | Sprint 1 |
| Dernière revue | {{date}} |

## Contexte
Les étudiants et les enseignants n'ont pas de moyen simple de savoir quelle salle est libre, et deux groupes peuvent se retrouver au même endroit. RoomBook permet de rechercher une salle sur un créneau, de la réserver et d'annuler sa réservation. L'objectif principal est qu'une salle ne soit jamais réservée deux fois sur le même créneau.

## Exigences
| Titre | Description | Étiquettes | Priorité |
|---|---|---|---|
| Créer un compte utilisateur | En tant qu'étudiant, je veux créer un compte avec mon e-mail de l'école afin d'accéder au service. | Front, Back | Must have |
| Se connecter | En tant qu'utilisateur inscrit, je veux me connecter afin de retrouver mes réservations. | Front, Back | Must have |
| Rechercher une salle libre | En tant qu'utilisateur, je veux filtrer les salles par date, heure et capacité afin de trouver une salle disponible. | Front | Should have |
| Réserver une salle | En tant qu'utilisateur, je veux réserver une salle sur un créneau afin de l'occuper sans conflit. | Back | Must have |
| Annuler une réservation | En tant qu'utilisateur, je veux annuler ma réservation afin de libérer la salle. | Back | Should have |
| Maquette de la page d'accueil | En tant qu'équipe, nous voulons une maquette validée afin de développer une interface cohérente. | Front | Should have |
| Configurer le dépôt Git | En tant qu'équipe, nous voulons un dépôt avec branche main protégée afin de collaborer sans écraser le travail des autres. | DevOps | Must have |
| Rédiger le README | En tant que nouveau développeur, je veux un README clair afin d'installer le projet en moins de 15 minutes. | Doc | Must have |

## Hors périmètre du sprint 1
- Validation des réservations par un administrateur
- Réservations récurrentes
- Application mobile native

## Question ouverte
- Qui peut réserver l'amphithéâtre : tout le monde ou seulement les enseignants ?
<!-- fin -->
