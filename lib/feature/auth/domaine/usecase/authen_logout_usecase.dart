import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/auth/domaine/repository/auth_repository.dart';

@lazySingleton
class AuthenLogoutUsecase implements UseCase<Unit, void> {
  AuthenLogoutUsecase(this.repository);

  final AuthRepository repository;

  @override
  Future<Either<Failure, Unit>> call(params) {
    return repository.logout();
  }
}
