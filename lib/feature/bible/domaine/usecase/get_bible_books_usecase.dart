import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class GetBibleBooksParams {
  const GetBibleBooksParams({this.translation, this.lang});

  final String? translation;
  final String? lang;
}

@lazySingleton
class GetBibleBooksUsecase
    implements UseCase<List<BibleBook>, GetBibleBooksParams> {
  GetBibleBooksUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, List<BibleBook>>> call(GetBibleBooksParams params) {
    return repository.getBooks(
      translation: params.translation,
      lang: params.lang,
    );
  }
}
