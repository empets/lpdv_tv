import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/repository/feature_update_repository.dart';

/// Vérifie au lancement si une nouvelle fonctionnalité est disponible.
@lazySingleton
class CheckFeatureUpdateUseCase
    implements UseCase<FeatureUpdate?, EmptyRequest> {
  CheckFeatureUpdateUseCase(this.repository);

  final FeatureUpdateRepository repository;

  @override
  Future<Either<Failure, FeatureUpdate?>> call(EmptyRequest params) {
    return repository.checkFeatureUpdate();
  }
}
