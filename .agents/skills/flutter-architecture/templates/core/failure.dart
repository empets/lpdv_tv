/// Codes stables des messages d'erreur generiques.
///
/// La couche data ne peut pas resoudre de texte localise (pas de BuildContext):
/// elle pose un code, et la couche presentation choisit le message affiche.
abstract final class FailureCode {
  static const errorServeur = 'errorServeur';
  static const errorTimeOut = 'errorTimeOut';
  static const errorInternetFailed = 'errorInternetFailed';
  static const errorClientException = 'errorClientException';
  static const apiErrorUnknown = 'apiErrorUnknown';
  static const errorUnauthorized = 'errorUnauthorized';
}

abstract class Failure {
  const Failure({this.code, this.message});

  final String? code;
  final String? message;
}

class ServerFailure extends Failure {
  const ServerFailure({super.code = '', super.message = ''});
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.code = '', super.message = ''});
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({super.code = '', super.message = ''});
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache indisponible'])
    : super(message: message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({String message = 'Session expiree'})
    : super(message: message);
}

class InvalidFormatFailure extends Failure {
  const InvalidFormatFailure({super.code = '', super.message = ''});
}

class InternalFailure extends Failure {
  const InternalFailure({super.message = ''});
}

class UnknownFailure extends Failure {
  const UnknownFailure([String message = 'Une erreur inconnue est survenue'])
    : super(message: message);
}
