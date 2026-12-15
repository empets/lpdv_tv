import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

class FollowUserParams {
  const FollowUserParams({required this.id});

  final String id;
}

@lazySingleton
class FollowUserUsecase implements UseCase<FollowStatus, FollowUserParams> {
  FollowUserUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, FollowStatus>> call(FollowUserParams params) {
    return repository.followUser(params.id);
  }
}
