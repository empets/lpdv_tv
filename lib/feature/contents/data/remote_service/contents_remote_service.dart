import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/contents/data/models/search_result_model.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';

/// Appels HTTP du catalogue de contenus et de la recherche globale.
abstract class ContentsRemoteService {
  /// Liste paginée de contenus (`GET /contents`).
  Future<ApiResult<PageContentModel>> getContents({
    String? type,
    String? sort,
    String? search,
    String? intervenantId,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  });

  /// Recherche globale instantanée (`GET /search`).
  Future<ApiResult<SearchResultModel>> search({
    required String query,
    String? type,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  });
}
