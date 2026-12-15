import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

class GetFollowingParams {
  const GetFollowingParams({required this.id});

  final String id;
}

@lazySingleton
class GetFollowingUsecase
    implements UseCase<List<ProfileSummary>, GetFollowingParams> {
  GetFollowingUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<ProfileSummary>>> call(
    GetFollowingParams params,
  ) {
    return repository.getFollowing(params.id);
  }
}
