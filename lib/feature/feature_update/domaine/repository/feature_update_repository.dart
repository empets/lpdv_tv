import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';

/// Accès à l'annonce de nouvelle fonctionnalité courante.
abstract class FeatureUpdateRepository {
  /// Retourne l'annonce non encore vue, ou `null` s'il n'y en a pas.
  Future<Either<Failure, FeatureUpdate?>> checkFeatureUpdate();

  /// Mémorise l'annonce [id] comme vue ou ignorée.
  Future<Either<Failure, bool>> markFeatureUpdateSeen(String id);
}
