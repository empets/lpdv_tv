import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class GetVerseOfTheDayParams {
  const GetVerseOfTheDayParams({this.translation, this.lang});

  final String? translation;
  final String? lang;
}

@lazySingleton
class GetVerseOfTheDayUsecase
    implements UseCase<BibleVerse, GetVerseOfTheDayParams> {
  GetVerseOfTheDayUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, BibleVerse>> call(GetVerseOfTheDayParams params) {
    return repository.getVerseOfTheDay(
      translation: params.translation,
      lang: params.lang,
    );
  }
}
