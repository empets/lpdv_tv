import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

class ContentsQuery {
  const ContentsQuery({
    this.type,
    this.sort,
    this.search,
    this.intervenantId,
    this.page = 1,
    this.perPage = 12,
    this.lang = 'fr',
  });

  final String? type;
  final String? sort;
  final String? search;
  final String? intervenantId;
  final int page;
  final int perPage;
  final String lang;
}

@lazySingleton
class GetContentsUsecase implements UseCase<PageContent, ContentsQuery> {
  GetContentsUsecase(this.repository);

  final ContentsRepository repository;

  @override
  Future<Either<Failure, PageContent>> call(ContentsQuery params) {
    return repository.getContents(
      type: params.type,
      sort: params.sort,
      search: params.search,
      intervenantId: params.intervenantId,
      page: params.page,
      perPage: params.perPage,
      lang: params.lang,
    );
  }
}
