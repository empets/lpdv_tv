import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class GetBibleChaptersParams {
  const GetBibleChaptersParams({required this.book, this.translation});

  final String book;
  final String? translation;
}

@lazySingleton
class GetBibleChaptersUsecase
    implements UseCase<List<BibleChapter>, GetBibleChaptersParams> {
  GetBibleChaptersUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, List<BibleChapter>>> call(
    GetBibleChaptersParams params,
  ) {
    return repository.getChapters(
      params.book,
      translation: params.translation,
    );
  }
}
