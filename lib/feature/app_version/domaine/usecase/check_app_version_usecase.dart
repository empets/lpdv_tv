import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/app_version_info.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_update_decision.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version_policy.dart';
import 'package:lpdv_tv/feature/app_version/domaine/repository/app_version_repository.dart';

/// Décide si une mise à jour est obligatoire, facultative ou inutile.
@lazySingleton
class CheckAppVersionUseCase
    implements UseCase<AppUpdateDecision, EmptyRequest> {
  CheckAppVersionUseCase(
    this.repository,
    this.versionInfo,
    this.dismissedStorage,
  );

  final AppVersionRepository repository;
  final AppVersionInfo versionInfo;
  final AppUpdateDismissedStorage dismissedStorage;

  @override
  Future<Either<Failure, AppUpdateDecision>> call(EmptyRequest params) async {
    try {
      final installed = await versionInfo.installedVersion;
      if (installed == null) return const Right(AppUpdateDecision.none());

      final policyResult = await repository.getVersionPolicy();
      final policy = policyResult.fold((_) => null, (policy) => policy);
      if (policy == null) return const Right(AppUpdateDecision.none());

      final decision = await _decide(installed, policy);
      return Right(decision);
    } catch (_) {
      return const Right(AppUpdateDecision.none());
    }
  }

  Future<AppUpdateDecision> _decide(
    AppVersion installed,
    AppVersionPolicy policy,
  ) async {
    final required = policy.requiredVersion;
    if (policy.isRequiredToUpdate && required != null && installed < required) {
      return AppUpdateDecision.required(storeUrl: policy.storeUrl);
    }

    final latest = policy.latestVersion;
    if (latest == null || installed >= latest) {
      return const AppUpdateDecision.none();
    }

    final dismissed = await _readDismissed();
    if (dismissed == latest.toString()) {
      return const AppUpdateDecision.none();
    }
    return AppUpdateDecision.optional(
      latestVersion: latest,
      storeUrl: policy.storeUrl,
    );
  }

  Future<String?> _readDismissed() async {
    try {
      return await dismissedStorage.getDismissedVersion();
    } catch (_) {
      return null;
    }
  }
}
