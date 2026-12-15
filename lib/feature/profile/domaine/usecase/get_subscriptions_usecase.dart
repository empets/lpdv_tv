import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/subscription.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

@lazySingleton
class GetSubscriptionsUsecase implements UseCase<List<Subscription>, void> {
  GetSubscriptionsUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<Subscription>>> call(params) {
    return repository.getSubscriptions();
  }
}
