# TP 3 : Trello et Confluence (RoomBook)

- [Document à remettre](livrable.md), aussi en [version Word](livrable.docx)
- [Tableau Trello](https://trello.com/b/I4yqI85p/roombook-sprint-1) (accès sur invitation)
- [Espace Confluence](https://eljazouly.atlassian.net/wiki/spaces/ROOM/overview) (accès sur invitation)

## Contenu du dossier

| Dossier | Contenu |
|---|---|
| `trello/` | Réglages du tableau, texte des cartes et du bug |
| `confluence/` | Copie des pages de l'espace |
| `tests/` | Test de non-régression du bug de double réservation |
| `captures/` | Captures du document à remettre |

## Lancer le test

Il faut `psql` et une base PostgreSQL 16 de test, dont l'adresse est donnée par les variables `PGHOST`, `PGPORT`, `PGUSER` et `PGDATABASE`.

```bash
./tests/double-reservation.sh
```

## À compléter par l'équipe

- [ ] Numéro d'équipe, noms et rôles : [document à remettre](livrable.md), page d'accueil Confluence, nom de l'espace de travail Trello
- [ ] Inviter les coéquipiers et l'enseignante sur Trello et Confluence
- [ ] Répartir les cartes du sprint
- [ ] Mentionner un coéquipier en commentaire sur la carte « Se connecter »
- [ ] Modifier une page à deux, commenter et résoudre : [étapes](confluence/08-collaboration.md)
- [ ] Faire tester le guide d'installation par un coéquipier
