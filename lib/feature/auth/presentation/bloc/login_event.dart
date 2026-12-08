/// Événements du formulaire de connexion.
sealed class LoginEvent {
  const LoginEvent();
}

final class LoginEmailChanged extends LoginEvent {
  const LoginEmailChanged(this.value);

  final String value;
}

final class LoginPasswordChanged extends LoginEvent {
  const LoginPasswordChanged(this.value);

  final String value;
}

final class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}
