import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/favorites/domaine/entities/content_collections.dart';
import 'package:lpdv_tv/feature/favorites/domaine/repository/favorites_repository.dart';

class ContentFavoriteParams {
  const ContentFavoriteParams({required this.contentId});

  final String contentId;
}

@lazySingleton
class GetContentCollectionsUsecase
    implements UseCase<ContentCollections, ContentFavoriteParams> {
  GetContentCollectionsUsecase(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, ContentCollections>> call(
    ContentFavoriteParams params,
  ) {
    return repository.getContentCollections(params.contentId);
  }
}

@lazySingleton
class AddFavoriteUsecase
    implements UseCase<FavoriteToggle, ContentFavoriteParams> {
  AddFavoriteUsecase(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, FavoriteToggle>> call(
    ContentFavoriteParams params,
  ) {
    return repository.addFavorite(params.contentId);
  }
}

@lazySingleton
class RemoveFavoriteUsecase
    implements UseCase<FavoriteToggle, ContentFavoriteParams> {
  RemoveFavoriteUsecase(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, FavoriteToggle>> call(
    ContentFavoriteParams params,
  ) {
    return repository.removeFavorite(params.contentId);
  }
}
