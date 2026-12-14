import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

/// Contrat du repository du catalogue home (endpoints publics `GET /contents`).
abstract class HomeRepository {
  /// Liste paginée de contenus publiée, filtrée selon [filter].
  Future<Either<Failure, PageContent>> getCategoriesContents();

  /// Détail d'un contenu par son id ou slug.
  Future<Either<Failure, Content>> getContent(String idOrSlug);
}
