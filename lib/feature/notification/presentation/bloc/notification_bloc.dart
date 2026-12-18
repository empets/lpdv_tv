import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/app_notification.dart';
import 'package:lpdv_tv/feature/notification/domaine/usecase/get_notifications_usecase.dart';
import 'package:lpdv_tv/feature/notification/domaine/usecase/mark_all_notifications_read_usecase.dart';
import 'package:lpdv_tv/feature/notification/domaine/usecase/mark_notification_read_usecase.dart';

sealed class NotificationEvent {
  const NotificationEvent();
}

class NotificationsLoadRequested extends NotificationEvent {
  const NotificationsLoadRequested();
}

class NotificationsNextPageRequested extends NotificationEvent {
  const NotificationsNextPageRequested();
}

class NotificationReadRequested extends NotificationEvent {
  const NotificationReadRequested(this.id);

  final String id;
}

class NotificationsReadAllRequested extends NotificationEvent {
  const NotificationsReadAllRequested();
}

class NotificationFeedbackConsumed extends NotificationEvent {
  const NotificationFeedbackConsumed();
}

class NotificationState extends Equatable {
  const NotificationState({
    this.notifications = const [],
    this.total = 0,
    this.unread = 0,
    this.page = 0,
    this.perPage = 20,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isUpdating = false,
    this.error,
    this.actionError,
  });

  final List<AppNotification> notifications;
  final int total;
  final int unread;
  final int page;
  final int perPage;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isUpdating;
  final String? error;
  final String? actionError;

  bool get hasMore => notifications.length < total;

  NotificationState copyWith({
    List<AppNotification>? notifications,
    int? total,
    int? unread,
    int? page,
    int? perPage,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isUpdating,
    String? error,
    String? actionError,
    bool clearError = false,
    bool clearActionError = false,
  }) => NotificationState(
    notifications: notifications ?? this.notifications,
    total: total ?? this.total,
    unread: unread ?? this.unread,
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
    isLoading: isLoading ?? this.isLoading,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    isUpdating: isUpdating ?? this.isUpdating,
    error: clearError ? null : (error ?? this.error),
    actionError: clearActionError ? null : (actionError ?? this.actionError),
  );

  @override
  List<Object?> get props => [
    notifications,
    total,
    unread,
    page,
    perPage,
    isLoading,
    isLoadingMore,
    isUpdating,
    error,
    actionError,
  ];
}

@injectable
class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc({
    required this.getNotifications,
    required this.markNotificationRead,
    required this.markAllNotificationsRead,
  }) : super(const NotificationState()) {
    on<NotificationsLoadRequested>(_onLoadRequested);
    on<NotificationsNextPageRequested>(_onNextPageRequested);
    on<NotificationReadRequested>(_onReadRequested);
    on<NotificationsReadAllRequested>(_onReadAllRequested);
    on<NotificationFeedbackConsumed>(_onFeedbackConsumed);
  }

  final GetNotificationsUsecase getNotifications;
  final MarkNotificationReadUsecase markNotificationRead;
  final MarkAllNotificationsReadUsecase markAllNotificationsRead;

  Future<void> _onLoadRequested(
    NotificationsLoadRequested event,
    Emitter<NotificationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await getNotifications(
      const GetNotificationsParams(page: 1),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Impossible de charger les notifications.',
        ),
      ),
      (page) => emit(
        state.copyWith(
          notifications: page.notifications,
          total: page.total,
          unread: page.unread,
          page: page.page,
          perPage: page.perPage,
          isLoading: false,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> _onNextPageRequested(
    NotificationsNextPageRequested event,
    Emitter<NotificationState> emit,
  ) async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    emit(state.copyWith(isLoadingMore: true, clearError: true));
    final result = await getNotifications(
      GetNotificationsParams(page: state.page + 1, perPage: state.perPage),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoadingMore: false,
          error: failure.message ?? 'Impossible de charger les notifications.',
        ),
      ),
      (page) => emit(
        state.copyWith(
          notifications: [...state.notifications, ...page.notifications],
          total: page.total,
          unread: page.unread,
          page: page.page,
          perPage: page.perPage,
          isLoadingMore: false,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> _onReadRequested(
    NotificationReadRequested event,
    Emitter<NotificationState> emit,
  ) async {
    final targetIndex = state.notifications.indexWhere(
      (notification) => notification.id == event.id,
    );
    if (targetIndex < 0 ||
        state.notifications[targetIndex].read ||
        state.isUpdating) {
      return;
    }
    emit(state.copyWith(isUpdating: true, clearActionError: true));
    final result = await markNotificationRead(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          isUpdating: false,
          actionError: failure.message ?? 'Impossible de marquer comme lu.',
        ),
      ),
      (read) {
        if (!read) {
          emit(
            state.copyWith(
              isUpdating: false,
              actionError: 'La notification n’a pas pu être marquée comme lue.',
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            notifications: state.notifications
                .map(
                  (notification) => notification.id == event.id
                      ? notification.copyWith(read: true)
                      : notification,
                )
                .toList(growable: false),
            unread: (state.unread - 1).clamp(0, state.unread).toInt(),
            isUpdating: false,
          ),
        );
      },
    );
  }

  Future<void> _onReadAllRequested(
    NotificationsReadAllRequested event,
    Emitter<NotificationState> emit,
  ) async {
    if (state.unread == 0 || state.isUpdating) return;
    emit(state.copyWith(isUpdating: true, clearActionError: true));
    final result = await markAllNotificationsRead(EmptyRequest());
    result.fold(
      (failure) => emit(
        state.copyWith(
          isUpdating: false,
          actionError:
              failure.message ?? 'Impossible de tout marquer comme lu.',
        ),
      ),
      (read) {
        if (!read) {
          emit(
            state.copyWith(
              isUpdating: false,
              actionError:
                  'Les notifications n’ont pas pu être marquées comme lues.',
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            notifications: state.notifications
                .map((notification) => notification.copyWith(read: true))
                .toList(growable: false),
            unread: 0,
            isUpdating: false,
          ),
        );
      },
    );
  }

  void _onFeedbackConsumed(
    NotificationFeedbackConsumed event,
    Emitter<NotificationState> emit,
  ) => emit(state.copyWith(clearActionError: true));
}
