import 'package:dartz/dartz.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version_policy.dart';

abstract class AppVersionRepository {
  /// Politique de version distante, avec valeurs par défaut fail-open.
  Future<Either<Failure, AppVersionPolicy>> getVersionPolicy();
}
