## Why

L'API mobile Laparoledevie TV déclare déjà l'endpoint `POST /analytics/view` dans son contrat OpenAPI (`api/lpdv-mobile.openapi.json`), mais l'application mobile cliente (Flutter) ne l'appelle pas : lorsqu'un utilisateur consulte l'écran de détail d'un contenu, aucune vue n'est enregistrée. Il manque donc le lien entre l'écran de contenu et l'API de recording de vue.

## What Changes

- Créer un écran de détail de contenu mobile (Flutter) qui affiche un contenu identifié par un `contentId` (UUID).
- Implémenter l'appel côté client vers `POST /analytics/view` depuis cet écran, avec le corps `{ contentId, sessionId }` et le traitement de la réponse `{ viewed: boolean }`.
- Ajouter une nouvelle capacité spec `content-view` décrivant le comportement de recording de vue, ses scénarios et ses critères d'acceptation.

## Capabilities

### New Capabilities

- `content-view`: Recording d'une vue de contenu via `POST /analytics/view` depuis l'écran de détail de contenu mobile.

### Modified Capabilities

- None.

## Impact

- Contrat API : `api/lpdv-mobile.openapi.json` (endpoint `POST /analytics/view` déjà déclaré, l'appel client doit s'y conformer).
- Client mobile Flutter : nouvel écran de détail de contenu + service d'appel API + gestion des tokens (authentification optionnelle, `🔓`).
- Aucune modification serveur requise dans ce dépôt (l'endpoint existe déjà dans le contrat ; l'implémentation serveur est hors périmètre).
