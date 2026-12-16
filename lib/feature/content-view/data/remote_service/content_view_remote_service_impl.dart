import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/content-view/data/remote_service/content_view_remote_service.dart';

/// Appels HTTP bruts de recording de vue de contenu.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici. L'authentification
/// est optionnelle : le token est ajouté automatiquement quand une session
/// est présente, et omis sinon.
@LazySingleton(as: ContentViewRemoteService)
class ContentViewRemoteServiceImpl implements ContentViewRemoteService {
  ContentViewRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<bool>> recordView(String contentId, String sessionId) async {
    return postRequest<bool>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'analytics/view',
      body: {
        'contentId': contentId,
        'sessionId': sessionId,
      },
      fromJson: (data) => data is bool ? data : (data['viewed'] as bool? ?? false),
    );
  }
}
