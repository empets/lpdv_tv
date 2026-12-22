import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/intervenants/data/remote_service/intervenants_remote_service.dart';

/// Appels HTTP des intervenants.
@LazySingleton(as: IntervenantsRemoteService)
class IntervenantsRemoteServiceImpl implements IntervenantsRemoteService {
  IntervenantsRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  String _endpoint(String path, Map<String, String> query) {
    final filtered = Map<String, String>.fromEntries(
      query.entries.where((entry) => entry.value.trim().isNotEmpty),
    );
    if (filtered.isEmpty) return path;
    return '$path?${Uri(queryParameters: filtered).query}';
  }

  @override
  Future<ApiResult<List<IntervenantModel>>> getIntervenants({
    String? role,
    String? lang,
  }) async {
    return getRequest<List<IntervenantModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('intervenants', {
        'role': role ?? '',
        'lang': lang ?? '',
      }),
      fromJson: (items) => (items as List)
          .map((item) => IntervenantModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<IntervenantModel>> getIntervenant(
    String idOrSlug, {
    String? lang,
  }) async {
    return getRequest<IntervenantModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('intervenants/$idOrSlug', {'lang': lang ?? ''}),
      fromJson: (items) =>
          IntervenantModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }
}
