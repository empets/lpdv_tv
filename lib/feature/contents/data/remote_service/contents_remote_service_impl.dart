import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/contents/data/models/search_result_model.dart';
import 'package:lpdv_tv/feature/contents/data/remote_service/contents_remote_service.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';

/// Appels HTTP du catalogue de contenus et de la recherche globale.
@LazySingleton(as: ContentsRemoteService)
class ContentsRemoteServiceImpl implements ContentsRemoteService {
  ContentsRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<PageContentModel>> getContents({
    String? type,
    String? sort,
    String? search,
    String? intervenantId,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  }) {
    final params = <String, String>{
      if (type != null && type.isNotEmpty) 'type': type,
      if (sort != null && sort.isNotEmpty) 'sort': sort,
      if (search != null && search.isNotEmpty) 'search': search,
      if (intervenantId != null && intervenantId.isNotEmpty)
        'intervenantId': intervenantId,
      'page': '$page',
      'perPage': '$perPage',
      'lang': lang,
    };
    final query = Uri(queryParameters: params).query;
    return getRequest<PageContentModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'contents?$query',
      fromJson: (items) =>
          PageContentModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<SearchResultModel>> search({
    required String query,
    String? type,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  }) {
    final params = <String, String>{
      'q': query,
      if (type != null && type.isNotEmpty) 'type': type,
      'page': '$page',
      'perPage': '$perPage',
      'lang': lang,
    };
    final queryString = Uri(queryParameters: params).query;
    return getRequest<SearchResultModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'search?$queryString',
      fromJson: (items) =>
          SearchResultModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }
}
