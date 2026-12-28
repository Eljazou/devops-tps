# Carte de bug (partie 4)
Titre : `Double réservation possible sur le même créneau`. Étiquettes : Bug, Back. Position : en haut de **À faire (Sprint)**. Échéance : 48 heures. Membre : ajouté par la règle 2. Pièce jointe : lien de la page de post-mortem.

Checklist : la « Définition de terminé » habituelle, plus `Test automatisé de non-régression ajouté`.

Faire ensuite avancer la carte jusqu'à Terminé, avec un commentaire à chaque étape.

<!-- contenu -->
Un utilisateur a pu réserver une salle déjà réservée par une autre personne sur le même créneau.

### Étapes pour reproduire
1. Se connecter avec le compte A et réserver la Salle 12 de 10 h à 12 h.
2. Se connecter avec le compte B, dans un autre navigateur.
3. Réserver la Salle 12, le même jour, de 10 h à 12 h.
4. Recommencer avec un créneau qui chevauche le premier, de 11 h à 13 h.

### Résultat attendu
La seconde réservation est refusée avec le message « Cette salle est déjà réservée sur ce créneau ». Rien n'est enregistré.

### Résultat obtenu
La seconde réservation est confirmée. Les deux utilisateurs ont une réservation valide pour la même salle.

### Impact
Deux groupes se présentent dans la même salle. Le critère d'acceptation « sans conflit » de la carte « Réserver une salle » n'est pas respecté.
<!-- fin -->
