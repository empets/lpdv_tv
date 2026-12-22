import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';

/// Appels HTTP des intervenants (`GET /intervenants`).
abstract class IntervenantsRemoteService {
  /// Liste des intervenants (`GET /intervenants`).
  Future<ApiResult<List<IntervenantModel>>> getIntervenants({
    String? role,
    String? lang,
  });

  /// Détail d'un intervenant par id ou slug (`GET /intervenants/{idOrSlug}`).
  Future<ApiResult<IntervenantModel>> getIntervenant(
    String idOrSlug, {
    String? lang,
  });
}
