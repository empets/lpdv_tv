import 'package:formz/formz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lpdv_tv/core/model/formz_model/contact_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/email_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/password_text_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/text_formz.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';

part 'register_state.freezed.dart';

@freezed
abstract class RegisterState with _$RegisterState {
  factory RegisterState({
    required TextFormz name,
    required EmailFormz email,
    required PasswordTextFormz password,
    required ContactFormz phone,
    required TextFormz birthDate,
    required TextFormz city,
    required TextFormz country,
    required TextFormz churchId,
    required TextFormz conversionDate,
    AuthRegisterRespons? authRegisterRespons,
    required FormzSubmissionStatus status,
    required String errorMessage,
    required bool isValide,
  }) = _RegisterState;

  factory RegisterState.initial() => RegisterState(
    name: TextFormz.pure(),
    email: EmailFormz.pure(),
    password: PasswordTextFormz.pure(),
    phone: ContactFormz.pure(),
    birthDate: TextFormz.pure(),
    city: TextFormz.pure(),
    country: TextFormz.pure(),
    churchId: TextFormz.pure(),
    conversionDate: TextFormz.pure(),
    authRegisterRespons: null,
    status: FormzSubmissionStatus.initial,
    errorMessage: '',
    isValide: false,
  );
}

@freezed
abstract class LoginState with _$LoginState {
  factory LoginState({
    required EmailFormz email,
    required PasswordTextFormz password,
    AuthLoginRespons? authLoginRespons,
    required FormzSubmissionStatus status,
    required String errorMessage,
    required bool isValide,
  }) = _SLoginState;

  factory LoginState.initial() => LoginState(
    email: EmailFormz.pure(),
    password: PasswordTextFormz.pure(),
    authLoginRespons: null,
    status: FormzSubmissionStatus.initial,
    errorMessage: '',
    isValide: false,
  );
}
