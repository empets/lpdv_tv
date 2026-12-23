import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

@lazySingleton
class GetBibleMarksUsecase implements UseCase<BibleMarks, EmptyRequest> {
  GetBibleMarksUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, BibleMarks>> call(EmptyRequest params) {
    return repository.getMarks();
  }
}
