import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/connexion/connectivity_controller.dart';
import 'package:lpdv_tv/core/connexion/offline_screen.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';
import 'package:lpdv_tv/core/session/session_loading_screen.dart';
import 'package:lpdv_tv/core/session/session_scope.dart';
import 'package:lpdv_tv/core/session/session_switcher.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/login_screen.dart';
import 'package:lpdv_tv/screen_overview.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late final ConnectivityController _connectivityController;
  late final OfflineScreenPresenter _offlineScreenPresenter;
  late final SessionController _sessionController;

  @override
  void initState() {
    super.initState();
    _connectivityController = ConnectivityController();
    _offlineScreenPresenter = OfflineScreenPresenter(
      navigatorKey: _navigatorKey,
      controller: _connectivityController,
    );
    _sessionController = SessionController();
    unawaited(_sessionController.initialize());
  }

  @override
  void dispose() {
    _offlineScreenPresenter.dispose();
    _connectivityController.dispose();
    _sessionController.dispose();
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
          child: MaterialApp(
            navigatorKey: _navigatorKey,
            debugShowCheckedModeBanner: false,
            theme: ThemeData.light().copyWith(
              primaryColor: Colors.black,
              scaffoldBackgroundColor: MyPalette.light.canvas,
              textTheme: GoogleFonts.robotoTextTheme(
                Theme.of(context).textTheme,
              ),
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: MyColors.primaryOrange,
              scaffoldBackgroundColor: MyPalette.dark.canvas,
              textTheme: GoogleFonts.robotoTextTheme(
                ThemeData.dark().textTheme,
              ),
              colorScheme: ColorScheme.fromSeed(
                seedColor: MyColors.primaryBlue,
                brightness: Brightness.dark,
              ),
            ),
            themeMode: ThemeMode.system,
            home: child!,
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
