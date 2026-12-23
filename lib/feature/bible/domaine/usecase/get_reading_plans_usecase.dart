import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

@lazySingleton
class GetReadingPlansUsecase
    implements UseCase<List<ReadingPlanSummary>, EmptyRequest> {
  GetReadingPlansUsecase(this.repository);

  final BibleRepository repository;

  @override
  Future<Either<Failure, List<ReadingPlanSummary>>> call(EmptyRequest params) {
    return repository.getReadingPlans();
  }
}
