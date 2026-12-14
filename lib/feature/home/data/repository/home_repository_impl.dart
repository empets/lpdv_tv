import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/data/remote_service/home_remote_service.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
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
  Future<Either<Failure, Content>> getContent(String idOrSlug) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getContent(idOrSlug),
        mapping: ContentModel.toDomain,
      );
}
