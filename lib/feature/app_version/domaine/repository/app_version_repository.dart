import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';

abstract class AppVersionRepository {
  /// Version minimale imposée, ou `null` si aucune n'est définie.
  Future<Either<Failure, AppVersion?>> getMinimumVersion();
}
