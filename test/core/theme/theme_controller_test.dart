import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/theme/app_theme_storage.dart';
import 'package:lpdv_tv/core/theme/theme_controller.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('defaults to system theme', () async {
    final controller = ThemeController(storage: AppThemeStorage());

    expect(controller.themeMode, ThemeMode.system);
    await controller.load();
    expect(controller.themeMode, ThemeMode.system);
  });

  test('loads light, dark and system preferences', () async {
    for (final entry in {
      'light': ThemeMode.light,
      'dark': ThemeMode.dark,
      'system': ThemeMode.system,
    }.entries) {
      SharedPreferences.setMockInitialValues({
        AppThemeStorage.themeModeKey: entry.key,
      });
      final controller = ThemeController(storage: AppThemeStorage());
      await controller.load();
      expect(controller.themeMode, entry.value);
    }
  });

  test('falls back to system for unknown or unreadable preferences', () async {
    SharedPreferences.setMockInitialValues({
      AppThemeStorage.themeModeKey: 'unknown',
    });
    final invalidController = ThemeController(storage: AppThemeStorage());
    await invalidController.load();
    expect(invalidController.themeMode, ThemeMode.system);

    final preferences = _MockSharedPreferences();
    when(() => preferences.getString(any())).thenThrow(Exception('broken'));
    final brokenController = ThemeController(
      storage: AppThemeStorage(preferences: preferences),
    );
    await brokenController.load();
    expect(brokenController.themeMode, ThemeMode.system);
  });

  test('setThemeMode notifies, persists and restores', () async {
    final controller = ThemeController(storage: AppThemeStorage());
    var notifications = 0;
    controller.addListener(() => notifications++);

    await controller.setThemeMode(ThemeMode.dark);

    expect(controller.themeMode, ThemeMode.dark);
    expect(notifications, 1);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString(AppThemeStorage.themeModeKey), 'dark');

    final restored = ThemeController(storage: AppThemeStorage());
    await restored.load();
    expect(restored.themeMode, ThemeMode.dark);
  });

  test('setThemeMode persists light and system choices', () async {
    final controller = ThemeController(storage: AppThemeStorage());

    await controller.setThemeMode(ThemeMode.light);
    expect(controller.themeMode, ThemeMode.light);
    await controller.setThemeMode(ThemeMode.system);
    expect(controller.themeMode, ThemeMode.system);

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString(AppThemeStorage.themeModeKey), 'system');
  });
}
