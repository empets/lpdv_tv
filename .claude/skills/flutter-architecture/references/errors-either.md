# Erreurs, Either et Failure

## Separation stricte

- **data** leve des `Exception` (`core/model/error/exception.dart`).
- **domaine** retourne des `Failure` (`core/model/error/failure.dart`) via
  `Either<Failure, T>` (`dartz`).
- La **presentation** lit `failure.message` (ou un code localisable) et
  affiche un texte; elle n'utilise jamais `exception.toString()`.

## Exception (data)

```dart
class ServerException implements Exception {}
class NetWorkException implements Exception {}
class NotFoundException implements Exception {}
class InternalException implements Exception {
  InternalException({this.message = 'Une erreur serveur est survenue', this.statusCode = 0});
  final String message;
  final int statusCode;
  @override
  String toString() => message;
}
class CacheException implements Exception {}
```

Pas d'exception definie dans `failure.dart`. Pas de doublon
`NetworkException`/`NetWorkException` : une seule classe.

## Failure (domaine)

```dart
abstract final class FailureCode {
  static const errorServeur = 'errorServeur';
  static const errorTimeOut = 'errorTimeOut';
  static const errorInternetFailed = 'errorInternetFailed';
  static const errorClientException = 'errorClientException';
  static const apiErrorUnknown = 'apiErrorUnknown';
  static const errorUnauthorized = 'errorUnauthorized';
}

abstract class Failure extends Equatable {
  const Failure({this.code, this.message});
  final String? code;
  final String? message;

  @override
  List<Object> get props => [code ?? '', message ?? ''];
}
```

Sous-classes minimales : `ServerFailure`, `NetworkFailure`,
`NotFoundFailure`, `CacheFailure`, `UnauthorizedFailure`,
`InvalidFormatFailure`, `InternalFailure`, `UnknownFailure`.
- Pas de doublon orthographique (`PlateFormFailure` interdit;
  `PlatformFailure` seul).
- Un `Failure` doit avoir un `message` affichable ou un `code` stable.
- Les codes stables servent a la localisation cote presentation
  (`failure_l10n.dart` ou extension `localizedMessage(context)`); ne pas mettre
  de texte construit avec `BuildContext` dans `data`.

## Traduction ApiResult -> Either

`handlerRequestMapToDomain` (`core/model/api/request_handler/request_handler.dart`) :

| Situation | Failure |
|---|---|
| `Success` | `Right(mapping(data))` (option `onSaveSuccess`) |
| `Failed` (`ServerError`/`InternalError`) | `Left(ServerFailure(message, code))` |
| `TimeoutException` | `Left(NetworkFailure(code: errorTimeOut))` |
| `http.ClientException` | `Left(NetworkFailure(code: errorClientException))` |
| `InternalException` | `Left(ServerFailure(message: error.message, code: '${statusCode}'))` |
| `NetWorkException` | `Left(NetworkFailure(code: errorInternetFailed))` |
| `NotFoundException` | `Left(NotFoundFailure(code: errorServeur))` |
| autre | `Left(InternalFailure(message: error.toString()))` |

- Le message backend prime pour `InternalException`.
- Un repository ne doit pas re-mapper `ApiResult` a la main; utiliser ce
  handler (et l'etendre dans `core` si un cas manque).
- Dans les BLoC : `result.fold((failure) => emitError(failure.message), (data) => emitSuccess(data))`.
- Ne pas avaler silencieusement une `Failure` sauf decision metier explicite
  (ex. verification de version fail-open), commentee dans le code.

## Codes HTTP

- 2xx -> `Success` (ou extraction via `ApiResult.fromResponse`).
- 400/402/403 -> `InternalException(message backend, statusCode)`.
- 401 -> traite par `AuthInterceptor` (refresh + replay); hors auth, remonte.
- 404 -> `NotFoundException`.
- 5xx -> `InternalException(message: body['error'] ?? defaut)`.
- Timeout -> `NetWorkException` puis `NetworkFailure(errorTimeOut).
