# Spec Delta

## Purpose

Permet à l'utilisateur connecté de retrouver ses versets marqués et d'ajouter ou retirer un marque-page sur un verset depuis le lecteur biblique.

## ADDED Requirements

### Requirement: Chargement des marque-pages
L'application SHALL charger les marque-pages de l'utilisateur connecté via `GET /bible/marks` et afficher la liste des versets marqués (`bookmarks` : livre, chapitre, verset) ; en cas d'échec, le lecteur reste utilisable.

#### Scenario: Affichage des marque-pages
- **WHEN** l'utilisateur ouvre la liste des marque-pages
- **THEN** l'application appelle `GET /bible/marks` avec le jeton Bearer et affiche chaque marque-page avec sa référence

#### Scenario: Aucun marque-page
- **WHEN** `GET /bible/marks` retourne une liste `bookmarks` vide
- **THEN** l'application affiche un état vide explicite

#### Scenario: Échec du chargement des marque-pages
- **WHEN** `GET /bible/marks` échoue (réseau ou HTTP)
- **THEN** l'application affiche un message d'erreur avec une action Réessayer sans empêcher la lecture de la Bible

### Requirement: Basculer un marque-page sur un verset
L'application SHALL permettre de marquer ou retirer un marque-page sur un verset via `PUT /bible/marks` avec le corps `{book, chapter, verse, bookmarked}`, et refléter le nouvel état après succès.

#### Scenario: Marquer un verset
- **WHEN** l'utilisateur tape sur l'action marque-page d'un verset non marqué
- **THEN** l'application appelle `PUT /bible/marks` avec `bookmarked: true` et affiche le verset comme marqué après succès

#### Scenario: Retirer un marque-page
- **WHEN** l'utilisateur tape sur l'action marque-page d'un verset déjà marqué
- **THEN** l'application appelle `PUT /bible/marks` avec `bookmarked: false` et affiche le verset comme non marqué après succès

#### Scenario: Échec de la bascule
- **WHEN** `PUT /bible/marks` échoue
- **THEN** l'application signale l'erreur et laisse l'état de marque-page du verset inchangé

### Requirement: Ouverture d'un marque-page dans le lecteur
L'application SHALL ouvrir le lecteur biblique sur le livre et le chapitre d'un marque-page sélectionné.

#### Scenario: Sélection d'un marque-page
- **WHEN** l'utilisateur tape sur un marque-page de la liste
- **THEN** l'application ouvre le lecteur biblique sur le livre et le chapitre correspondant
