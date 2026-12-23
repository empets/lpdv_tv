import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version_policy.dart';
import 'package:lpdv_tv/feature/app_version/domaine/repository/app_version_repository.dart';

@LazySingleton(as: AppVersionRepository)
class AppVersionRepositoryImpl implements AppVersionRepository {
  AppVersionRepositoryImpl(this.remoteService);

  final AppVersionRemoteService remoteService;

  @override
  Future<Either<Failure, AppVersionPolicy>> getVersionPolicy() async {
    final result = await remoteService.getVersionPolicy();
    switch (result) {
      case Success(:final data):
        return Right(
          AppVersionPolicy(
            isRequiredToUpdate: data.isRequiredToUpdate,
            requiredVersion: AppVersion.tryParse(data.requiredVersion),
            latestVersion: AppVersion.tryParse(data.latestVersion),
            storeUrl: data.storeUrl,
          ),
        );
      case ServerError(:final errors):
        return Left(
          NetworkFailure(
            message: errors.message ?? '',
            code: errors.code ?? '',
          ),
        );
      default:
        return const Left(
          InternalFailure(message: 'Politique de version illisible.'),
        );
    }
  }
}
