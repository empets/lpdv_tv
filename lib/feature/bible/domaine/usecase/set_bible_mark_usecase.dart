import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class SetBibleMarkParams {
  const SetBibleMarkParams({
    required this.book,
    required this.chapter,
    required this.verse,
    required this.bookmarked,
  });

  final String book;
  final int chapter;
  final int verse;
  final bool bookmarked;
}

@lazySingleton
class SetBibleMarkUsecase implements UseCase<Unit, SetBibleMarkParams> {
  SetBibleMarkUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, Unit>> call(SetBibleMarkParams params) {
    return repository.setMark(
      book: params.book,
      chapter: params.chapter,
      verse: params.verse,
      bookmarked: params.bookmarked,
    );
  }
}
