# Design — content-favorites

## Context

Voir `proposal.md` — Why. L'application utilise `getRequest`/`postRequest`/`deleteRequest` (`lib/core/model/api/request_handler/api_request.dart`) et l'intercepteur `AuthInterceptor` qui ajoute `Authorization: Bearer <accessToken>` et gère les 401. Les features suivent la clean architecture (`data/models`, `data/remote_service`, `data/repository`, `domaine/entities`, `domaine/repository`, `domaine/usecase`, `presentation/bloc`, `presentation/page`), l'injection `getIt`/`injectable` et les états `ApiState` (ou états `Equatable` dédiés comme `NotificationState`).

`ContentDetailScreen` (`lib/feature/home/presentation/page/content_detail_screen.dart`) est un `StatefulWidget` qui :

- fournit `GetCategoriContentByIdOrSlugBloc` via `BlocProvider` et recharge le contenu par `content.id` ;
- conserve `_currentContent` mis à jour par `_playContent(next)` lorsqu'un élément de la liste « Prédications » est sélectionné ;
- affiche un bouton retour flottant `Positioned(top: 9.h, left: 16.w, child: _RoundIconButton(...))` et utilise `AppAlert.showError` pour les erreurs ;
- est utilisé pour les vidéos, audios et articles.

Contrat API vérifié (`api/lpdv-mobile.openapi.json`) :

- `GET /contents/{contentId}/collections` (Bearer requis) → `{ favorite: boolean, watchLater: boolean, playlistIds: string[] }` ;
- `POST /favorites/{contentId}` (Bearer requis) → HTTP 201 `{ on: boolean }` ;
- `DELETE /favorites/{contentId}` (Bearer requis) → HTTP 200 `{ on: boolean }` ;
- erreurs : 400, 401 (jeton absent/invalide → refresh), 404 (contenu introuvable), 429 (trop de requêtes).

## Goals / Non-Goals

