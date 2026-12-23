import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

class MarkReadingPlanDayParams {
  const MarkReadingPlanDayParams({required this.slug, required this.day});

  final String slug;
  final int day;
}

@lazySingleton
class MarkReadingPlanDayUsecase
    implements UseCase<ReadingPlanProgress, MarkReadingPlanDayParams> {
  MarkReadingPlanDayUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, ReadingPlanProgress>> call(
    MarkReadingPlanDayParams params,
  ) {
    return repository.markReadingPlanDay(params.slug, params.day);
  }
}
