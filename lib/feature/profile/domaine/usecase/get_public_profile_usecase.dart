import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

class GetPublicProfileParams {
  const GetPublicProfileParams({required this.usernameOrId});

  final String usernameOrId;
}

@lazySingleton
class GetPublicProfileUsecase
    implements UseCase<PublicProfile, GetPublicProfileParams> {
  GetPublicProfileUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, PublicProfile>> call(GetPublicProfileParams params) {
    return repository.getPublicProfile(params.usernameOrId);
  }
}
