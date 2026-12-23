import 'package:flutter/material.dart';
import 'package:lpdv_tv/core/theme/app_theme_storage.dart';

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
