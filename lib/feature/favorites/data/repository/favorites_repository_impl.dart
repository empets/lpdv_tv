import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/favorites/data/models/content_collections_model.dart';
import 'package:lpdv_tv/feature/favorites/data/remote_service/favorites_remote_service.dart';
import 'package:lpdv_tv/feature/favorites/domaine/entities/content_collections.dart';
import 'package:lpdv_tv/feature/favorites/domaine/repository/favorites_repository.dart';

@LazySingleton(as: FavoritesRepository)
class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._remoteService);

  final FavoritesRemoteService _remoteService;

  @override
  Future<Either<Failure, ContentCollections>> getContentCollections(
    String contentId,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.getContentCollections(contentId),
    mapping: ContentCollectionsModel.toDomain,
  );

  @override
  Future<Either<Failure, FavoriteToggle>> addFavorite(String contentId) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.addFavorite(contentId),
        mapping: FavoriteToggleModel.toDomain,
      );

  @override
  Future<Either<Failure, FavoriteToggle>> removeFavorite(String contentId) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.removeFavorite(contentId),
        mapping: FavoriteToggleModel.toDomain,
      );
}
