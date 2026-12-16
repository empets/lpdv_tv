## Context

Le contrat OpenAPI (`api/lpdv-mobile.openapi.json`) déclare déjà `POST /analytics/view` (tag Catalogue, authentification optionnelle `🔓`), avec le corps `{ contentId: uuid, sessionId: uuid }` et la réponse `{ viewed: boolean }`. L'application mobile cliente (Flutter, `lib/`) ne l'appelle pas encore. Il n'y a pas de serveur dans ce dépôt ; l'implémentation serveur est hors périmètre. L'écran de détail de contenu doit être ajouté en suivant l'organisation existante de `lib/feature/`.

## Goals / Non-Goals

**Goals:**
- Créer un écran de détail de contenu Flutter affichant un contenu par son `contentId` (UUID existant).
- Appeler `POST /analytics/view` depuis cet écran avec le bon corps et gérer la réponse.
- Respecter l'authentification optionnelle (avec ou sans `Authorization: Bearer <accessToken>`).

**Non-Goals:**
- Implémenter l'endpoint serveur `POST /analytics/view` (déclaré dans l'OpenAPI, implémenté hors de ce dépôt).
- Créer un nouveau contenu ou modifier le contrat OpenAPI.
- Gérer l'affichage du contenu lui-même au-delà de l'enregistrement de la vue.

## Decisions

- **Endpoints utilisés** : `POST /analytics/view` tel que déclaré dans l'OpenAPI, aucune modification du contrat. Alternative envisagée : créer un endpoint dédié ; rejeté car le contrat existe déjà et l'implémentation serveur est hors périmètre.
- **Emplacement client** : nouveau dossier `lib/feature/content-view/` suivant l'arborescence domaine/data/présentation utilisée par `lib/feature/home/`. Alternative : placer l'écran dans `lib/feature/home/` ; rejeté pour isoler la nouvelle capacité.
- **Gestion du token** : réutiliser l'intercepteur et le stockage de tokens existants (`lib/core/interceptor`, Keychain/Keystore) pour ajouter `Authorization: Bearer` quand une session est présente, et omettre le header sinon.
- **Résilience** : en cas d'erreur 400/429, l'affichage de l'écran n'est pas bloqué.

## Risks / Trade-offs

- [Le `contentId` et le `sessionId` doivent être des UUID valides] → Valeurs fournies par l'appelant de l'écran ; ajouter une validation légère avant l'appel.
- [L'écran de détail n'existe pas encore] → Créer de zéro en s'inspirant de `lib/feature/home/presentation/page/content_detail_screen.dart` s'il existe, sinon de `home_screen.dart`.
- [L'authentification optionnelle nécessite deux chemins de code] → Mutaliser le service d'appel API avec un paramètre optionnel pour le token.
