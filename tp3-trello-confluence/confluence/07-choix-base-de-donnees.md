# Choix de la base de données

`Proposée`

| Rubrique | Valeur |
|---|---|
| Date | 28/12/2026 |
| Personnes impliquées | Abdessamad El jazouly (à valider par Mohamed Yawina) |

## Contexte
RoomBook enregistre des utilisateurs, des salles et des réservations, fortement liés entre eux. Une salle ne doit jamais être réservée deux fois sur le même créneau, même si deux demandes arrivent en même temps. La base doit aussi être gratuite et facile à lancer avec Docker.

## Options envisagées

| Option | Avantages | Inconvénients |
|---|---|---|
| PostgreSQL | Transactions complètes ; types d'intervalles et contrainte d'exclusion, qui interdisent les chevauchements directement dans la base | Contrainte d'exclusion peu connue des débutants |
| MySQL | Très répandu ; transactions avec InnoDB ; beaucoup de documentation | Pas de contrainte d'exclusion : le contrôle des chevauchements repose sur le code et des verrous |
| MongoDB | Schéma souple ; démarrage rapide | Données relationnelles mal adaptées aux documents ; non-chevauchement à gérer dans l'application |

## Décision
Nous retenons **PostgreSQL 16**. C'est la seule des trois options qui garantit l'absence de chevauchement par une simple contrainte, quel que soit le code qui écrit dans la base.

## Conséquences

- L'image `postgres:16` est utilisée sur tous les postes.
- Les règles essentielles sont écrites dans le schéma, pas seulement dans l'API.
- L'équipe doit apprendre à utiliser les types d'intervalles.
