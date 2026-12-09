import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_event.freezed.dart';

@freezed
abstract class RegisterEvent with _$RegisterEvent {
  factory RegisterEvent.nameChanged(String value) = RegisterNameChanged;
  factory RegisterEvent.emailChanged(String value) = RegisterEmailChanged;
  factory RegisterEvent.passwordChanged(String value) = RegisterPasswordChanged;
  factory RegisterEvent.phoneChanged(String value) = RegisterPhoneChanged;
  factory RegisterEvent.birthDateChanged(String value) =
      RegisterBirthDateChanged;
  factory RegisterEvent.cityChanged(String value) = RegisterCityChanged;
  factory RegisterEvent.countryChanged(String value) = RegisterCountryChanged;
  factory RegisterEvent.churchIdChanged(String value) = RegisterChurchIdChanged;
  factory RegisterEvent.conversionDateChanged(String value) =
      RegisterConversionDateChanged;
  factory RegisterEvent.submitted() = RegisterSubmitted;
}

@freezed
abstract class LoginEvent with _$LoginEvent {
  factory LoginEvent.emailChanged(String value) = EmailChangedLogin;
  factory LoginEvent.passwordChanged(String value) = PasswordChangedLogin;
  factory LoginEvent.submitted() = SubmittedLogin;
}
