import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

@lazySingleton
class GetBibleTranslationsUsecase
    implements UseCase<List<BibleTranslation>, EmptyRequest> {
  GetBibleTranslationsUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, List<BibleTranslation>>> call(EmptyRequest params) {
    return repository.getTranslations();
  }
}
