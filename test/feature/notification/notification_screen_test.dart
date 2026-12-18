import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/logout_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/app_notification.dart';
import 'package:lpdv_tv/feature/notification/presentation/bloc/notification_bloc.dart';
import 'package:lpdv_tv/feature/notification/presentation/page/notification_screen.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotificationBloc
    extends MockBloc<NotificationEvent, NotificationState>
    implements NotificationBloc {}

class _MockProfileSettingsBloc
    extends MockBloc<ProfileSettingsEvent, ProfileSettingsState>
    implements ProfileSettingsBloc {}

class _MockLogoutBloc extends MockBloc<LogoutEvent, LogoutState>
    implements LogoutBloc {}

void main() {
  late _MockNotificationBloc notificationBloc;
  late _MockProfileSettingsBloc profileBloc;
  late _MockLogoutBloc logoutBloc;

  setUp(() async {
    await getIt.reset();
    notificationBloc = _MockNotificationBloc();
    profileBloc = _MockProfileSettingsBloc();
    logoutBloc = _MockLogoutBloc();
    when(() => notificationBloc.state).thenReturn(const NotificationState());
    whenListen(
      notificationBloc,
      const Stream<NotificationState>.empty(),
      initialState: const NotificationState(),
    );
    when(() => profileBloc.state).thenReturn(const ProfileSettingsState());
    whenListen(
      profileBloc,
      const Stream<ProfileSettingsState>.empty(),
      initialState: const ProfileSettingsState(),
    );
    when(() => logoutBloc.state).thenReturn(const LogoutState());
    whenListen(
      logoutBloc,
      const Stream<LogoutState>.empty(),
      initialState: const LogoutState(),
    );
    getIt.registerFactory<NotificationBloc>(() => notificationBloc);
    getIt.registerFactory<ProfileSettingsBloc>(() => profileBloc);
    getIt.registerFactory<LogoutBloc>(() => logoutBloc);
  });

  tearDown(() async => getIt.reset());

  Widget app(Widget home) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(home: home),
  );

  testWidgets('settings Notifications option opens the in-app screen', (
    tester,
  ) async {
    await tester.pumpWidget(app(const ParametresScreen()));
    await tester.pump();

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationScreen), findsOneWidget);
    expect(
      find.text('Vous n’avez pas encore de notification.'),
      findsOneWidget,
    );
  });

  testWidgets('shows a loader while notifications are loading', (tester) async {
    const loading = NotificationState(isLoading: true);
    when(() => notificationBloc.state).thenReturn(loading);
    whenListen(
      notificationBloc,
      const Stream<NotificationState>.empty(),
      initialState: loading,
    );

    await tester.pumpWidget(app(const NotificationScreen()));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows a retryable error when loading fails', (tester) async {
    const failed = NotificationState(error: 'Erreur réseau');
    when(() => notificationBloc.state).thenReturn(failed);
    whenListen(
      notificationBloc,
      const Stream<NotificationState>.empty(),
      initialState: failed,
    );

    await tester.pumpWidget(app(const NotificationScreen()));
    await tester.pump();
    clearInteractions(notificationBloc);

    expect(find.text('Erreur réseau'), findsOneWidget);
    await tester.tap(find.text('Réessayer'));
    await tester.pump();

    verify(
      () => notificationBloc.add(const NotificationsLoadRequested()),
    ).called(1);
  });

  testWidgets('renders notification content, type, and read state', (
    tester,
  ) async {
    final notice = AppNotification(
      id: 'notice-1',
      type: 'Nouveau contenu',
      title: 'Une émission est disponible',
      message: 'Découvrez le nouvel épisode.',
      read: false,
      createdAt: DateTime.utc(2026, 12, 17, 10),
    );
    final loaded = NotificationState(
      notifications: [notice],
      total: 1,
      unread: 1,
      page: 1,
    );
    when(() => notificationBloc.state).thenReturn(loaded);
    whenListen(
      notificationBloc,
      const Stream<NotificationState>.empty(),
      initialState: loaded,
    );

    await tester.pumpWidget(app(const NotificationScreen()));
    await tester.pump();

    expect(find.text('Une émission est disponible'), findsOneWidget);
    expect(find.text('Découvrez le nouvel épisode.'), findsOneWidget);
    expect(find.text('Nouveau contenu'), findsOneWidget);
    expect(find.text('1 non lue'), findsOneWidget);
    expect(
      find.text(
        DateFormat('dd/MM/yyyy  HH:mm').format(notice.createdAt.toLocal()),
      ),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('notification-unread-notice-1')),
      findsOneWidget,
    );
  });
}
