# Spec Delta

## Purpose

Permet à un utilisateur connecté de connaître l'état favori d'un contenu (vidéo ou audio) et d'ajouter ou de retirer ce contenu de ses favoris depuis l'écran de détail.

## ADDED Requirements

### Requirement: Affichage de l'état favori d'un contenu
L'application SHALL appeler `GET /contents/{contentId}/collections` avec le jeton Bearer et afficher sur `ContentDetailScreen` un bouton favori dont l'état reflète le champ `favorite` de la réponse.

#### Scenario: Contenu déjà en favori
- **WHEN** l'utilisateur connecté ouvre l'écran de détail d'un contenu identifié par son `contentId`
- **THEN** l'application appelle `GET /contents/{contentId}/collections` avec `Authorization: Bearer <accessToken>`
- **AND** si la réponse contient `favorite: true`, le bouton favori est affiché à l'état actif

#### Scenario: Contenu non favori
- **WHEN** la réponse `GET /contents/{contentId}/collections` contient `favorite: false`
- **THEN** le bouton favori est affiché à l'état inactif

#### Scenario: Échec du chargement de l'état favori
- **WHEN** la requête `GET /contents/{contentId}/collections` échoue (réseau ou API)
- **THEN** l'application affiche le contenu normalement sans bloquer et présente le bouton favori à l'état inactif

#### Scenario: Changement de contenu affiché
- **WHEN** l'utilisateur sélectionne un autre contenu depuis la liste « Prédications » de l'écran de détail
- **THEN** l'application recharge l'état favori pour le nouveau `contentId`

### Requirement: Ajout d'un contenu aux favoris
Lorsque le contenu affiché n'est pas encore favori, l'application SHALL envoyer `POST /favorites/{contentId}` avec le jeton Bearer et mettre le bouton à l'état actif lorsque la réponse contient `on: true`.

#### Scenario: Ajout réussi
- **WHEN** l'utilisateur connecté tape sur le bouton favori inactif d'une vidéo ou d'un audio
- **THEN** l'application appelle `POST /favorites/{contentId}` avec `Authorization: Bearer <accessToken>`
- **AND** l'API répond HTTP 201 avec `{ "on": true }` et le bouton passe à l'état actif

#### Scenario: Ajout en cours
- **WHEN** la requête `POST /favorites/{contentId}` est en cours
- **THEN** le bouton favori est désactivé pour empêcher les doubles envois et un indicateur de progression ou l'état visuel est présenté

#### Scenario: Échec de l'ajout
- **WHEN** `POST /favorites/{contentId}` échoue (400, 404, 429 ou erreur réseau)
- **THEN** le bouton reste à l'état inactif et l'application affiche un message d'erreur sans interrompre la consultation du contenu

### Requirement: Retrait d'un contenu des favoris
Lorsque le contenu affiché est déjà favori, l'application SHALL envoyer `DELETE /favorites/{contentId}` avec le jeton Bearer et mettre le bouton à l'état inactif lorsque la réponse contient `on: false`.

#### Scenario: Retrait réussi
- **WHEN** l'utilisateur connecté tape sur le bouton favori actif d'un contenu
- **THEN** l'application appelle `DELETE /favorites/{contentId}` avec `Authorization: Bearer <accessToken>`
- **AND** l'API répond HTTP 200 avec `{ "on": false }` et le bouton passe à l'état inactif

#### Scenario: Échec du retrait
- **WHEN** `DELETE /favorites/{contentId}` échoue (400, 404, 429 ou erreur réseau)
- **THEN** le bouton reste à l'état actif et l'application affiche un message d'erreur

#### Scenario: Session expirée
- **WHEN** une requête favori retourne HTTP 401
- **THEN** l'application applique le traitement d'authentification existant (rafraîchissement ou redirection vers la connexion) sans laisser le bouton dans un état incohérent
