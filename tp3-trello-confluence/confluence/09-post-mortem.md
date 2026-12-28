# 2026-12-28 · Post-mortem : double réservation

**Carte Trello :** [Double réservation possible sur le même créneau](https://trello.com/c/MB9zHfnt)

**Participants :** Abdessamad El jazouly

> [!WARNING]
> Incident fictif, donné par l'exercice de synthèse du TP. Le problème et la correction ont été vérifiés sur une base PostgreSQL 16 de test.

## Résumé

Un utilisateur a pu réserver une salle déjà réservée sur le même créneau. Les deux réservations ont été confirmées. Cette page décrit les causes et les améliorations, sans chercher de responsable.

## Chronologie

| Heure | Événement |
|---|---|
| Avant 09:12 | Un utilisateur signale la double réservation (scénario) |
| 09:12 | Carte Bug créée en haut de « À faire (Sprint) » |
| 09:14 | Échéance fixée à 48 heures |
| 09:19 | Problème reproduit : deux demandes simultanées sont enregistrées |
| 09:19 | Correction testée : une seule des deux demandes est enregistrée |

## Cause probable

L'API vérifie que la salle est libre, puis enregistre la réservation, en deux opérations séparées. Si deux demandes arrivent presque en même temps, chacune voit la salle libre et les deux sont enregistrées. Un contrôle limité aux heures de début identiques laisserait aussi passer un chevauchement partiel. Dans les deux cas, la base n'avait aucune règle pour refuser la seconde réservation.

## Pourquoi ne l'a-t-on pas vu plus tôt ?

- Aucun test ne couvrait deux réservations simultanées ou qui se chevauchent.
- La relecture n'incluait pas de vérification des règles métier dans la base.

## Correction

La règle est placée dans PostgreSQL, qui refuse tout chevauchement entre réservations actives :

```sql
CREATE EXTENSION IF NOT EXISTS btree_gist;

ALTER TABLE reservations
    ADD CONSTRAINT pas_de_chevauchement
    EXCLUDE USING gist (salle WITH =, creneau WITH &&)
    WHERE (annulee_le IS NULL);
```

Les doublons existants doivent être traités avant l'ajout de la contrainte, sinon PostgreSQL la refuse. L'API transforme ensuite l'erreur en réponse 409 avec le message « Cette salle est déjà réservée sur ce créneau ». Pendant le test, deux demandes simultanées ont aussi provoqué une erreur d'interblocage (`deadlock detected`) : l'API doit la traiter en relançant la demande une fois.

## Actions

Test ajouté au niveau de la base : [double-reservation.sh](../tests/double-reservation.sh). Il couvre les deux premiers points.

- [x] Ajouter un test automatisé avec deux réservations simultanées (responsable : Abdessamad El jazouly), avant le 31/12/2026
- [x] Ajouter un test avec un chevauchement partiel (responsable : Abdessamad El jazouly), avant le 31/12/2026
- [ ] Traiter les erreurs 409 et d'interblocage dans l'API (responsable : Abdessamad El jazouly), avant le 31/12/2026
- [ ] Abdessamad El jazouly ajouter la vérification des règles métier à la relecture des pull requests, avant le 31/12/2026
