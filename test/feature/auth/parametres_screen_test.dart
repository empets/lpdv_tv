import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/core/theme/app_theme_storage.dart';
import 'package:lpdv_tv/core/theme/theme_controller.dart';
import 'package:lpdv_tv/core/theme/theme_scope.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/logout_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/notification/presentation/bloc/notification_bloc.dart';
import 'package:lpdv_tv/feature/notification/presentation/page/notification_screen.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockProfileSettingsBloc
    extends MockBloc<ProfileSettingsEvent, ProfileSettingsState>
    implements ProfileSettingsBloc {}

class _MockLogoutBloc extends MockBloc<LogoutEvent, LogoutState>
    implements LogoutBloc {}

class _MockNotificationBloc
    extends MockBloc<NotificationEvent, NotificationState>
    implements NotificationBloc {}

void main() {
  late _MockProfileSettingsBloc profileBloc;
  late _MockLogoutBloc logoutBloc;
  late _MockNotificationBloc notificationBloc;
  late ThemeController themeController;

  setUp(() async {
    await getIt.reset();
    SharedPreferences.setMockInitialValues({});
    themeController = ThemeController(storage: AppThemeStorage());
    addTearDown(themeController.dispose);
    profileBloc = _MockProfileSettingsBloc();
    logoutBloc = _MockLogoutBloc();
    notificationBloc = _MockNotificationBloc();
    final profileState = ProfileSettingsState(
      profile: MyProfile(
        id: 'user-1',
        name: 'Jean Dupont',
        email: 'jean@example.com',
        followersCount: 0,
        followingCount: 0,
      ),
    );
    when(() => profileBloc.state).thenReturn(profileState);
    whenListen(
      profileBloc,
      const Stream<ProfileSettingsState>.empty(),
      initialState: profileState,
    );
    when(() => logoutBloc.state).thenReturn(const LogoutState());
    whenListen(
      logoutBloc,
      const Stream<LogoutState>.empty(),
      initialState: const LogoutState(),
    );
    when(() => notificationBloc.state).thenReturn(const NotificationState());
    whenListen(
      notificationBloc,
      const Stream<NotificationState>.empty(),
      initialState: const NotificationState(),
    );
    getIt.registerFactory<ProfileSettingsBloc>(() => profileBloc);
    getIt.registerFactory<LogoutBloc>(() => logoutBloc);
    getIt.registerFactory<NotificationBloc>(() => notificationBloc);
  });

  tearDown(() async => getIt.reset());

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Widget app({
    ThemeData? theme,
    ValueListenable<int>? refreshTrigger,
    ThemeController? controller,
  }) {
    final activeController = controller ?? themeController;
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, _) => ThemeScope(
        controller: activeController,
        child: ListenableBuilder(
          listenable: activeController,
          builder: (_, _) => MaterialApp(
            theme: theme ?? AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: activeController.themeMode,
            home: ParametresScreen(refreshTrigger: refreshTrigger),
          ),
        ),
      ),
    );
  }

  testWidgets('renders the refreshed header, profile card and sections', (
    tester,
  ) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Mon compte'), findsOneWidget);
    expect(find.text('Gérez votre profil et vos préférences'), findsOneWidget);
    expect(find.text('Jean Dupont'), findsOneWidget);
    expect(find.text('jean@example.com'), findsOneWidget);
    expect(find.text('Modifier'), findsOneWidget);
    expect(find.byTooltip('Modifier le profil'), findsOneWidget);

    expect(find.text('PRÉFÉRENCES'), findsOneWidget);
    expect(find.text('SÉCURITÉ & SUPPORT'), findsOneWidget);
    expect(find.text('SESSION'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Thème'), findsOneWidget);
    expect(find.text('Système'), findsOneWidget);
    expect(find.text('Changer le mot de passe'), findsOneWidget);
    expect(find.text('Nous contacter'), findsOneWidget);
    expect(find.text('Site web'), findsOneWidget);
    expect(find.text('Se déconnecter'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('highlights the logout tile with the destructive red style', (
    tester,
  ) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pump();

    final logoutTitle = tester.widget<Text>(find.text('Se déconnecter'));
    expect(logoutTitle.style?.color, Colors.red);
  });

  testWidgets('keeps the notifications navigation working', (tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pump();

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationScreen), findsOneWidget);
  });

  testWidgets('reloads the profile when the refresh trigger fires', (
    tester,
  ) async {
    setPhoneSize(tester);
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(refreshTrigger: trigger));
    await tester.pump();
    clearInteractions(profileBloc);

    trigger.value++;
    await tester.pump();

    verify(
      () => profileBloc.add(const ProfileSettingsLoadRequested()),
    ).called(1);
    verifyNever(() => logoutBloc.add(const LogoutRequested()));
  });

  testWidgets('pull gesture refreshes the account tab', (tester) async {
    setPhoneSize(tester);
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, _) => MaterialApp(
          home: Scaffold(
            body: RefreshIndicator(
              onRefresh: () async {
                trigger.value++;
              },
              child: ParametresScreen(refreshTrigger: trigger),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    clearInteractions(profileBloc);

    await tester.fling(find.byType(ListView).first, const Offset(0, 350), 1000);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(trigger.value, 1);
    verify(
      () => profileBloc.add(const ProfileSettingsLoadRequested()),
    ).called(1);
  });

  testWidgets('theme selector applies and persists the chosen mode', (
    tester,
  ) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('Système'), findsOneWidget);
    await tester.tap(find.text('Thème'));
    await tester.pumpAndSettle();
    expect(find.text("Thème de l'application"), findsOneWidget);
    expect(find.byType(RadioListTile<ThemeMode>), findsNWidgets(3));

    await tester.tap(find.text('Sombre'));
    await tester.pumpAndSettle();

    expect(find.text("Thème de l'application"), findsNothing);
    expect(themeController.themeMode, ThemeMode.dark);
    expect(find.text('Sombre'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.text('Thème'))).brightness,
      Brightness.dark,
    );
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString(AppThemeStorage.themeModeKey), 'dark');

    final restored = ThemeController(storage: AppThemeStorage());
    await restored.load();
    expect(restored.themeMode, ThemeMode.dark);
    restored.dispose();
    expect(tester.takeException(), isNull);
  });

  testWidgets('theme sheet is readable in dark theme and switches modes', (
    tester,
  ) async {
    setPhoneSize(tester);
    await themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('Sombre'), findsOneWidget);

    await tester.tap(find.text('Thème'));
    await tester.pumpAndSettle();

    final title = tester.widget<Text>(find.text("Thème de l'application"));
    expect(title.style?.color, MyPalette.dark.text);
    final tiles = tester
        .widgetList<RadioListTile<ThemeMode>>(
          find.byType(RadioListTile<ThemeMode>),
        )
        .toList();
    expect(tiles.map((tile) => tile.value), [
      ThemeMode.system,
      ThemeMode.light,
      ThemeMode.dark,
    ]);
    expect(
      tiles.firstWhere((tile) => tile.value == ThemeMode.dark).groupValue,
      ThemeMode.dark,
    );

    await tester.tap(find.text('Clair'));
    await tester.pumpAndSettle();
    expect(themeController.themeMode, ThemeMode.light);
    expect(
      Theme.of(tester.element(find.text('Thème'))).brightness,
      Brightness.light,
    );

    await tester.tap(find.text('Thème'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(RadioListTile<ThemeMode>, 'Système'));
    await tester.pumpAndSettle();
    expect(themeController.themeMode, ThemeMode.system);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders without overflow in dark theme on a small screen', (
    tester,
  ) async {
    setPhoneSize(tester);
    await tester.pumpWidget(app(theme: ThemeData.dark()));
    await tester.pump();

    expect(find.text('Mon compte'), findsOneWidget);
    expect(find.text('Jean Dupont'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    await tester.ensureVisible(find.text('Se déconnecter'));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