**Goals :**
- Ajouter une feature `favorites` autonome (service, repository, usecases, bloc d'état favori).
- Afficher et basculer l'état favori d'un contenu sur `ContentDetailScreen`, de manière fiable (une requête à la fois, pas d'état incohérent en cas d'échec, rechargement lors d'un changement de contenu).

**Non-Goals :**
- Écran de liste des favoris, playlists, « à regarder plus tard », cache hors-ligne, synchronisation d'autres écrans.

## Decisions

### 1. Feature `lib/feature/favorites`
Créer une feature dédiée plutôt que d'étendre `contents` ou `home` : les favoris ont leurs propres endpoints et leur propre cycle de vie, et cela évite de coupler `ContentDetailScreen` à des services supplémentaires du catalogue.

### 2. Modèles et service
- Entités `ContentCollections` (`favorite`, `watchLater`, `playlistIds`) et `FavoriteToggle` (`on`) + modèles freezed/json `ContentCollectionsModel`/`FavoriteToggleModel` avec conversion `toDomain`.
- `FavoritesRemoteService` (`@LazySingleton(as:)`) :
  - `getContentCollections(String contentId)` → `getRequest<ContentCollectionsModel>(endpoint: 'contents/$contentId/collections', isPosRequest: false)` ;
  - `addFavorite(String contentId)` → `postRequest<FavoriteToggleModel>(endpoint: 'favorites/$contentId', body: const {})` ;
  - `removeFavorite(String contentId)` → `deleteRequest<FavoriteToggleModel>(endpoint: 'favorites/$contentId')` (sans corps).
  - Les headers d'authentification restent posés par l'intercepteur (aucun header déclaré dans le service).
- `FavoritesRepository`/`FavoritesRepositoryImpl` via `handlerRequestMapToDomain` et usecases `@lazySingleton` `GetContentCollectionsUsecase`, `AddFavoriteUsecase`, `RemoveFavoriteUsecase` (paramètres `contentId`).

### 3. `ContentFavoriteBloc` et état
Créer `ContentFavoriteBloc` (`@injectable`) avec un état `ContentFavoriteState` (`Equatable`) :
`isLoading`, `isFavorite`, `isUpdating`, `error` (+ `clearError`/`copyWith`).

Événements :
- `LoadContentFavoriteEvent(contentId)` : mémorise `_contentId = contentId`, réinitialise `isFavorite = false`, `error = null`, `isLoading = true`, appelle `GetContentCollectionsUsecase`. En succès : `isFavorite = collections.favorite`, `isLoading = false`. En échec : `isFavorite = false`, `isLoading = false`, `error = message` (l'écran reste utilisable).
- `ToggleContentFavoriteEvent(contentId)` : si `isLoading || isUpdating` → ignoré ; capture l'état courant `previous = isFavorite`, passe `isUpdating = true`, `error = null`, appelle `AddFavoriteUsecase` si `!previous` sinon `RemoveFavoriteUsecase`. En succès : `isFavorite = result.on`, `isUpdating = false`. En échec : conserve `previous`, `isUpdating = false`, `error = message`.
- Toute réponse asynchrone est ignorée pour l'état si `_contentId` a changé entre-temps (l'utilisateur a sélectionné un autre contenu dans l'écran). `error` peut être consommé par un événement ou `copyWith(clearError: true)` après affichage.

### 4. Intégration dans `ContentDetailScreen`
- Ajouter un `BlocProvider<ContentFavoriteBloc>` (via `getIt`) dans le `build` de l'écran, avec `LoadContentFavoriteEvent(content.id)` à la création, en parallèle du `GetCategoriContentByIdOrSlugBloc` existant.
- Ajouter un bouton flottant en haut à droite (`Positioned(top: 9.h, right: 16.w)`) :
  - `BlocBuilder<ContentFavoriteBloc, ContentFavoriteState>` : icône `Icons.favorite_rounded` (actif, couleur `MyColors.primaryOrange`/rouge) ou `Icons.favorite_border_rounded` (inactif, blanc) dans un cercle `Material` semi-transparent comme le bouton retour ;
  - `Semantics`/`Tooltip` « Retirer des favoris » / « Ajouter aux favoris » ;
  - `onTap` émet `ToggleContentFavoriteEvent(content.id)` ; bouton désactivé (`onTap` null + opacité réduite ou petit `CircularProgressIndicator`) si `isLoading || isUpdating` ;
  - `BlocListener<ContentFavoriteBloc, ContentFavoriteState>` : si `error != null`, afficher `AppAlert.showError(context, error, showOnTop: true)` (ou `SnackBar`) puis effacer l'erreur.
- Lors de `_playContent(next)`, émettre `LoadContentFavoriteEvent(next.id)` sur le bloc favori afin de recharger l'état pour le contenu sélectionné (et non conserver l'état du précédent).
- Le bouton est affiché pour tout contenu ouvert sur `ContentDetailScreen` (vidéos, audios, articles) ; les tests ciblent vidéo et audio.

### 5. Tests et vérification
- Test service (`MockClient`) : `GET /contents/{id}/collections`, `POST /favorites/{id}` (méthode POST, corps `{}`, réponse 201 `{on:true}`), `DELETE /favorites/{id}` (réponse 200 `{on:false}`), avec `AppConfig.setup(Environment.development)`.
- Tests unitaires du bloc : chargement favori true/false, échec de chargement → état inactif + erreur, ajout (`POST`) succès/échec, retrait (`DELETE`) succès/échec, double tap ignoré pendant `isUpdating`, réponse obsolète ignorée après changement de contenu.
- Test widget du bouton favori (widget isolé `FavoriteButton` ou `ContentDetailScreen` avec usecases/blocs mockés via `getIt`) : icône active/inactive selon l'état, tap émet l'événement/actualise l'icône, bouton désactivé pendant la mise à jour, erreur affichée.
- `flutter pub run build_runner build`, `flutter analyze`, `flutter test`.

## Risks / Trade-offs

- [Double clic / requêtes concurrentes] → garde `isLoading || isUpdating` dans le bloc et bouton désactivé côté UI.
- [Changement de contenu pendant une requête] → suivi de `_contentId` dans le bloc, réponses obsolètes ignorées, nouveau chargement sur `_playContent`.
- [Échec réseau/API] → l'état précédent est conservé, message affiché, la lecture du contenu n'est pas bloquée.
- [401] → laissé à l'intercepteur d'authentification existant (refresh puis déconnexion) ; le bouton revient à un état stable après l'échec.
- [Contenu introuvable (404)] → message d'erreur explicite, bouton inchangé.

## Migration Plan

Aucune migration de données. Ajout additif d'une feature et d'un bouton dans l'écran de détail. Rollback = retirer le `BlocProvider`, le bouton et la feature.

## Open Questions

- Aucune question bloquante : l'écran « Mes favoris » et les playlists sont hors périmètre.
