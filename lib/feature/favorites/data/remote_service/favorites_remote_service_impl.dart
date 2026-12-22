import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/favorites/data/models/content_collections_model.dart';
import 'package:lpdv_tv/feature/favorites/data/remote_service/favorites_remote_service.dart';

/// Appels HTTP des favoris de contenus.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: FavoritesRemoteService)
class FavoritesRemoteServiceImpl implements FavoritesRemoteService {
  FavoritesRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<ContentCollectionsModel>> getContentCollections(
    String contentId,
  ) {
    return getRequest<ContentCollectionsModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'contents/${Uri.encodeComponent(contentId)}/collections',
      fromJson: (items) =>
          ContentCollectionsModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<FavoriteToggleModel>> addFavorite(String contentId) {
    return postRequest<FavoriteToggleModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'favorites/${Uri.encodeComponent(contentId)}',
      body: const <String, dynamic>{},
      fromJson: (items) =>
          FavoriteToggleModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<FavoriteToggleModel>> removeFavorite(String contentId) {
    return deleteRequest<FavoriteToggleModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'favorites/${Uri.encodeComponent(contentId)}',
      fromJson: (items) =>
          FavoriteToggleModel.fromJson(items as Map<String, dynamic>),
    );
  }
}
