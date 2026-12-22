# Spec Delta

## Purpose

Permet à l'utilisateur de rechercher des contenus par texte libre via la recherche globale tolérante aux fautes (`GET /search`) et d'afficher les résultats paginés avec accès au détail.

## ADDED Requirements

### Requirement: Recherche globale de contenus
L'application SHALL appeler `GET /search` avec le paramètre `q` contenant la requête de l'utilisateur et afficher les `SearchHit` retournés (id, title, type, categoryId, intervenantId, publishedAt) ainsi que les métadonnées `meta` (`total`, `page`, `perPage`, `query`).

#### Scenario: Recherche avec résultats
- **WHEN** l'utilisateur saisit une requête non vide dans le champ de recherche et la valide
- **THEN** l'application appelle `GET /search?q=<requête>&page=1&lang=fr` (public, sans authentification requise)
- **AND** l'application affiche la liste des résultats avec leur titre et leur type (vidéo, audio, article)

#### Scenario: Recherche vide ou sans résultat
- **WHEN** la requête est vide
- **THEN** l'application n'appelle pas `GET /search` et n'affiche aucun résultat
- **AND** lorsque `GET /search` retourne `data: []`, l'application affiche un état « aucun résultat »

#### Scenario: Recherche tolérante aux fautes
- **WHEN** l'utilisateur saisit une requête contenant une faute de frappe
- **THEN** l'application transmet la requête telle quelle à `GET /search` (qui est tolérante aux fautes côté API) et affiche les résultats retournés par l'API

### Requirement: Filtrage et pagination des résultats de recherche
L'application SHALL permettre de filtrer les résultats par `type` (`video`, `audio`, `article`) et de naviguer entre les pages via `page` et `perPage` transmis à `GET /search`.

#### Scenario: Filtrer les résultats par type
- **WHEN** l'utilisateur sélectionne un type parmi Vidéos, Audio ou Articles dans la vue de recherche
- **THEN** l'application appelle `GET /search?q=<requête>&type=<type>&page=1` et affiche uniquement les résultats de ce type

#### Scenario: Pagination des résultats
- **WHEN** `meta.total` dépasse `meta.perPage` et l'utilisateur demande la page suivante
- **THEN** l'application appelle `GET /search?q=<requête>&page=<page+1>` et affiche les résultats de la nouvelle page

#### Scenario: Erreur API de recherche
- **WHEN** `GET /search` retourne HTTP 400 (requête invalide) ou HTTP 429 (trop de requêtes)
- **THEN** l'application affiche un message d'erreur explicite sans bloquer la saisie d'une nouvelle requête

### Requirement: Ouverture du détail depuis la recherche
L'application SHALL ouvrir l'écran de détail existant lorsqu'un utilisateur sélectionne un résultat de recherche.

#### Scenario: Sélection d'un résultat
- **WHEN** l'utilisateur tape sur un résultat de recherche
- **THEN** l'application ouvre l'écran de détail du contenu identifié par le `id` du `SearchHit`, qui charge les informations complètes via `GET /contents/{id}`
