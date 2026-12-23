import 'package:flutter/material.dart';

import 'package:{{package}}/core/app_theme.dart';
import 'package:{{package}}/core/theme_controller.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.themeController});

  final ThemeController? themeController;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final ThemeController _themeController;
  late final bool _ownsThemeController;

  @override
  void initState() {
    super.initState();
    _themeController =
        widget.themeController ?? ThemeController(storage: AppThemeStorage());
    _ownsThemeController = widget.themeController == null;
    if (_ownsThemeController) {
      _themeController.load();
    }
  }

  @override
  void dispose() {
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeController,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeController.themeMode,
        home: const Scaffold(
          body: Center(child: Text('Home')),
        ),
      ),
    );
  }
}
