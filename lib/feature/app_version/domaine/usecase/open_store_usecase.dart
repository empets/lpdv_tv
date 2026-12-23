import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/app_firebase.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';

/// Ouvre la page du store ; remplaçable dans les tests.
@lazySingleton
class StoreLauncher {
  const StoreLauncher();

  /// `true` si un store a pu être ouvert. [urlOverride] (politique Firebase)
  /// est prioritaire sur [AppFirebase.storeUrl].
  Future<bool> call([String? urlOverride]) async {
    final raw = (urlOverride?.trim().isNotEmpty ?? false)
        ? urlOverride!.trim()
        : AppFirebase.storeUrl.trim();
    final url = Uri.tryParse(raw);
    if (url == null || !url.hasAuthority) return false;
    return launchUrl(url, mode: LaunchMode.externalApplication);
  }
}

/// Usecase d'ouverture du store avec URL optionnelle.
@lazySingleton
class OpenStoreUsecase {
  const OpenStoreUsecase(this._launcher);

  final StoreLauncher _launcher;

  Future<Either<Failure, bool>> call({String? storeUrl}) async {
    try {
      return Right(await _launcher(storeUrl));
    } catch (_) {
      return const Right(false);
    }
  }
}
