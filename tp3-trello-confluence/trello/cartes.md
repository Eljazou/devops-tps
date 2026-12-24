# Les 8 cartes

Créer les titres dans la liste Backlog, puis ouvrir chaque carte pour coller sa description. Les critères de « Se connecter » viennent de l'énoncé ; les autres sont des propositions à valider par le Product Owner.

Sur chaque carte du sprint :
- checklist **Définition de terminé** : `Code relu en pull request`, `Tests unitaires passent`, `Documentation mise à jour` ;
- échéance à la fin du sprint, dans une semaine ;
- un membre, assigné seulement pendant la planification.

Commentaire à écrire sur « Se connecter » : `@{{prénom}} peux-tu valider les critères d'acceptation ?`

## Créer un compte utilisateur
Étiquettes : Front, Back

<!-- contenu -->
En tant qu'étudiant, je veux créer un compte avec mon e-mail de l'école afin d'accéder au service.

### Critères d'acceptation
- Seules les adresses du domaine de l'école sont acceptées
- Le mot de passe compte au moins 12 caractères
- Un e-mail déjà utilisé affiche un message d'erreur clair
- Un e-mail de confirmation active le compte
<!-- fin -->

## Se connecter
Étiquettes : Front, Back

<!-- contenu -->
En tant qu'utilisateur inscrit, je veux me connecter afin de retrouver mes réservations.

### Critères d'acceptation
- Connexion avec e-mail et mot de passe
- Message d'erreur explicite si les identifiants sont faux
- Après 5 échecs, le compte est bloqué 10 minutes
- La session expire après 30 minutes d'inactivité
<!-- fin -->

## Rechercher une salle libre
Étiquettes : Front

<!-- contenu -->
En tant qu'utilisateur, je veux filtrer les salles par date, heure et capacité afin de trouver une salle disponible.

### Critères d'acceptation
- Filtres par date, heure de début, heure de fin et capacité minimale
- Seules les salles libres sur tout le créneau sont affichées
- Un message s'affiche si aucune salle ne correspond
- Un créneau passé ou incohérent est refusé
<!-- fin -->

## Réserver une salle
Étiquettes : Back

<!-- contenu -->
En tant qu'utilisateur, je veux réserver une salle sur un créneau afin de l'occuper sans conflit.

### Critères d'acceptation
- Il faut être connecté pour réserver
- Deux réservations actives d'une même salle ne peuvent pas se chevaucher
- Si le créneau est pris, un message l'indique et rien n'est enregistré
- La réservation apparaît dans « Mes réservations »
<!-- fin -->

## Annuler une réservation
Étiquettes : Back

<!-- contenu -->
En tant qu'utilisateur, je veux annuler ma réservation afin de libérer la salle.

### Critères d'acceptation
- Un utilisateur ne peut annuler que ses propres réservations
- Une confirmation est demandée avant l'annulation
- Le créneau redevient immédiatement réservable
- Une réservation déjà commencée ne peut plus être annulée
<!-- fin -->

## Maquette de la page d'accueil
Étiquettes : Front

<!-- contenu -->
En tant qu'équipe, nous voulons une maquette validée afin de développer une interface cohérente.

### Critères d'acceptation
- La maquette couvre l'affichage ordinateur et mobile
- Elle montre la recherche, la connexion et la liste des salles
- Le Product Owner l'a validée en commentaire
- Le lien vers la maquette est joint à la carte
<!-- fin -->

## Configurer le dépôt Git
Étiquettes : DevOps

<!-- contenu -->
En tant qu'équipe, nous voulons un dépôt avec branche main protégée afin de collaborer sans écraser le travail des autres.

### Critères d'acceptation
- Tous les membres de l'équipe ont accès au dépôt
- Un push direct sur main est refusé
- Une pull request exige au moins une approbation
- Le fichier .gitignore exclut .env
<!-- fin -->

## Rédiger le README
Étiquettes : Doc

<!-- contenu -->
En tant que nouveau développeur, je veux un README clair afin d'installer le projet en moins de 15 minutes.

### Critères d'acceptation
- Les prérequis et leurs versions sont listés
- Les commandes d'installation peuvent être copiées telles quelles
- Un coéquipier a suivi la procédure sans aide en moins de 15 minutes
- Le README pointe vers le guide Confluence
<!-- fin -->
