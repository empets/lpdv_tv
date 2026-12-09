import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/connexion/check_connexion.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_login_usecase.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/login_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/register_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/register_screen.dart';
import 'package:lpdv_tv/screen_overview.dart';

import 'core/injection/injection_container.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light().copyWith(
            primaryColor: Colors.black,
            scaffoldBackgroundColor: MyPalette.light.canvas,
            textTheme: GoogleFonts.robotoTextTheme(Theme.of(context).textTheme),
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
          ),
          darkTheme: ThemeData.dark().copyWith(
            primaryColor: MyColors.primaryOrange,
            scaffoldBackgroundColor: MyPalette.dark.canvas,
            textTheme: GoogleFonts.robotoTextTheme(ThemeData.dark().textTheme),
            colorScheme: ColorScheme.fromSeed(
              seedColor: MyColors.primaryBlue,
              brightness: Brightness.dark,
            ),
          ),
          themeMode: ThemeMode.system,
          home: ConnectivityWrapper(child: child!),
        );
      },
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                RegisterBloc(repository: getIt<AuthenRegisterUsecase>()),
          ),
          BlocProvider(
            create: (context) =>
                AuthenLoginBloc(repository: getIt<AuthenLoginUsecase>()),
          ),
        ],
        child: OverviewScreen(),
      ),

      //RegisterScreen()
    );
  }
}
