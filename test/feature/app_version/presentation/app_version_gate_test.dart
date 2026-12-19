import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_blocking_screen.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_gate.dart';
import 'package:mocktail/mocktail.dart';

class _MockCheck extends Mock implements CheckAppVersionUseCase {}

class _MockOpenStore extends Mock implements OpenStoreUsecase {}

void main() {
  setUpAll(() => registerFallbackValue(EmptyRequest()));

  late _MockCheck check;
  late AppVersionBloc bloc;

  /// Le bloc doit être créé dans le corps du test (zone fake-async).
  void createBloc() {
    check = _MockCheck();
    bloc = AppVersionBloc(
      checkAppVersionUseCase: check,
      openStoreUsecase: OpenStoreUsecase(const StoreLauncher()),
    );
  }

  tearDown(() => bloc.close());

  Future<void> pumpGate(WidgetTester tester) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, child) => MaterialApp(
          navigatorKey: navigatorKey,
          home: AppVersionGate(
            bloc: bloc,
            navigatorKey: navigatorKey,
            child: const Scaffold(body: Text('contenu de l app')),
          ),
        ),
      ),
    );
    bloc.add(const AppVersionCheckRequested());
    await tester.pumpAndSettle();
  }

  testWidgets('nothing is displayed when the version is up to date', (
    tester,
  ) async {
    createBloc();
    when(() => check.call(any())).thenAnswer((_) async => const Right(false));

    await pumpGate(tester);

    expect(find.text('contenu de l app'), findsOneWidget);
    expect(find.byType(AppVersionBlockingScreen), findsNothing);
  });

  testWidgets('an outdated version blocks the app in a single route', (
    tester,
  ) async {
    createBloc();
    when(() => check.call(any())).thenAnswer((_) async => const Right(true));

    await pumpGate(tester);
    bloc.add(const AppVersionCheckRequested());
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
    expect(find.text('contenu de l app'), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
  });

  testWidgets('the blocking route is removed once the version is up to date', (
    tester,
  ) async {
    createBloc();
    var outdated = true;
    when(() => check.call(any())).thenAnswer((_) async => Right(outdated));

    await pumpGate(tester);
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);

    outdated = false;
    bloc.add(const AppVersionCheckRequested());
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionBlockingScreen), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
  });

  testWidgets('a check error does not block the app', (tester) async {
    createBloc();
    when(() => check.call(any())).thenAnswer(
      (_) async => const Left(NetworkFailure(message: 'hors ligne')),
    );

    await pumpGate(tester);

    expect(find.text('contenu de l app'), findsOneWidget);
    expect(find.byType(AppVersionBlockingScreen), findsNothing);
  });
}
