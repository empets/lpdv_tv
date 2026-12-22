import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/data/models/event_model.dart';

/// Appels HTTP bruts du catalogue home (endpoints publics).
abstract class HomeRemoteService {
  /// Liste paginée de contenus.
  Future<ApiResult<PageContentModel>> getCategoriesContents();

  /// Contenus les plus populaires (`GET /contents?sort=popular`).
  Future<ApiResult<PageContentModel>> getPopularContents();

  /// Détail d'un contenu par id ou slug.
  Future<ApiResult<ContentModel>> getContent(String idOrSlug);

  /// Événements à venir (`GET /events?scope=upcoming`).
  Future<ApiResult<List<EventModel>>> getUpcomingEvents();

  /// Slides hero (`GET /slides`).
  Future<ApiResult<List<HomeHeroSlideModel>>> getSlides();

  /// Émissions (`GET /emissions`).
  Future<ApiResult<List<EmissionModel>>> getEmissions();
}
