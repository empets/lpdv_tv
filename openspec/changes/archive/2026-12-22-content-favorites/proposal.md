# Proposal — content-favorites

## Why

Sur https://laparoledevie.tv, un utilisateur connecté peut ajouter une vidéo ou un audio à ses favoris. L'application Flutter ne possède aujourd'hui aucun client pour les collections/favoris de l'API (`GET /contents/{contentId}/collections`, `POST /favorites/{contentId}`, `DELETE /favorites/{contentId}`) et l'écran de détail de contenu (`ContentDetailScreen`) n'offre aucun bouton permettant d'ajouter ou de retirer un contenu de ses favoris. Il manque donc la capacité « ajouter aux favoris » pour un contenu consulté.

## What Changes

- Ajouter la consommation de `GET /contents/{contentId}/collections` (authentifié, Bearer) renvoyant `{ favorite, watchLater, playlistIds }` pour connaître l'état favori d'un contenu.
- Ajouter la consommation de `POST /favorites/{contentId}` (authentifié) renvoyant HTTP 201 `{ "on": true }` et `DELETE /favorites/{contentId}` (authentifié) renvoyant HTTP 200 `{ "on": false }` pour ajouter/retirer un favori.
- Créer la feature `favorites` (service distant, repository, usecases, entités/modèles `ContentCollections` et résultat de bascule) et un `ContentFavoriteBloc` gérant le chargement de l'état, la bascule favori, l'état de chargement/mise à jour et les erreurs.
- Ajouter un bouton cœur sur `ContentDetailScreen` : état initial chargé via les collections du contenu, bascule au tap (`POST`/`DELETE` selon l'état), état visuel actif/inactif, désactivation pendant la requête, message d'erreur sans bloquer la lecture, rechargement de l'état lorsque l'écran change de contenu (liste « Prédications »).
- Ajouter une nouvelle capacité spec `content-favorites`.

## Capabilities

### New Capabilities

- `content-favorites`: Consultation de l'état favori d'un contenu et ajout/retrait de celui-ci des favoris d'un utilisateur connecté depuis l'écran de détail de contenu.

### Modified Capabilities

- None.

## Impact

- Contrat API : `api/lpdv-mobile.openapi.json` — endpoints `GET /contents/{contentId}/collections`, `POST /favorites/{contentId}`, `DELETE /favorites/{contentId}` (tous `security: bearer`, authentification requise ; 400/401/404/429).
- Client mobile Flutter : nouvelle feature `lib/feature/favorites/` (modèles, service distant, repository, usecases, `ContentFavoriteBloc`), intégration du bouton favori dans `lib/feature/home/presentation/page/content_detail_screen.dart` (déjà utilisé pour vidéos, audios, articles). Réutilisation de `getRequest`, `postRequest`, `deleteRequest` et de l'intercepteur d'authentification existant.
- Aucune modification serveur requise (endpoints déjà présents dans le contrat).
- Hors périmètre : écran « Mes favoris » (`GET /favorites`), playlists (`/playlists`), « à regarder plus tard » (`/watch-later`), synchronisation hors-ligne, mise à jour d'autres listes favorites.
