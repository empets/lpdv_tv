# Spec Delta

## Purpose

Permet à l'utilisateur de rechercher un ouvrage dans la librairie par texte libre, combiné au filtre de format courant, à partir des ouvrages retournés par `GET /books`.

## ADDED Requirements

### Requirement: Recherche d'ouvrages dans la librairie
L'application SHALL fournir un champ de recherche qui filtre les ouvrages du catalogue chargés via `GET /books` en comparant la requête au titre, à la description, au nom de l'auteur et à la catégorie, sans tenir compte de la casse ni des accents.

#### Scenario: Recherche avec résultats
- **WHEN** l'utilisateur saisit une requête non vide dans le champ de recherche
- **THEN** l'application filtre localement les ouvrages déjà chargés et affiche uniquement ceux dont le titre, la description, l'auteur ou la catégorie correspond
- **AND** aucun nouvel appel à `GET /books` n'est nécessaire pour filtrer les ouvrages déjà chargés

#### Scenario: Recherche insensible à la casse et aux accents
- **WHEN** l'utilisateur saisit « grace » alors que le titre contient « Grâce » ou « GRÂCE »
- **THEN** l'ouvrage correspondant est inclus dans les résultats

#### Scenario: Recherche sans résultat ou vide
- **WHEN** la requête ne correspond à aucun ouvrage du catalogue courant
- **THEN** l'application affiche un état « aucun ouvrage trouvé »
- **AND** lorsque la requête est vide, l'application affiche tous les ouvrages du catalogue courant

### Requirement: Combinaison de la recherche et du filtre de format
L'application SHALL appliquer la recherche sur les ouvrages correspondant au format sélectionné, et réappliquer la requête courante lorsqu'un format change.

#### Scenario: Changer de format avec une recherche active
- **WHEN** une recherche est saisie et l'utilisateur sélectionne un autre format
- **THEN** l'application appelle `GET /books?format=<format>&lang=fr` puis filtre les résultats avec la requête courante

#### Scenario: Changer la recherche après un filtre de format actif
- **WHEN** un format est sélectionné et l'utilisateur modifie la requête de recherche
- **THEN** l'application filtre uniquement parmi les ouvrages du format courant sans recharger le format

### Requirement: Effacement de la recherche
L'application SHALL permettre d'effacer la requête de recherche et de réafficher la liste complète des ouvrages du format courant.

#### Scenario: Effacer la recherche
- **WHEN** l'utilisateur efface le contenu du champ de recherche
- **THEN** l'application réaffiche tous les ouvrages du format courant
