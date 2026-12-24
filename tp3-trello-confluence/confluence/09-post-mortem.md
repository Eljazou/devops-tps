# {{AAAA-MM-JJ}} · Post-mortem : double réservation
Parent : Réunions. Le scénario est fictif : relever les heures réelles de la simulation dans l'activité de la carte Trello.

À insérer à la main : lien de la carte du bug, tâches avec `[]`, `@` et `//`.

<!-- contenu -->
**Carte Trello :** {{lien de la carte}}
**Participants :** {{@nom, @nom, @nom, @nom}}

## Résumé
Un utilisateur a pu réserver une salle déjà réservée sur le même créneau. Les deux réservations ont été confirmées. Cette page décrit les causes et les améliorations, sans chercher de responsable.

## Chronologie

| Heure | Événement |
|---|---|
| {{heure}} | Un utilisateur signale la double réservation |
| {{heure}} | Carte Bug créée, assignée, échéance à 48 heures |
| {{heure}} | Problème reproduit avec deux comptes |
| {{heure}} | Correction proposée en pull request |
| {{heure}} | Correction relue, carte dans Terminé |

## Cause probable
L'API vérifie que la salle est libre, puis enregistre la réservation, en deux opérations séparées. Si deux demandes arrivent presque en même temps, chacune voit la salle libre et les deux sont enregistrées. Un contrôle limité aux heures de début identiques laisserait aussi passer un chevauchement partiel. Dans les deux cas, la base n'avait aucune règle pour refuser la seconde réservation.

## Pourquoi ne l'a-t-on pas vu plus tôt ?
- Aucun test ne couvrait deux réservations simultanées ou qui se chevauchent.
- La relecture n'incluait pas de vérification des règles métier dans la base.

## Correction
La règle est placée dans PostgreSQL, qui refuse désormais tout chevauchement entre réservations actives :

```sql
CREATE EXTENSION IF NOT EXISTS btree_gist;

ALTER TABLE reservations
    ADD CONSTRAINT pas_de_chevauchement
    EXCLUDE USING gist (salle WITH =, creneau WITH &&)
    WHERE (annulee_le IS NULL);
```

Les doublons existants doivent être traités avant l'ajout de la contrainte, sinon PostgreSQL la refuse. L'API transforme ensuite l'erreur en réponse 409 avec le message « Cette salle est déjà réservée sur ce créneau ».

## Actions
- {{@nom}} ajouter un test automatisé avec deux réservations simultanées, avant le {{date}}
- {{@nom}} ajouter un test avec un chevauchement partiel, avant le {{date}}
- {{@nom}} prévenir les utilisateurs concernés et les replacer dans une autre salle, avant le {{date}}
- {{@nom}} mettre à jour la page « Schéma de la base de données », avant le {{date}}

## Ce qui a bien fonctionné
- {{à compléter par l'équipe}}
<!-- fin -->
