import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/contents/data/models/search_result_model.dart';
import 'package:lpdv_tv/feature/contents/data/remote_service/contents_remote_service.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

@LazySingleton(as: ContentsRepository)
class ContentsRepositoryImpl implements ContentsRepository {
  ContentsRepositoryImpl(this._remoteService);

  final ContentsRemoteService _remoteService;

  @override
  Future<Either<Failure, PageContent>> getContents({
    String? type,
    String? sort,
    String? search,
    String? intervenantId,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getContents(
      type: type,
      sort: sort,
      search: search,
      intervenantId: intervenantId,
      page: page,
      perPage: perPage,
      lang: lang,
    ),
    mapping: PageContentModel.toDomain,
  );

  @override
  Future<Either<Failure, SearchResult>> search({
    required String query,
    String? type,
    int page = 1,
    int perPage = 12,
    String lang = 'fr',
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.search(
      query: query,
      type: type,
      page: page,
      perPage: perPage,
      lang: lang,
    ),
    mapping: SearchResultModel.toDomain,
  );
}
