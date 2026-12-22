import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/favorites/data/models/content_collections_model.dart';

/// Appels HTTP des favoris de contenus (authentifiés).
abstract class FavoritesRemoteService {
  /// `GET /contents/{contentId}/collections`.
  Future<ApiResult<ContentCollectionsModel>> getContentCollections(
    String contentId,
  );

  /// `POST /favorites/{contentId}`.
  Future<ApiResult<FavoriteToggleModel>> addFavorite(String contentId);

  /// `DELETE /favorites/{contentId}`.
  Future<ApiResult<FavoriteToggleModel>> removeFavorite(String contentId);
}
