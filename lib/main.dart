import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:media_kit/media_kit.dart';

import 'package:lpdv_tv/config/app_firebase.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/bloc/simple_bloc_observer.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/theme/app_theme_storage.dart';
import 'package:lpdv_tv/core/theme/theme_controller.dart';
import 'package:lpdv_tv/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();

  AppConfig.setup(Environment.development);
  await AppFirebase.initialize();
  await configureDependencies();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  Bloc.observer = const SimpleBlocObserver();
  final themeController = ThemeController(storage: AppThemeStorage());
  await themeController.load();
  runApp(MyApp(themeController: themeController));
}
