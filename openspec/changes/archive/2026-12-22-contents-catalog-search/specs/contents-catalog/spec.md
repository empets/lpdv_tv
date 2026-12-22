# Spec Delta

## Purpose

Permet à l'utilisateur de parcourir le catalogue complet des contenus (vidéos, audios, articles) dans une page dédiée, avec filtres par type, tris, pagination et accès au détail d'un contenu.

## ADDED Requirements

### Requirement: Affichage paginé du catalogue de contenus
L'application SHALL appeler `GET /contents` et afficher les contenus retournés sous forme de liste paginée, avec les métadonnées de pagination (`total`, `page`, `perPage`, `lastPage`).

#### Scenario: Chargement initial du catalogue
- **WHEN** l'utilisateur ouvre la page des contenus
- **THEN** l'application appelle `GET /contents` (public, sans authentification requise) avec les paramètres par défaut `page=1`, `perPage` et `lang=fr`
- **AND** l'application affiche les cartes de contenus (titre, intervenant, vignette, durée) et la pagination correspondante

#### Scenario: Navigation entre pages
- **WHEN** l'utilisateur sélectionne la page suivante ou précédente et que cette page est comprise entre 1 et `lastPage`
- **THEN** l'application appelle `GET /contents` avec le paramètre `page` correspondant et remplace la liste affichée
- **AND** les contrôles Précédent/Suivant sont désactivés aux bornes (`page == 1`, `page == lastPage`)

#### Scenario: Erreur réseau ou API
- **WHEN** l'appel `GET /contents` échoue (erreur réseau, HTTP 400 ou HTTP 429)
- **THEN** l'application affiche un message d'erreur ou un état vide sans bloquer la navigation

### Requirement: Filtrage du catalogue par type
L'application SHALL proposer les filtres Tous, Vidéos, Audio, Articles et transmettre le paramètre `type` (`video`, `audio`, `article`) à `GET /contents` ; le filtre Tous n'envoie pas de paramètre `type`.

#### Scenario: Filtrer par type
- **WHEN** l'utilisateur sélectionne le filtre Vidéos, Audio ou Articles
- **THEN** l'application appelle `GET /contents?type=<type>&page=1` et n'affiche que les contenus de ce type

#### Scenario: Revenir au filtre Tous
- **WHEN** l'utilisateur sélectionne le filtre Tous
- **THEN** l'application appelle `GET /contents` sans paramètre `type` et réinitialise la pagination à la page 1

### Requirement: Tri du catalogue
L'application SHALL proposer les tris Récents, Plus vus et Titre, correspondant au paramètre `sort` (`recent`, `popular`, `title`) de `GET /contents`.

#### Scenario: Appliquer un tri
- **WHEN** l'utilisateur sélectionne Récents, Plus vus ou Titre
- **THEN** l'application appelle `GET /contents` avec `sort=recent`, `sort=popular` ou `sort=title`, remet la page à 1 et affiche la liste triée

### Requirement: Ouverture du détail d'un contenu depuis le catalogue
L'application SHALL naviguer vers l'écran de détail existant lorsqu'un utilisateur sélectionne un contenu de la liste du catalogue.

#### Scenario: Sélection d'un contenu
- **WHEN** l'utilisateur tape sur une carte de contenu du catalogue
- **THEN** l'application ouvre l'écran de détail de ce contenu en utilisant son `id` ou `slug` pour appeler `GET /contents/{idOrSlug}`

#### Scenario: Catalogue vide
- **WHEN** `GET /contents` retourne une liste vide pour les critères courants
- **THEN** l'application affiche un état vide explicite (aucun contenu trouvé) avec la possibilité de modifier les filtres
