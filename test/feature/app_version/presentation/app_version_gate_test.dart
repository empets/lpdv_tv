import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_update_decision.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_blocking_screen.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_gate.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_optional_dialog.dart';
import 'package:mocktail/mocktail.dart';

class _MockCheck extends Mock implements CheckAppVersionUseCase {}

class _MockOpenStore extends Mock implements OpenStoreUsecase {}

class _MockDismissedStorage extends Mock implements AppUpdateDismissedStorage {}

void main() {
  setUpAll(() {
    registerFallbackValue(EmptyRequest());
    registerFallbackValue('');
  });

  late _MockCheck check;
  late _MockOpenStore openStore;
  late _MockDismissedStorage dismissedStorage;
  late AppVersionBloc bloc;

  /// Le bloc doit être créé dans le corps du test (zone fake-async).
  void createBloc() {
    check = _MockCheck();
    openStore = _MockOpenStore();
    dismissedStorage = _MockDismissedStorage();
    when(
      () => openStore.call(storeUrl: any(named: 'storeUrl')),
    ).thenAnswer((_) async => const Right(true));
    when(() => dismissedStorage.markDismissed(any())).thenAnswer((_) async {});
    bloc = AppVersionBloc(
      checkAppVersionUseCase: check,
      openStoreUsecase: openStore,
      dismissedStorage: dismissedStorage,
    );
  }

  tearDown(() => bloc.close());

  void stubDecision(AppUpdateDecision decision) {
    when(() => check.call(any())).thenAnswer((_) async => Right(decision));
  }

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
    stubDecision(const AppUpdateDecision.none());

    await pumpGate(tester);

    expect(find.text('contenu de l app'), findsOneWidget);
    expect(find.byType(AppVersionBlockingScreen), findsNothing);
    expect(find.byType(AppVersionOptionalDialog), findsNothing);
  });

  testWidgets('a required update blocks the app in a single route', (
    tester,
  ) async {
    createBloc();
    stubDecision(
      const AppUpdateDecision.required(storeUrl: 'https://store.example/app'),
    );

    await pumpGate(tester);
    bloc.add(const AppVersionCheckRequested());
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
    expect(find.byType(AppVersionOptionalDialog), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);

    await tester.tap(find.text(AppVersionBlockingScreen.buttonText));
    await tester.pumpAndSettle();
    verify(
      () => openStore.call(storeUrl: 'https://store.example/app'),
    ).called(1);
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
  });

  testWidgets('the blocking route is removed once the version is up to date', (
    tester,
  ) async {
    createBloc();
    var decision = const AppUpdateDecision.required();
    when(() => check.call(any())).thenAnswer((_) async => Right(decision));

    await pumpGate(tester);
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);

    decision = const AppUpdateDecision.none();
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

  testWidgets('an optional update shows a dismissible dialog once', (
    tester,
  ) async {
    createBloc();
    stubDecision(
      const AppUpdateDecision.optional(
        latestVersion: AppVersion(1, 4, 0),
        storeUrl: 'https://store.example/app',
      ),
    );

    await pumpGate(tester);
    bloc.add(const AppVersionCheckRequested());
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionOptionalDialog), findsOneWidget);
    expect(find.text(AppVersionOptionalDialog.titleText), findsOneWidget);
    expect(find.textContaining('1.4.0'), findsOneWidget);
    expect(find.text(AppVersionOptionalDialog.laterText), findsOneWidget);
    expect(find.text(AppVersionOptionalDialog.updateText), findsOneWidget);
    expect(find.byType(AppVersionBlockingScreen), findsNothing);
  });

  testWidgets('Plus tard closes the dialog and remembers the version', (
    tester,
  ) async {
    createBloc();
    stubDecision(
      const AppUpdateDecision.optional(latestVersion: AppVersion(1, 4, 0)),
    );

    await pumpGate(tester);
    await tester.tap(find.text(AppVersionOptionalDialog.laterText));
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionOptionalDialog), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
    verify(() => dismissedStorage.markDismissed('1.4.0')).called(1);
  });

  testWidgets('update action opens the policy store URL and dismisses', (
    tester,
  ) async {
    createBloc();
    stubDecision(
      const AppUpdateDecision.optional(
        latestVersion: AppVersion(1, 4, 0),
        storeUrl: 'https://store.example/app',
      ),
    );

    await pumpGate(tester);
    await tester.tap(find.text(AppVersionOptionalDialog.updateText));
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionOptionalDialog), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
    verify(() => dismissedStorage.markDismissed('1.4.0')).called(1);
    verify(
      () => openStore.call(storeUrl: 'https://store.example/app'),
    ).called(1);
  });

  testWidgets('system back dismisses the optional dialog without blocking', (
    tester,
  ) async {
    createBloc();
    stubDecision(
      const AppUpdateDecision.optional(latestVersion: AppVersion(1, 4, 0)),
    );

    await pumpGate(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionOptionalDialog), findsNothing);
    expect(find.text('contenu de l app'), findsOneWidget);
    verify(() => dismissedStorage.markDismissed('1.4.0')).called(1);
  });

  testWidgets('a required update takes priority over an open optional dialog', (
    tester,
  ) async {
    createBloc();
    var decision = const AppUpdateDecision.optional(
      latestVersion: AppVersion(1, 4, 0),
      storeUrl: 'https://store.example/app',
    );
    when(() => check.call(any())).thenAnswer((_) async => Right(decision));

    await pumpGate(tester);
    expect(find.byType(AppVersionOptionalDialog), findsOneWidget);

    decision = const AppUpdateDecision.required(
      storeUrl: 'https://store.example/app',
    );
    bloc.add(const AppVersionCheckRequested());
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionOptionalDialog), findsNothing);
    expect(find.byType(AppVersionBlockingScreen), findsOneWidget);
    verifyNever(() => dismissedStorage.markDismissed(any()));
  });
}
