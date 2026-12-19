import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lpdv_tv/config/app_firebase.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';

/// Ouvre la page du store ; à remplacer dans les tests.
@lazySingleton
class StoreLauncher {
  const StoreLauncher();

  /// `true` si un store a pu être ouvert.
  Future<bool> call() async {
    final url = Uri.tryParse(AppFirebase.storeUrl);
    if (url == null || !url.hasAuthority) return false;
    return launchUrl(url, mode: LaunchMode.externalApplication);
  }
}

@lazySingleton
class OpenStoreUsecase implements UseCase<bool, EmptyRequest> {
  const OpenStoreUsecase(this._launcher);

  final StoreLauncher _launcher;

  @override
  Future<Either<Failure, bool>> call(EmptyRequest params) async {
    try {
      return Right(await _launcher());
    } catch (_) {
      return const Right(false);
    }
  }
}
