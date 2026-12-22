# Tasks — content-favorites

## 1. Modèles, service et usecases favoris

- [x] 1.1 Créer les entités `ContentCollections` (`favorite`, `watchLater`, `playlistIds`) et `FavoriteToggle` (`on`) ainsi que les modèles freezed/json `ContentCollectionsModel`/`FavoriteToggleModel` dans `lib/feature/favorites/`, puis générer le code avec `flutter pub run build_runner build`
- [x] 1.2 Créer `FavoritesRemoteService`/`FavoritesRemoteServiceImpl` (`GET contents/{contentId}/collections`, `POST favorites/{contentId}`, `DELETE favorites/{contentId}`), `FavoritesRepository`/`FavoritesRepositoryImpl` et les usecases `GetContentCollectionsUsecase`, `AddFavoriteUsecase`, `RemoveFavoriteUsecase`, puis vérifier la compilation par `flutter analyze`
- [x] 1.3 Ajouter `test/feature/favorites/favorites_remote_service_test.dart` vérifiant les méthodes HTTP, les URLs, le corps `{}` du POST et le parsing des réponses (`{favorite, watchLater, playlistIds}` et `{on}`), puis vérifier avec `flutter test test/feature/favorites`

## 2. Bloc d'état favori

- [x] 2.1 Créer `ContentFavoriteBloc` (`@injectable`) avec `ContentFavoriteState` (`isLoading`, `isFavorite`, `isUpdating`, `error`) et les événements `LoadContentFavoriteEvent(contentId)` / `ToggleContentFavoriteEvent(contentId)` : chargement via `GetContentCollectionsUsecase`, bascule via `AddFavoriteUsecase`/`RemoveFavoriteUsecase`, garde contre les requêtes concurrentes et réponses obsolètes après changement de contenu
- [x] 2.2 Ajouter `test/feature/favorites/content_favorite_bloc_test.dart` couvrant chargement favori true/false, échec de chargement (état inactif + erreur), ajout/retrait réussi, échec d'ajout/retrait (état précédent conservé + erreur), double tap ignoré et réponse obsolète ignorée, puis vérifier avec `flutter test test/feature/favorites`
- [x] 2.3 Régénérer l'injection (`flutter pub run build_runner build`) et vérifier que `flutter analyze` ne remonte aucune erreur

## 3. Bouton favori sur l'écran de détail de contenu

- [x] 3.1 Intégrer `BlocProvider<ContentFavoriteBloc>` dans `ContentDetailScreen` avec chargement initial pour `content.id` et rechargement lors de `_playContent(next)` vers le nouveau contenu, puis vérifier avec `flutter analyze`
- [x] 3.2 Ajouter le bouton cœur flottant en haut à droite (icône active/inactive, tooltip/semantics, désactivation pendant chargement/mise à jour, `AppAlert` sur erreur via `BlocListener`) et vérifier le rendu par `flutter analyze`
- [x] 3.3 Ajouter des tests widget `test/feature/favorites/content_detail_favorite_test.dart` vérifiant l'état initial actif/inactif, le passage inactif → actif (POST), le passage actif → inactif (DELETE), la désactivation pendant la mise à jour et l'affichage du message d'erreur, exécutés avec `flutter test test/feature/favorites`
- [x] 3.4 Vérifier par test widget que le changement de contenu dans la liste « Prédications » recharge l'état favori pour le nouveau `contentId`

## 4. Vérification finale

- [x] 4.1 Exécuter `flutter analyze` et `flutter test` sur l'ensemble du projet et corriger toute régression introduite

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
