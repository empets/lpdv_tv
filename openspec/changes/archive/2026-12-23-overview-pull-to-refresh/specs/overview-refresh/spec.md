# Spec Delta — overview-refresh

## Purpose

Définit le comportement du pull-to-refresh sur l'écran principal de l'application afin que l'utilisateur puisse recharger à la demande les données de l'onglet actuellement visible (Accueil, En direct ou Compte).

## ADDED Requirements

### Requirement: Le pull-to-refresh recharge l'onglet actif

L'écran principal SHALL déclencher le rechargement des données de l'onglet actif lorsqu'un geste de tirer-vers-le-bas est effectué sur son contenu, puis relâcher le geste.

#### Scenario: Geste sur l'onglet Accueil

- **WHEN** l'onglet Accueil est affiché et l'utilisateur tire vers le bas puis relâche
- **THEN** les requêtes de données de l'onglet Accueil sont relancées

#### Scenario: Geste sur l'onglet En direct

- **WHEN** l'onglet En direct est affiché et l'utilisateur tire vers le bas puis relâche
- **THEN** les requêtes de données de l'onglet En direct sont relancées

#### Scenario: Geste sur l'onglet Compte

- **WHEN** l'onglet Compte est affiché et l'utilisateur tire vers le bas puis relâche
- **THEN** le chargement du profil est relancé

#### Scenario: Geste sans mouvement

- **WHEN** l'utilisateur ne tire pas suffisamment vers le bas pour déclencher le rafraîchissement
- **THEN** aucune requête n'est relancée

### Requirement: Le geste est disponible sur chaque onglet

Le pull-to-refresh SHALL rester déclenchable sur l'onglet actif même lorsque son contenu est plus court que la hauteur de l'écran ou lorsqu'il affiche un état vide, une erreur ou un chargement.

#### Scenario: Contenu court sur l'onglet Accueil

- **WHEN** l'onglet Accueil affiche un contenu plus court que l'écran et l'utilisateur tire vers le bas
- **THEN** le rafraîchissement est déclenché

#### Scenario: État vide ou erreur sur l'onglet En direct

- **WHEN** l'onglet En direct affiche un état vide ou une erreur et l'utilisateur tire vers le bas
- **THEN** le rafraîchissement est déclenché

#### Scenario: Contenu court sur l'onglet Compte

- **WHEN** l'onglet Compte affiche un contenu plus court que l'écran et l'utilisateur tire vers le bas
- **THEN** le chargement du profil est relancé

### Requirement: L'onglet Accueil recharge toutes ses données

Un rafraîchissement de l'onglet Accueil SHALL relancer les requêtes de ses sections : slides hero, contenus par catégorie, bibliothèque, contenus populaires, événements à venir, teaser du direct et intervenants.

#### Scenario: Rechargement complet de l'accueil

- **WHEN** l'utilisateur rafraîchit l'onglet Accueil
- **THEN** chacune des requêtes alimentant les sections de l'accueil est relancée une fois

#### Scenario: Une requête en échec n'empêche pas les autres

- **WHEN** une section de l'onglet Accueil est en erreur au moment du rafraîchissement
- **THEN** les autres sections relancent quand même leurs requêtes et la section en erreur affiche son état de chargement puis son résultat

### Requirement: L'onglet En direct recharge le catalogue et les rappels

Un rafraîchissement de l'onglet En direct SHALL relancer le chargement du catalogue des directs et des compteurs de spectateurs, ainsi que celui des rappels de l'utilisateur connecté.

#### Scenario: Utilisateur connecté

- **WHEN** un utilisateur connecté rafraîchit l'onglet En direct
- **THEN** le catalogue des directs et les rappels actifs sont rechargés

#### Scenario: Utilisateur sans jeton d'accès

- **WHEN** aucun jeton d'accès n'est stocké et l'onglet En direct est rafraîchi
- **THEN** le catalogue des directs est rechargé sans requête de rappels

### Requirement: L'onglet Compte recharge le profil

Un rafraîchissement de l'onglet Compte SHALL relancer le chargement du profil affiché, sans modifier l'état de session ni déclencher de déconnexion.

#### Scenario: Rechargement du profil

- **WHEN** l'utilisateur rafraîchit l'onglet Compte
- **THEN** le profil est rechargé et la session reste active

### Requirement: Seul l'onglet actif est rafraîchi

Un pull-to-refresh SHALL limiter les rechargements à l'onglet actif et ne SHALL pas relancer les requêtes des onglets masqués.

#### Scenario: Onglets masqués non actualisés

- **WHEN** l'utilisateur rafraîchit l'onglet Accueil
- **THEN** les requêtes des onglets En direct et Compte ne sont pas relancées par ce geste

#### Scenario: Onglet Compte actif

- **WHEN** l'utilisateur rafraîchit l'onglet Compte
- **THEN** les requêtes des onglets Accueil et En direct ne sont pas relancées par ce geste
