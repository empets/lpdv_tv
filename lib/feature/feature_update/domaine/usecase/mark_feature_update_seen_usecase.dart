import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/repository/feature_update_repository.dart';

/// Mémorise une annonce de fonctionnalité comme vue ou ignorée.
@lazySingleton
class MarkFeatureUpdateSeenUsecase implements UseCase<bool, String> {
  MarkFeatureUpdateSeenUsecase(this.repository);

  final FeatureUpdateRepository repository;

  @override
  Future<Either<Failure, bool>> call(String params) {
    return repository.markFeatureUpdateSeen(params);
  }
}
