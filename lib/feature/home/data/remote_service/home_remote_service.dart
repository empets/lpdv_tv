import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';

/// Appels HTTP bruts du catalogue home (endpoints publics).
abstract class HomeRemoteService {
  /// Liste paginée de contenus.
  Future<ApiResult<PageContentModel>> getCategoriesContents();

  /// Détail d'un contenu par id ou slug.
  Future<ApiResult<ContentModel>> getContent(String idOrSlug);
}
