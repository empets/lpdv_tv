import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';

class SearchContentsQuery {
  const SearchContentsQuery({
    required this.query,
    this.type,
    this.page = 1,
    this.perPage = 12,
    this.lang = 'fr',
  });

  final String query;
  final String? type;
  final int page;
  final int perPage;
  final String lang;
}

@lazySingleton
class SearchContentsUsecase
    implements UseCase<SearchResult, SearchContentsQuery> {
  SearchContentsUsecase(this.repository);

  final ContentsRepository repository;

  @override
  Future<Either<Failure, SearchResult>> call(SearchContentsQuery params) {
    return repository.search(
      query: params.query,
      type: params.type,
      page: params.page,
      perPage: params.perPage,
      lang: params.lang,
    );
  }
}
