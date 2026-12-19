import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Fournit la version installée de l'application.
@lazySingleton
class AppVersionInfo {
  AppVersionInfo({PackageInfoClient? client})
    : _client = client ?? const PackageInfoClient();

  final PackageInfoClient _client;

  /// Version installée, ou `null` si elle est illisible.
  Future<AppVersion?> get installedVersion async {
    try {
      final info = await _client.getAll();
      return AppVersion.tryParse(info.version);
    } catch (_) {
      return null;
    }
  }
}

/// Accès à `package_info_plus`, remplaçable dans les tests.
@lazySingleton
class PackageInfoClient {
  const PackageInfoClient();

  Future<PackageInfo> getAll() => PackageInfo.fromPlatform();
}
