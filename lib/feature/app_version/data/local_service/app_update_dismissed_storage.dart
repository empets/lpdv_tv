import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Mémorise la version de mise à jour facultative reportée par l'utilisateur.
@lazySingleton
class AppUpdateDismissedStorage {
  AppUpdateDismissedStorage({SharedPreferences? preferences})
    : _preferences = preferences;

  static const String dismissedVersionKey = 'dismissedAppVersion';

  SharedPreferences? _preferences;

  Future<SharedPreferences> get _instance async {
    return _preferences ??= await SharedPreferences.getInstance();
  }

  Future<String?> getDismissedVersion() async {
    try {
      return (await _instance).getString(dismissedVersionKey);
    } catch (_) {
      return null;
    }
  }

  Future<void> markDismissed(String version) async {
    try {
      await (await _instance).setString(dismissedVersionKey, version.trim());
    } catch (_) {
      return;
    }
  }
}
