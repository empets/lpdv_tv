import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

class UnfollowUserParams {
  const UnfollowUserParams({required this.id});

  final String id;
}

@lazySingleton
class UnfollowUserUsecase
    implements UseCase<FollowStatus, UnfollowUserParams> {
  UnfollowUserUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, FollowStatus>> call(UnfollowUserParams params) {
    return repository.unfollowUser(params.id);
  }
}
