import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';

/// Contrat du repository d'enregistrement de vue de contenu (`POST /analytics/view`).
abstract class ContentViewRepository {
  /// Enregistre la consultation d'un contenu identifié par [contentId].
  ///
  /// Retourne `true` quand la vue a bien été enregistrée par l'API.
  Future<Either<Failure, bool>> recordView(String contentId);
}
