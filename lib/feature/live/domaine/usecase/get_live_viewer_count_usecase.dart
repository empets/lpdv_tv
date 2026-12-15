import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

@lazySingleton
class GetLiveViewerCountUsecase implements UseCase<int, String> {
  GetLiveViewerCountUsecase(this.repository);

  final LiveRepository repository;

  @override
  Future<Either<Failure, int>> call(String liveId) {
    return repository.getViewerCount(liveId);
  }
}
