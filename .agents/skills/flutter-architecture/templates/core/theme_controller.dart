import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Mode de theme global (etat app-wide).
class ThemeController extends ChangeNotifier {
  ThemeController({required AppThemeStorage storage}) : _storage = storage;

  final AppThemeStorage _storage;
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> load() async {
    final stored = await _storage.readThemeMode();
    if (stored != _themeMode) {
      _themeMode = stored;
      notifyListeners();
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
    await _storage.writeThemeMode(mode);
  }
}

class AppThemeStorage {
  AppThemeStorage({SharedPreferences? preferences})
    : _preferences = preferences;

  static const themeModeKey = 'appThemeMode';

  SharedPreferences? _preferences;

  Future<SharedPreferences> get _instance async =>
      _preferences ??= await SharedPreferences.getInstance();

  Future<ThemeMode> readThemeMode() async {
    try {
      final value = (await _instance).getString(themeModeKey);
      return switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
    } catch (_) {
      return ThemeMode.system;
    }
  }

  Future<void> writeThemeMode(ThemeMode mode) async {
    try {
      await (await _instance).setString(themeModeKey, _encode(mode));
    } catch (_) {
      // fail-open
    }
  }

  static String _encode(ThemeMode mode) => switch (mode) {
    ThemeMode.light => 'light',
    ThemeMode.dark => 'dark',
    ThemeMode.system => 'system',
  };
}
