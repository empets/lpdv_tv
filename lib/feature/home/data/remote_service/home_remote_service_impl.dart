import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/data/models/event_model.dart';
import 'package:lpdv_tv/feature/home/data/remote_service/home_remote_service.dart';

/// Appels HTTP bruts du catalogue home.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: HomeRemoteService)
class HomeRemoteServiceImpl implements HomeRemoteService {
  HomeRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  @override
  Future<ApiResult<PageContentModel>> getCategoriesContents() async {
    return getRequest<PageContentModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'contents',
      fromJson: (items) => PageContentModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<PageContentModel>> getPopularContents() async {
    return getRequest<PageContentModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'contents?sort=popular&perPage=3',
      fromJson: (items) => PageContentModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<ContentModel>> getContent(String idOrSlug) async {
    return getRequest<ContentModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'contents/$idOrSlug',
      fromJson: (items) => ContentModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<EventModel>>> getUpcomingEvents() async {
    return getRequest<List<EventModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'events?scope=upcoming',
      fromJson: (items) => (items as List)
          .map((item) => EventModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<HomeHeroSlideModel>>> getSlides() async {
    return getRequest<List<HomeHeroSlideModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'slides?lang=fr',
      fromJson: (items) => (items as List)
          .map(
            (item) => HomeHeroSlideModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<EmissionModel>>> getEmissions() async {
    return getRequest<List<EmissionModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'emissions?lang=fr',
      fromJson: (items) => (items as List)
          .map((item) => EmissionModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isPosRequest: false,
    );
  }
}
