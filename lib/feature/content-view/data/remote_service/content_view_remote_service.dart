import 'package:lpdv_tv/core/model/api/api_result.dart';

/// Appels HTTP bruts pour l'enregistrement de vue de contenu (`POST /analytics/view`).
abstract class ContentViewRemoteService {
  /// Enregistre la consultation d'un contenu.
  ///
  /// Retour `true` quand l'API confirme la vue (`{ "viewed": true }`).
  Future<ApiResult<bool>> recordView(String contentId, String sessionId);
}
