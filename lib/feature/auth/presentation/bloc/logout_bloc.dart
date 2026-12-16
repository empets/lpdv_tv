import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_logout_usecase.dart';

sealed class LogoutEvent {
  const LogoutEvent();
}

class LogoutRequested extends LogoutEvent {
  const LogoutRequested();
}

class LogoutFeedbackConsumed extends LogoutEvent {
  const LogoutFeedbackConsumed();
}

class LogoutState extends Equatable {
  const LogoutState({
    this.isLoggingOut = false,
    this.error,
    this.loggedOut = false,
  });

  final bool isLoggingOut;
  final String? error;
  final bool loggedOut;

  LogoutState copyWith({
    bool? isLoggingOut,
    String? error,
    bool clearError = false,
    bool? loggedOut,
  }) {
    return LogoutState(
      isLoggingOut: isLoggingOut ?? this.isLoggingOut,
      error: clearError ? null : (error ?? this.error),
      loggedOut: loggedOut ?? this.loggedOut,
    );
  }

  @override
  List<Object?> get props => [isLoggingOut, error, loggedOut];
}

@injectable
class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  LogoutBloc({required this.logoutUsecase}) : super(const LogoutState()) {
    on<LogoutRequested>(_onRequested);
    on<LogoutFeedbackConsumed>(_onFeedbackConsumed);
  }

  final AuthenLogoutUsecase logoutUsecase;

  Future<void> _onRequested(
    LogoutRequested event,
    Emitter<LogoutState> emit,
  ) async {
    if (state.isLoggingOut) return;
    emit(
      state.copyWith(isLoggingOut: true, clearError: true, loggedOut: false),
    );
    final result = await logoutUsecase.call(null);
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoggingOut: false,
          error: failure.message ?? 'Impossible de se déconnecter.',
        ),
      ),
      (_) => emit(state.copyWith(isLoggingOut: false, loggedOut: true)),
    );
  }

  void _onFeedbackConsumed(
    LogoutFeedbackConsumed event,
    Emitter<LogoutState> emit,
  ) {
    emit(state.copyWith(loggedOut: false, clearError: true));
  }
}
