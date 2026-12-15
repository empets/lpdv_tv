import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

@lazySingleton
class GetLiveViewerCountsUsecase
    implements UseCase<Map<String, int>, List<String>> {
  GetLiveViewerCountsUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, Map<String, int>>> call(List<String> liveIds) {
    return repository.getViewerCounts(liveIds);
  }
}
