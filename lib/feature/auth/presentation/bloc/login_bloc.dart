import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/core/model/formz_model/email_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/password_text_formz.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_login_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/event/register_event.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/state/register_state.dart';

@injectable
class AuthenLoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthenLoginUsecase _repository;

  AuthenLoginBloc({required AuthenLoginUsecase repository})
    : _repository = repository,
      super(LoginState.initial()) {
    on<EmailChangedLogin>(_onEmailChanged);
    on<PasswordChangedLogin>(_onPasswordChanged);
    on<SubmittedLogin>(_onSubmitted);
  }

  LoginState _validated(LoginState form) {
    return form.copyWith(isValide: form.email.isValid && form.password.isValid);
  }

  void _onEmailChanged(EmailChangedLogin event, Emitter<LoginState> emit) {
    emit(
      _validated(
        state.copyWith(email: EmailFormz.dirty(event.value), errorMessage: ''),
      ),
    );
  }

  void _onPasswordChanged(
    PasswordChangedLogin event,
    Emitter<LoginState> emit,
  ) {
    emit(
      _validated(
        state.copyWith(
          password: PasswordTextFormz.dirty(event.value),
          errorMessage: '',
        ),
      ),
    );
  }

  Future<void> _onSubmitted(
    SubmittedLogin event,
    Emitter<LoginState> emit,
  ) async {
    final current = _validated(
      state.copyWith(
        email: EmailFormz.dirty(state.email.value),
        password: PasswordTextFormz.dirty(state.password.value),
      ),
    );
    if (!current.isValide) {
      emit(current);
      return;
    }

    emit(current.copyWith(status: FormzSubmissionStatus.inProgress));

    final result = await _repository.call(
      RequestAuthLogin(
        email: current.email.value,
        password: current.password.value,
      ),
    );

    result.fold(
      (failure) {
        log("message -------------->> ${failure.message.getOrEmpty()}");
        emit(
          current.copyWith(
            status: FormzSubmissionStatus.failure,
            errorMessage: failure.message.getOrEmpty(),
          ),
        );
      },
      (success) => emit(
        current.copyWith(
          status: FormzSubmissionStatus.success,
          authLoginRespons: success,
        ),
      ),
    );
  }
}
