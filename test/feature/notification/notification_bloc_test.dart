import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/app_notification.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/notification_page.dart';
import 'package:lpdv_tv/feature/notification/domaine/repository/notification_repository.dart';
import 'package:lpdv_tv/feature/notification/domaine/usecase/get_notifications_usecase.dart';
import 'package:lpdv_tv/feature/notification/domaine/usecase/mark_all_notifications_read_usecase.dart';
import 'package:lpdv_tv/feature/notification/domaine/usecase/mark_notification_read_usecase.dart';
import 'package:lpdv_tv/feature/notification/presentation/bloc/notification_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotificationRepository extends Mock
    implements NotificationRepository {}

final _notification = AppNotification(
  id: 'notice-1',
  type: 'new-content',
  title: 'Nouveau contenu',
  message: 'Un message est disponible.',
  read: false,
  createdAt: DateTime.utc(2026, 12, 17),
);
final _page = NotificationPage(
  notifications: [_notification],
  total: 1,
  unread: 1,
  page: 1,
  perPage: 20,
);

void main() {
  late _MockNotificationRepository repository;

  setUp(() => repository = _MockNotificationRepository());

  NotificationBloc createBloc() => NotificationBloc(
    getNotifications: GetNotificationsUsecase(repository),
    markNotificationRead: MarkNotificationReadUsecase(repository),
    markAllNotificationsRead: MarkAllNotificationsReadUsecase(repository),
  );

  blocTest<NotificationBloc, NotificationState>(
    'loads notifications and pagination metadata',
    build: () {
      when(
        () => repository.getNotifications(page: 1, perPage: 20),
      ).thenAnswer((_) async => Right(_page));
      return createBloc();
    },
    act: (bloc) => bloc.add(const NotificationsLoadRequested()),
    expect: () => [
      isA<NotificationState>().having(
        (state) => state.isLoading,
        'loading',
        true,
      ),
      isA<NotificationState>()
          .having(
            (state) => state.notifications.single.title,
            'title',
            'Nouveau contenu',
          )
          .having((state) => state.unread, 'unread', 1)
          .having((state) => state.hasMore, 'has more', false),
    ],
  );

  blocTest<NotificationBloc, NotificationState>(
    'marks one notification read and decrements unread count',
    build: () {
      when(
        () => repository.markAsRead('notice-1'),
      ).thenAnswer((_) async => const Right(true));
      return createBloc();
    },
    seed: () => NotificationState(
      notifications: [_notification],
      total: 1,
      unread: 1,
      page: 1,
    ),
    act: (bloc) => bloc.add(const NotificationReadRequested('notice-1')),
    expect: () => [
      isA<NotificationState>().having(
        (state) => state.isUpdating,
        'updating',
        true,
      ),
      isA<NotificationState>()
          .having((state) => state.notifications.single.read, 'read', true)
          .having((state) => state.unread, 'unread', 0)
          .having((state) => state.isUpdating, 'updating', false),
    ],
  );

  blocTest<NotificationBloc, NotificationState>(
    'reports a load failure without hiding existing notifications',
    build: () {
      when(() => repository.getNotifications(page: 1, perPage: 20)).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau indisponible')),
      );
      return createBloc();
    },
    seed: () => NotificationState(
      notifications: [_notification],
      total: 1,
      unread: 1,
      page: 1,
    ),
    act: (bloc) => bloc.add(const NotificationsLoadRequested()),
    expect: () => [
      isA<NotificationState>().having(
        (state) => state.isLoading,
        'loading',
        true,
      ),
      isA<NotificationState>()
          .having(
            (state) => state.notifications.length,
            'notification count',
            1,
          )
          .having((state) => state.error, 'error', 'Réseau indisponible'),
    ],
  );

  blocTest<NotificationBloc, NotificationState>(
    'appends the next page and keeps unread count from metadata',
    build: () {
      when(() => repository.getNotifications(page: 2, perPage: 20)).thenAnswer(
        (_) async => Right(
          NotificationPage(
            notifications: [_notification.copyWith(read: true)],
            total: 2,
            unread: 0,
            page: 2,
            perPage: 20,
          ),
        ),
      );
      return createBloc();
    },
    seed: () => NotificationState(
      notifications: [_notification],
      total: 2,
      unread: 1,
      page: 1,
    ),
    act: (bloc) => bloc.add(const NotificationsNextPageRequested()),
    expect: () => [
      isA<NotificationState>().having(
        (state) => state.isLoadingMore,
        'loading more',
        true,
      ),
      isA<NotificationState>()
          .having(
            (state) => state.notifications.length,
            'notification count',
            2,
          )
          .having((state) => state.page, 'page', 2)
          .having((state) => state.unread, 'unread', 0)
          .having((state) => state.hasMore, 'has more', false),
    ],
  );

  blocTest<NotificationBloc, NotificationState>(
    'marks every notification read after a successful mark-all request',
    build: () {
      when(
        () => repository.markAllAsRead(),
      ).thenAnswer((_) async => const Right(true));
      return createBloc();
    },
    seed: () => NotificationState(
      notifications: [_notification],
      total: 1,
      unread: 1,
      page: 1,
    ),
    act: (bloc) => bloc.add(const NotificationsReadAllRequested()),
    expect: () => [
      isA<NotificationState>().having(
        (state) => state.isUpdating,
        'updating',
        true,
      ),
      isA<NotificationState>()
          .having((state) => state.notifications.single.read, 'read', true)
          .having((state) => state.unread, 'unread', 0),
    ],
  );

  blocTest<NotificationBloc, NotificationState>(
    'keeps unread notifications and reports a mark-all failure',
    build: () {
      when(() => repository.markAllAsRead()).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau indisponible')),
      );
      return createBloc();
    },
    seed: () => NotificationState(
      notifications: [_notification],
      total: 1,
      unread: 1,
      page: 1,
    ),
    act: (bloc) => bloc.add(const NotificationsReadAllRequested()),
    expect: () => [
      isA<NotificationState>().having(
        (state) => state.isUpdating,
        'updating',
        true,
      ),
      isA<NotificationState>()
          .having((state) => state.notifications.single.read, 'read', false)
          .having((state) => state.unread, 'unread', 1)
          .having(
            (state) => state.actionError,
            'action error',
            'Réseau indisponible',
          ),
    ],
  );
}
