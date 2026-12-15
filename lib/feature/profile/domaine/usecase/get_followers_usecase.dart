import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

class GetFollowersParams {
  const GetFollowersParams({required this.id});

  final String id;
}

@lazySingleton
class GetFollowersUsecase
    implements UseCase<List<ProfileSummary>, GetFollowersParams> {
  GetFollowersUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<ProfileSummary>>> call(
    GetFollowersParams params,
  ) {
    return repository.getFollowers(params.id);
  }
}
