import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/favorites/domaine/entities/content_collections.dart';

/// Contrat du repository des favoris de contenus.
abstract class FavoritesRepository {
  /// État d'un contenu pour l'utilisateur connecté.
  Future<Either<Failure, ContentCollections>> getContentCollections(
    String contentId,
  );

  /// Ajoute un contenu aux favoris.
  Future<Either<Failure, FavoriteToggle>> addFavorite(String contentId);

  /// Retire un contenu des favoris.
  Future<Either<Failure, FavoriteToggle>> removeFavorite(String contentId);
}
