## Purpose

Définit le comportement de recording d'une vue de contenu depuis l'écran de détail de l'application mobile, via l'endpoint `POST /analytics/view` de l'API Laparoledevie TV.

## ADDED Requirements

### Requirement: L'application enregistre une vue de contenu
L'application mobile SHALL appeler `POST /analytics/view` avec `{ contentId, sessionId }` quand l'utilisateur consulte l'écran de détail d'un contenu.

#### Scenario: Enregistrement de vue avec authentification
- **WHEN** l'utilisateur ouvre l'écran de détail d'un contenu identifié par un `contentId` UUID et qu'il dispose d'une session valide
- **THEN** l'application appelle `POST /analytics/view` avec le corps `{ "contentId": "<uuid>", "sessionId": "<uuid>" }` et le header `Authorization: Bearer <accessToken>`
- **AND** l'API répond HTTP 201 avec `{ "viewed": true }`

#### Scenario: Enregistrement de vue sans authentification
- **WHEN** l'utilisateur ouvre l'écran de détail d'un contenu sans être connecté
- **THEN** l'application appelle `POST /analytics/view` avec le corps `{ "contentId": "<uuid>", "sessionId": "<uuid>" }` sans header d'autorisation
- **AND** l'API répond HTTP 201 avec `{ "viewed": true }`

#### Scenario: Échec d'enregistrement de vue
- **WHEN** l'appel à `POST /analytics/view` retourne HTTP 400 ou HTTP 429
- **THEN** l'application n'interrompt pas l'affichage de l'écran de détail et ne bloque pas l'utilisateur
