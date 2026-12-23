import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_search_page.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class SearchBibleVersesParams {
  const SearchBibleVersesParams({
    required this.query,
    this.translation,
    this.page,
    this.lang,
  });

  final String query;
  final String? translation;
  final int? page;
  final String? lang;
}

@lazySingleton
class SearchBibleVersesUsecase
    implements UseCase<BibleSearchPage, SearchBibleVersesParams> {
  SearchBibleVersesUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, BibleSearchPage>> call(
    SearchBibleVersesParams params,
  ) {
    return repository.searchVerses(
      query: params.query,
      translation: params.translation,
      page: params.page,
      lang: params.lang,
    );
  }
}
