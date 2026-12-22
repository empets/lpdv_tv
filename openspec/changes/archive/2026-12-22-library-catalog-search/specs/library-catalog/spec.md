# Spec Delta

## Purpose

Permet à l'utilisateur de parcourir le catalogue de la librairie (ouvrages physiques, ebooks, livres audio) dans une page dédiée, avec filtre par format, états de chargement/erreur/vide et accès au détail d'un ouvrage.

## ADDED Requirements

### Requirement: Affichage du catalogue de la librairie
L'application SHALL appeler `GET /books` et afficher les ouvrages retournés sous forme de grille de cartes (couverture, badge de format, titre, prix en XOF ou mention gratuit).

#### Scenario: Chargement initial du catalogue
- **WHEN** l'utilisateur ouvre la page Librairie
- **THEN** l'application appelle `GET /books` (public, sans authentification requise) avec `lang=fr`
- **AND** l'application affiche la grille des ouvrages avec couverture, format, titre et prix

#### Scenario: État vide du catalogue
- **WHEN** `GET /books` retourne une liste vide
- **THEN** l'application affiche un état vide explicite (aucun ouvrage disponible)

#### Scenario: Échec réseau ou API
- **WHEN** l'appel `GET /books` échoue (erreur réseau, HTTP 400 ou HTTP 429)
- **THEN** l'application affiche un message d'erreur avec une action Réessayer sans bloquer la navigation

### Requirement: Filtrage du catalogue par format
L'application SHALL proposer les filtres Tous formats, Physique, Ebook et Audio et transmettre le paramètre `format` (`papier`, `ebook`, `audio`) à `GET /books` ; le filtre Tous formats n'envoie pas de paramètre `format`.

#### Scenario: Filtrer par format
- **WHEN** l'utilisateur sélectionne Physique, Ebook ou Audio
- **THEN** l'application appelle `GET /books?format=<format>&lang=fr` et n'affiche que les ouvrages correspondants

#### Scenario: Revenir à Tous formats
- **WHEN** l'utilisateur sélectionne Tous formats
- **THEN** l'application appelle `GET /books?lang=fr` sans paramètre `format` et affiche tout le catalogue

#### Scenario: Format sans résultat
- **WHEN** `GET /books?format=<format>` retourne une liste vide
- **THEN** l'application affiche un état vide explicite tout en laissant les filtres accessibles

### Requirement: Ouverture du détail d'un ouvrage
L'application SHALL ouvrir l'écran de détail existant lorsqu'un utilisateur sélectionne une carte d'ouvrage du catalogue.

#### Scenario: Sélection d'un ouvrage
- **WHEN** l'utilisateur tape sur une carte d'ouvrage
- **THEN** l'application ouvre l'écran de détail de cet ouvrage, qui charge les informations complètes via `GET /books/{idOrSlug}`

### Requirement: Point d'entrée depuis l'accueil
L'application SHALL permettre d'ouvrir la page Librairie depuis l'action « Tout voir » de la section « Nos livres » de l'écran d'accueil.

#### Scenario: Ouvrir la librairie depuis l'accueil
- **WHEN** l'utilisateur tape sur « Tout voir » de la section « Nos livres » de l'accueil
- **THEN** l'application navigue vers la page Librairie et charge le catalogue
