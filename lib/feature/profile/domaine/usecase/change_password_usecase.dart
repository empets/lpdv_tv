import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

@lazySingleton
class ChangePasswordUsecase
    implements UseCase<Unit, ChangePasswordRequest> {
  ChangePasswordUsecase(this.repository);

  final ProfileRepository repository;

  @override
  Future<Either<Failure, Unit>> call(ChangePasswordRequest params) {
    return repository.changePassword(params);
  }
}
