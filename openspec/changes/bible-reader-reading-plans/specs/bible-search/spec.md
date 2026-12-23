# Spec Delta

## Purpose

Permet à l'utilisateur de rechercher des versets dans la Bible et de parcourir les résultats paginés avant d'ouvrir le passage dans le lecteur.

## ADDED Requirements

### Requirement: Recherche de versets
L'application SHALL envoyer `GET /bible/search` avec la requête `q`, la traduction active, `lang=fr` et le numéro de page, et afficher les versets retournés (`data`) avec leur référence et leur texte.

#### Scenario: Recherche avec résultats
- **WHEN** l'utilisateur saisit une requête non vide et lance la recherche
- **THEN** l'application appelle `GET /bible/search?q=<requête>&translation=<code>&lang=fr&page=1` et affiche les versets avec livre, chapitre, numéro de verset et texte

#### Scenario: Requête vide
- **WHEN** l'utilisateur soumet une requête vide ou composée uniquement d'espaces
- **THEN** l'application n'appelle pas l'API et n'affiche aucun résultat

#### Scenario: Aucun résultat
- **WHEN** `GET /bible/search` retourne une liste `data` vide
- **THEN** l'application affiche un état « aucun verset trouvé » pour la requête saisie

#### Scenario: Échec de la recherche
- **WHEN** `GET /bible/search` échoue
- **THEN** l'application affiche un message d'erreur avec une action Réessayer sans effacer la requête saisie

### Requirement: Pagination « Charger plus »
L'application SHALL proposer de charger la page suivante tant que les résultats affichés sont inférieurs au total `meta.total`, en incrémentant le paramètre `page` et en ajoutant les nouveaux versets à la liste existante.

#### Scenario: Charger la page suivante
- **WHEN** l'utilisateur tape sur « Charger plus » et que `meta.total` est supérieur au nombre de résultats déjà affichés
- **THEN** l'application appelle `GET /bible/search` avec `page` incrémenté et ajoute les nouveaux versets à la suite des résultats existants

#### Scenario: Tous les résultats sont chargés
- **WHEN** le nombre de résultats affichés atteint `meta.total`
- **THEN** l'action « Charger plus » n'est plus affichée

#### Scenario: Échec du chargement de la page suivante
- **WHEN** l'appel de la page suivante échoue
- **THEN** l'application conserve les résultats déjà affichés et signale l'erreur sans réinitialiser la recherche

### Requirement: Ouverture d'un résultat dans le lecteur
L'application SHALL ouvrir le lecteur biblique sur le livre et le chapitre du verset sélectionné lorsqu'un résultat de recherche est tapé.

#### Scenario: Sélection d'un résultat
- **WHEN** l'utilisateur tape sur un résultat de recherche
- **THEN** l'application ouvre le lecteur biblique positionné sur le livre et le chapitre de ce verset
