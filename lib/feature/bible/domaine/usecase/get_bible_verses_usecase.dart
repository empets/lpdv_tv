import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class GetBibleVersesParams {
  const GetBibleVersesParams({
    required this.book,
    required this.chapter,
    this.translation,
  });

  final String book;
  final int chapter;
  final String? translation;
}

@lazySingleton
class GetBibleVersesUsecase
    implements UseCase<List<BibleVerse>, GetBibleVersesParams> {
  GetBibleVersesUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, List<BibleVerse>>> call(GetBibleVersesParams params) {
    return repository.getVerses(
      params.book,
      params.chapter,
      translation: params.translation,
    );
  }
}
