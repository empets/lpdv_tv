import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/core/model/formz_model/contact_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/email_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/password_text_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/text_formz.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_usecase.dart';

import 'register_event.dart';
import 'register_state.dart';

@injectable
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthenUsecase _repository;

  RegisterBloc({required AuthenUsecase repository})
    : _repository = repository,
      super(RegisterState.initial()) {
    on<RegisterNameChanged>(_onNameChanged);
    on<RegisterEmailChanged>(_onEmailChanged);
    on<RegisterPasswordChanged>(_onPasswordChanged);
    on<RegisterPhoneChanged>(_onPhoneChanged);
    on<RegisterBirthDateChanged>(_onBirthDateChanged);
    on<RegisterCityChanged>(_onCityChanged);
    on<RegisterCountryChanged>(_onCountryChanged);
    on<RegisterChurchIdChanged>(_onChurchIdChanged);
    on<RegisterConversionDateChanged>(_onConversionDateChanged);
    on<RegisterSubmitted>(_onSubmitted);
  }

  /// Seuls nom, email et mot de passe bloquent la soumission.
  /// Les autres champs (téléphone, ville, église…) restent facultatifs.
  bool _validate({
    TextFormz? name,
    EmailFormz? email,
    PasswordTextFormz? password,
  }) => Formz.validate([
    name ?? state.name,
    email ?? state.email,
    password ?? state.password,
  ]);

  void _onNameChanged(RegisterNameChanged event, Emitter<RegisterState> emit) {
    final input = TextFormz.dirty(event.value);
    emit(
      state.copyWith(
        name: input,
        errorMessage: '',
        isValide: _validate(name: input),
      ),
    );
  }

  void _onEmailChanged(
    RegisterEmailChanged event,
    Emitter<RegisterState> emit,
  ) {
    final input = EmailFormz.dirty(event.value);
    emit(
      state.copyWith(
        email: input,
        errorMessage: '',
        isValide: _validate(email: input),
      ),
    );
  }

  void _onPasswordChanged(
    RegisterPasswordChanged event,
    Emitter<RegisterState> emit,
  ) {
    final input = PasswordTextFormz.dirty(event.value);
    emit(
      state.copyWith(
        password: input,
        errorMessage: '',
        isValide: _validate(password: input),
      ),
    );
  }

  void _onPhoneChanged(
    RegisterPhoneChanged event,
    Emitter<RegisterState> emit,
  ) {
    emit(
      state.copyWith(phone: ContactFormz.dirty(event.value), errorMessage: ''),
    );
  }

  void _onBirthDateChanged(
    RegisterBirthDateChanged event,
    Emitter<RegisterState> emit,
  ) {
    emit(
      state.copyWith(birthDate: TextFormz.dirty(event.value), errorMessage: ''),
    );
  }

  void _onCityChanged(RegisterCityChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(city: TextFormz.dirty(event.value), errorMessage: ''));
  }

  void _onCountryChanged(
    RegisterCountryChanged event,
    Emitter<RegisterState> emit,
  ) {
    emit(
      state.copyWith(country: TextFormz.dirty(event.value), errorMessage: ''),
    );
  }

  void _onChurchIdChanged(
    RegisterChurchIdChanged event,
    Emitter<RegisterState> emit,
  ) {
    emit(
      state.copyWith(churchId: TextFormz.dirty(event.value), errorMessage: ''),
    );
  }

  void _onConversionDateChanged(
    RegisterConversionDateChanged event,
    Emitter<RegisterState> emit,
  ) {
    emit(
      state.copyWith(
        conversionDate: TextFormz.dirty(event.value),
        errorMessage: '',
      ),
    );
  }

  /// Valeur texte ou `null` : l'API omet les champs facultatifs vides.
  String? _optional(String value) => value.trim().isEmpty ? null : value.trim();

  Future<void> _onSubmitted(
    RegisterSubmitted event,
    Emitter<RegisterState> emit,
  ) async {
    final current = state.copyWith(isValide: _validate());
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
      final result = await _repository.call(
        RequestAuthRegister(
          name: current.name.value,
          email: current.email.value.trim(),
          password: current.password.value,
          phone: _optional(current.phone.value) ?? '',
          birthDate: _optional(current.birthDate.value) ?? '',
          city: _optional(current.city.value) ?? '',
          country: _optional(current.country.value) ?? '',
          churchId: _optional(current.churchId.value) ?? '',
          conversionDate: _optional(current.conversionDate.value) ?? '',
        ),
      );

      result.fold(
        (failure) => emit(
          current.copyWith(
            status: FormzSubmissionStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (success) =>
            emit(current.copyWith(status: FormzSubmissionStatus.success)),
      );
    } catch (_) {
      emit(
        current.copyWith(
          status: FormzSubmissionStatus.failure,
          errorMessage: 'Inscription impossible. Vérifiez votre réseau.',
        ),
      );
    }
  }
}
