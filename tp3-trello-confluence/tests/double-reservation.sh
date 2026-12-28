#!/usr/bin/env bash
# Test de non-régression : deux demandes simultanées ne donnent qu'une réservation.
# Prérequis : psql et une base PostgreSQL 16 de test.
# La connexion se règle avec les variables standard PGHOST, PGPORT, PGUSER, PGDATABASE.
# Tout est créé dans le schéma test_roombook, supprimé à la fin.
set -euo pipefail

export PGOPTIONS="-c search_path=test_roombook,public -c client_min_messages=error"
sql() { psql -qAt -v ON_ERROR_STOP=1 "$@"; }
trap 'sql -c "DROP SCHEMA IF EXISTS test_roombook CASCADE"' EXIT

sql <<'SQL'
CREATE EXTENSION IF NOT EXISTS btree_gist SCHEMA public;
DROP SCHEMA IF EXISTS test_roombook CASCADE;
CREATE SCHEMA test_roombook;
CREATE TABLE reservations (
    id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    salle      TEXT NOT NULL,
    creneau    TSTZRANGE NOT NULL CHECK (NOT isempty(creneau)),
    annulee_le TIMESTAMPTZ
);
SQL

# Même logique que l'API : vérifier que la salle est libre, puis enregistrer.
reserver() {
    sql <<SQL || true
BEGIN;
SELECT NOT EXISTS (
    SELECT 1 FROM reservations
    WHERE salle = 'Salle 12' AND annulee_le IS NULL AND creneau && '$1'
) AS libre \gset
SELECT pg_sleep(1) \g /dev/null
\if :libre
INSERT INTO reservations (salle, creneau) VALUES ('Salle 12', '$1');
\endif
COMMIT;
SQL
}

deux_demandes() {
    sql -c "TRUNCATE reservations"
    reserver '[2027-01-04 10:00,2027-01-04 12:00)' 2>/dev/null &
    reserver '[2027-01-04 10:00,2027-01-04 12:00)' 2>/dev/null &
    wait
    sql -c "SELECT count(*) FROM reservations"
}

verifier() {
    if [ "$2" = "$3" ]; then echo "OK    $1 : $3"; else echo "ECHEC $1 : $3 au lieu de $2"; exit 1; fi
}

verifier "sans contrainte, le bug est reproduit" 2 "$(deux_demandes)"

sql <<'SQL'
TRUNCATE reservations;
ALTER TABLE reservations
    ADD CONSTRAINT pas_de_chevauchement
    EXCLUDE USING gist (salle WITH =, creneau WITH &&)
    WHERE (annulee_le IS NULL);
SQL
verifier "avec contrainte, demandes simultanées" 1 "$(deux_demandes)"

sql -c "INSERT INTO reservations (salle, creneau) VALUES ('Salle 12', '[2027-01-04 11:00,2027-01-04 13:00)')" 2>/dev/null || true
verifier "chevauchement partiel refusé" 1 "$(sql -c "SELECT count(*) FROM reservations")"

sql -c "INSERT INTO reservations (salle, creneau) VALUES ('Salle 12', '[2027-01-04 12:00,2027-01-04 13:00)')"
verifier "créneau suivant accepté" 2 "$(sql -c "SELECT count(*) FROM reservations")"
