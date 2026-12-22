import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/data/models/event_model.dart';
import 'package:lpdv_tv/feature/home/data/remote_service/home_remote_service.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';
import 'package:lpdv_tv/feature/home/domaine/repository/home_repository.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remoteService);

  final HomeRemoteService _remoteService;

  @override
  Future<Either<Failure, PageContent>> getCategoriesContents() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getCategoriesContents(),
        mapping: PageContentModel.toDomain,
      );

  @override
  Future<Either<Failure, PageContent>> getPopularContents() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getPopularContents(),
        mapping: PageContentModel.toDomain,
      );

  @override
  Future<Either<Failure, Content>> getContent(String idOrSlug) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getContent(idOrSlug),
        mapping: ContentModel.toDomain,
      );

  @override
  Future<Either<Failure, List<Event>>> getUpcomingEvents() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getUpcomingEvents(),
        mapping: (models) => models.map(EventModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, List<HomeHeroSlide>>> getSlides() async {
    return handlerRequestMapToDomain(
      request: () => _remoteService.getSlides(),
      mapping: (models) {
        final slides = models
            .map(HomeHeroSlideModel.toDomain)
            .where((slide) => slide.isActive)
            .toList()
          ..sort((a, b) => a.order.compareTo(b.order));
        return slides;
      },
    );
  }

  @override
  Future<Either<Failure, List<Emission>>> getEmissions() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getEmissions(),
        mapping: (models) => models.map(EmissionModel.toDomain).toList(),
      );
}
