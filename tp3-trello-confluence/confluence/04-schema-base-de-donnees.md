# Schéma de la base de données
Parent : Architecture. Schéma proposé pour le sprint 1, à valider par les développeurs.

<!-- contenu -->
La base PostgreSQL contient trois tables. Une réservation relie un utilisateur à une salle sur un créneau.

| Table | Colonnes principales | Rôle |
|---|---|---|
| utilisateurs | id, email (unique), mot_de_passe_hash, echecs_connexion, bloque_jusqu_a | Comptes et blocage après 5 échecs |
| salles | nom (clé primaire), capacite | Salles réservables |
| reservations | id, salle, utilisateur_id, creneau, annulee_le | Réservations actives et annulées |

## Règles portées par la base
- Une adresse e-mail ne correspond qu'à un seul compte.
- La capacité d'une salle est strictement positive.
- Un créneau n'est jamais vide.
- Une annulation renseigne la date `annulee_le` : l'historique est conservé.

## Script SQL

```sql
CREATE TABLE utilisateurs (
    id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email             TEXT NOT NULL UNIQUE,
    mot_de_passe_hash TEXT NOT NULL,
    echecs_connexion  INT NOT NULL DEFAULT 0,
    bloque_jusqu_a    TIMESTAMPTZ
);

CREATE TABLE salles (
    nom      TEXT PRIMARY KEY,
    capacite INT NOT NULL CHECK (capacite > 0)
);

CREATE TABLE reservations (
    id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    salle          TEXT NOT NULL REFERENCES salles (nom),
    utilisateur_id BIGINT NOT NULL REFERENCES utilisateurs (id),
    creneau        TSTZRANGE NOT NULL CHECK (NOT isempty(creneau)),
    annulee_le     TIMESTAMPTZ
);
```

La contrainte qui interdit les chevauchements a été ajoutée après le bug de double réservation : voir le post-mortem dans la section Réunions.
<!-- fin -->

La dernière phrase s'ajoute seulement une fois la partie 4 traitée.
