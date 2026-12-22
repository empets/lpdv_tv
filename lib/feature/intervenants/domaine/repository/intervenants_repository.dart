import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

/// Contrat du repository des intervenants.
abstract class IntervenantsRepository {
  /// Liste des intervenants (`GET /intervenants`).
  Future<Either<Failure, List<Intervenant>>> getIntervenants({
    String? role,
    String? lang,
  });

  /// Détail d'un intervenant (`GET /intervenants/{idOrSlug}`).
  Future<Either<Failure, Intervenant>> getIntervenant(
    String idOrSlug, {
    String? lang,
  });
}
