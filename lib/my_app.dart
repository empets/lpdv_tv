import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lpdv_tv/core/connexion/connectivity_controller.dart';
import 'package:lpdv_tv/core/connexion/offline_screen.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';
import 'package:lpdv_tv/core/session/session_loading_screen.dart';
import 'package:lpdv_tv/core/session/session_scope.dart';
import 'package:lpdv_tv/core/session/session_switcher.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/core/theme/app_theme_storage.dart';
import 'package:lpdv_tv/core/theme/theme_controller.dart';
import 'package:lpdv_tv/core/theme/theme_scope.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/login_screen.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_gate.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/check_feature_update_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/usecase/mark_feature_update_seen_usecase.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_bloc.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_event.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/page/feature_update_gate.dart';
import 'package:lpdv_tv/screen_overview.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.themeController});

  final ThemeController? themeController;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late final ConnectivityController _connectivityController;
  late final OfflineScreenPresenter _offlineScreenPresenter;
  late final SessionController _sessionController;
  late final AppVersionBloc _appVersionBloc;
  late final FeatureUpdateBloc _featureUpdateBloc;
  late final ThemeController _themeController;
  late final bool _ownsThemeController;

  @override
  void initState() {
    super.initState();
    _themeController =
        widget.themeController ?? ThemeController(storage: AppThemeStorage());
    _ownsThemeController = widget.themeController == null;
    if (_ownsThemeController) {
      unawaited(_themeController.load());
    }
    _themeController.addListener(_syncSystemUi);
    WidgetsBinding.instance.addObserver(this);
    _syncSystemUi();
    _connectivityController = ConnectivityController();
    _offlineScreenPresenter = OfflineScreenPresenter(
      navigatorKey: _navigatorKey,
      controller: _connectivityController,
    );
    _sessionController = SessionController();
    unawaited(_sessionController.initialize());
    _appVersionBloc = AppVersionBloc(
      checkAppVersionUseCase: getIt<CheckAppVersionUseCase>(),
      openStoreUsecase: getIt<OpenStoreUsecase>(),
      dismissedStorage: getIt<AppUpdateDismissedStorage>(),
    );
    _featureUpdateBloc = FeatureUpdateBloc(
      checkFeatureUpdateUseCase: getIt<CheckFeatureUpdateUseCase>(),
      markFeatureUpdateSeenUsecase: getIt<MarkFeatureUpdateSeenUsecase>(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appVersionBloc.add(const AppVersionCheckRequested());
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _featureUpdateBloc.add(const FeatureUpdateCheckRequested());
    });
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    _syncSystemUi();
  }

  void _syncSystemUi() {
    final brightness = switch (_themeController.themeMode) {
      ThemeMode.light => Brightness.light,
      ThemeMode.dark => Brightness.dark,
      ThemeMode.system =>
        WidgetsBinding.instance.platformDispatcher.platformBrightness,
    };
    SystemChrome.setSystemUIOverlayStyle(
      AppTheme.systemUiOverlayStyle(brightness),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _themeController.removeListener(_syncSystemUi);
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    _offlineScreenPresenter.dispose();
    _connectivityController.dispose();
    _sessionController.dispose();
    _appVersionBloc.close();
    _featureUpdateBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return SessionScope(
          controller: _sessionController,
          child: ThemeScope(
            controller: _themeController,
            child: ListenableBuilder(
              listenable: _themeController,
              builder: (_, _) => MaterialApp(
                navigatorKey: _navigatorKey,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: _themeController.themeMode,
                home: AppVersionGate(
                  bloc: _appVersionBloc,
                  navigatorKey: _navigatorKey,
                  child: FeatureUpdateGate(
                    bloc: _featureUpdateBloc,
                    navigatorKey: _navigatorKey,
                    child: child!,
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: SessionSwitcher(
        controller: _sessionController,
        loadingBuilder: (_) => const SessionLoadingScreen(),
        unauthenticatedBuilder: (_) => const LoginScreen(),
        authenticatedBuilder: (_) => const OverviewScreen(),
      ),
    );
  }
}
