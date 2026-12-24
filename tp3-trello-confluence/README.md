# TP 3 : Trello et Confluence (RoomBook)

Contenus prêts à coller pour l'énoncé « Collaborer avec Trello et Confluence ». Le plus simple est d'ouvrir `a-coller.html` dans le navigateur : chaque bloc a un bouton **Copier** qui conserve titres, listes et tableaux.

Les repères `{{…}}` signalent ce que seule l'équipe peut fournir (noms, dates, adresses). Aucun ne doit rester à la fin.

## Avant de commencer
- Numéro d'équipe et adresses e-mail des coéquipiers (au moins 4 personnes) et de l'enseignante.
- Rôles : Product Owner, Scrum Master, développeurs, rédacteur.
- Les offres gratuites suffisent : Trello Free accepte 10 collaborateurs par espace de travail et 250 exécutions d'automatisation par mois ([source](https://support.atlassian.com/trello/docs/which-trello-plan-is-best-for-me/)) ; Confluence Free, 10 utilisateurs selon l'énoncé.

## Déroulé

| # | Action | Qui | Contenu |
|---|---|---|---|
| 1 | Espace de travail, tableau, listes, étiquettes, invitations | Scrum Master | [tableau.md](trello/tableau.md) |
| 2 | Saisir et enrichir les 8 cartes | Product Owner | [cartes.md](trello/cartes.md) |
| 3 | Deux règles d'automatisation et Power-Ups | Scrum Master | [tableau.md](trello/tableau.md) |
| 4 | Site `roombook-equipeN`, espace RoomBook (clé ROOM), invitations | Scrum Master | |
| 5 | Page d'accueil et arborescence | Scrum Master | [00](confluence/00-accueil.md), [01](confluence/01-pages-de-section.md) |
| 6 | Exigences et user stories | Product Owner | [02](confluence/02-exigences-produit.md), [03](confluence/03-user-stories-sprint-1.md) |
| 7 | Réunion de planification, puis compte rendu | toute l'équipe, rédacteur | [05](confluence/05-sprint-planning.md) |
| 8 | Schéma, guide d'installation, décision | développeurs | [04](confluence/04-schema-base-de-donnees.md), [06](confluence/06-installer-le-projet-en-local.md), [07](confluence/07-choix-base-de-donnees.md) |
| 9 | Simulation du sprint sur Trello | développeurs, relecteur | [tableau.md](trello/tableau.md) |
| 10 | Édition à deux, commentaires, historique, observation | deux personnes | [08](confluence/08-collaboration.md) |
| 11 | Liens croisés Trello et Confluence | tous | voir ci-dessous |
| 12 | Bug de double réservation et post-mortem | développeur, rédacteur | [bug.md](trello/bug.md), [09](confluence/09-post-mortem.md) |
| 13 | Captures et document à remettre | rédacteur | [livrable.md](livrable.md) |

## Liens croisés (partie 3)
1. Adresse du tableau Trello collée dans la page d'accueil, affichage **intégré**.
2. Adresse de la carte « Se connecter » collée dans « User stories du sprint 1 », affichage **carte**.
3. Lien de la page « Exigences produit » joint à la carte « Se connecter », puis aux autres user stories (la règle d'équipe le demande).
4. Carte du bug et page de post-mortem liées dans les deux sens.

## Contrôle avant remise

| Critère | Points | À vérifier |
|---|---|---|
| Tableau Trello | 4 | cinq listes dans l'ordre, 8 user stories, étiquettes, au moins 2 cartes dans le Backlog |
| Cartes enrichies | 3 | critères d'acceptation, checklist, échéance et membre sur les cartes du sprint |
| Automatisation | 2 | règle Terminé testée, justification écrite dans le livrable |
| Structure Confluence | 3 | accueil complet, 5 sections, pages enfants bien imbriquées |
| Qualité des pages | 4 | tâches assignées et datées, guide testé par un coéquipier |
| Traçabilité | 2 | les 4 liens ci-dessus, règles d'équipe sur l'accueil |
| Synthèse | 2 | carte Bug complète, post-mortem lié, carte dans Terminé |
