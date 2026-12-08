import 'package:formz/formz.dart';
import 'package:lpdv_tv/core/model/formz_model/email_formz.dart';
import 'package:lpdv_tv/core/model/formz_model/text_formz.dart';

/// État du formulaire de connexion.
class AuthenficationState {
  const AuthenficationState({
    required this.password,
    required this.email,
    required this.status,
    required this.errorMessage,
    required this.isValide,
  });

  factory AuthenficationState.initial() => const AuthenficationState(
    password: TextFormz.pure(),
    email: EmailFormz.pure(),
    status: FormzSubmissionStatus.initial,
    errorMessage: '',
    isValide: false,
  );

  final TextFormz password;
  final EmailFormz email;
  final FormzSubmissionStatus status;
  final String errorMessage;
  final bool isValide;

  AuthenficationState copyWith({
    TextFormz? password,
    EmailFormz? email,
    FormzSubmissionStatus? status,
    String? errorMessage,
    bool? isValide,
  }) {
    return AuthenficationState(
      password: password ?? this.password,
      email: email ?? this.email,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isValide: isValide ?? this.isValide,
    );
  }
}
