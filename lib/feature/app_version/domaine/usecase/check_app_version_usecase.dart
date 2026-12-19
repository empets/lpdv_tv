import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/app_version_info.dart';
import 'package:lpdv_tv/feature/app_version/domaine/repository/app_version_repository.dart';

/// Indique si la version installée est inférieure à la version minimale.
@lazySingleton
class CheckAppVersionUseCase implements UseCase<bool, EmptyRequest> {
  CheckAppVersionUseCase(this.repository, this.versionInfo);

  final AppVersionRepository repository;
  final AppVersionInfo versionInfo;

  @override
  Future<Either<Failure, bool>> call(EmptyRequest params) async {
    final installed = await versionInfo.installedVersion;
    if (installed == null) return const Right(false);

    final minimum = await repository.getMinimumVersion();

    return minimum.fold(
      (failure) => const Right(false),
      (minimum) => Right(minimum != null && installed < minimum),
    );
  }
}
