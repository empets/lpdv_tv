import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/formz_model/email_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/text_formz.dart';

import '../../data/repository/auth_repository.dart';
import 'authenfication_state.dart';
import 'login_event.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, AuthenficationState> {
  final AuthRepository _repository;

  LoginBloc({AuthRepository? repository})
    : _repository = repository ?? AuthRepository(),
      super(AuthenficationState.initial()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
  }

  AuthenficationState _validated(AuthenficationState form) {
    return form.copyWith(isValide: form.email.isValid && form.password.isValid);
  }

  void _onEmailChanged(
    LoginEmailChanged event,
    Emitter<AuthenficationState> emit,
  ) {
    emit(
      _validated(
        state.copyWith(email: EmailFormz.dirty(event.value), errorMessage: ''),
      ),
    );
  }

  void _onPasswordChanged(
    LoginPasswordChanged event,
    Emitter<AuthenficationState> emit,
  ) {
    emit(
      _validated(
        state.copyWith(
          password: TextFormz.dirty(event.value),
          errorMessage: '',
        ),
      ),
    );
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<AuthenficationState> emit,
  ) async {
    final current = _validated(
      state.copyWith(
        email: EmailFormz.dirty(state.email.value),
        password: TextFormz.dirty(state.password.value),
      ),
    );
    if (!current.isValide) {
      emit(current);
      return;
    }

    emit(
      current.copyWith(
        status: FormzSubmissionStatus.inProgress,
        errorMessage: '',
      ),
    );

    try {
      final accessToken = await _repository.login(
        email: current.email.value,
        password: current.password.value,
      );

      emit(
        accessToken == null
            ? current.copyWith(
                status: FormzSubmissionStatus.failure,
                errorMessage: 'Identifiants invalides',
              )
            : current.copyWith(status: FormzSubmissionStatus.success),
      );
    } catch (_) {
      emit(
        current.copyWith(
          status: FormzSubmissionStatus.failure,
          errorMessage: 'Connexion impossible. Vérifiez votre réseau.',
        ),
      );
    }
  }
}
