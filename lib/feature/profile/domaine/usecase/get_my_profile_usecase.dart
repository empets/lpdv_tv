import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

@lazySingleton
class GetMyProfileUsecase implements UseCase<MyProfile, void> {
  GetMyProfileUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, MyProfile>> call(params) {
    return repository.getMyProfile();
  }
}
