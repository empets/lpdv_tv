import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

@lazySingleton
class UpdateProfileUsecase
    implements UseCase<ProfileSummary, UpdateProfileRequest> {
  UpdateProfileUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, ProfileSummary>> call(UpdateProfileRequest params) {
    return repository.updateProfile(params);
  }
}
