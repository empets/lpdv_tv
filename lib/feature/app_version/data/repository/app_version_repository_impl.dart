import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/repository/app_version_repository.dart';

@LazySingleton(as: AppVersionRepository)
class AppVersionRepositoryImpl implements AppVersionRepository {
  AppVersionRepositoryImpl(this.remoteService);

  final AppVersionRemoteService remoteService;

  @override
  Future<Either<Failure, AppVersion?>> getMinimumVersion() async {
    final result = await remoteService.getMinimumVersion();
    switch (result) {
      case Success<String?>(:final data):
        return Right(AppVersion.tryParse(data));
      case ServerError<String?>(:final errors):
        return Left(
          NetworkFailure(
            message: errors.message ?? '',
            code: errors.code ?? '',
          ),
        );
      default:
        return const Left(
          InternalFailure(message: 'Version minimale illisible.'),
        );
    }
  }
}
