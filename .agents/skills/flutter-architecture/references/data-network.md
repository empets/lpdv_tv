# Data & reseau

## Stack

- `http` (`package:http/http.dart`) + `http_interceptor` pour le client partage.
- Pas de `dio`, pas de `get`. Les headers communs sont poses par
  `AuthInterceptor`.
- `ApiResult<T>` represente la reponse brute d'un service; le repository le
  convertit en `Either<Failure, Entity>` via `handlerRequestMapToDomain`.

## Client HTTP et intercepteur

`InjectableModule` expose un `http.Client` unique :

```dart
@lazySingleton
http.Client get httpClient =>
    InterceptedClient.build(interceptors: [getIt<AuthInterceptor>()]);
```

`AuthInterceptor` (`InterceptorContract`) :
- ajoute `Content-Type: application/json` et `Accept: application/json` ;
- lit le token via `AuthTokenStorage` et ajoute `Authorization: Bearer <token>` ;
- sur `401` hors endpoints d'auth (`/auth/login`, `/auth/register`, `/auth/logout`),
  tente un refresh et rejoue la requete une fois ; en echec, vide le stockage
  et laisse remonter l'erreur.
- **Aucun log de header/token/corps complet** : au plus methode + URL + code HTTP.

Les services distants ne declarent **aucun header** (sauf cas exceptionnel
justifie dans le service).

## Fonctions de requete

`core/model/api/request_handler/api_request.dart` expose :
- `getRequest<T>({client, baseUrl, endpoint, fromJson, headers, timeout, isPosRequest})`
- `postRequest<T>(... body ...)`
- `patchRequest<T>(... body ...)`
- `deleteRequest<T>(... body optionnel ...)`

Chaque appel :
- construit `Uri.parse('$baseUrl/$endpoint')` ;
- applique un timeout (`defaultRequestTimeout = Duration(seconds: 30)`) ;
- 2xx -> `Success(fromJson(extrait))` via `ApiResult.fromResponse` ;
- 4xx/5xx -> leve une exception (`NotFoundException`, `InternalException`,
  `NetWorkException` sur timeout) que `handlerRequestMapToDomain` convertit en
  `Failure`.

`baseUrl` vient de `AppConfig.baseUrl` (`config/env.dart`), configure par
`AppConfig.setup(Environment.xxx)` dans `main_*.dart`.

## ApiResult

```dart
sealed class ApiResult<T> {}
class Success<T> extends ApiResult<T> { final T data; }
class Failed<T> extends ApiResult<T> { final ApiError errors; }
class ServerError<T> extends Failed<T> {}
class InternalError<T> extends Failed<T> {}
```

Enveloppes backend supportees par le template : liste JSON directe, `{data: ...}`,
`{item: ...}`, `{error: ..., status: ...}`. Adapter l'extraction dans un seul
endroit (core), pas dans chaque service.

`ApiResult<PageModel>` pour les reponses paginees `{ data: [...], meta: {total,
page, perPage, ...} }`.

## RemoteService

Contrat dans `data/remote_service/<feature>_remote_service.dart` :

```dart
abstract class ItemsRemoteService {
  Future<ApiResult<List<ItemModel>>> getItems({required int page, required int perPage});
}
```

Implementation annotee `@LazySingleton(as: ItemsRemoteService)`, injecte
`http.Client` par constructeur, appelle les fonctions de requete :

```dart
@LazySingleton(as: ItemsRemoteService)
class ItemsRemoteServiceImpl implements ItemsRemoteService {
  ItemsRemoteServiceImpl(this.httpClient);
  final http.Client httpClient;

  @override
  Future<ApiResult<List<ItemModel>>> getItems({
    required int page,
    required int perPage,
  }) => getRequest<List<ItemModel>>(
    client: httpClient,
    baseUrl: AppConfig.baseUrl,
    endpoint: 'items?page=$page&perPage=$perPage',
    fromJson: (json) => (json as List)
        .map((e) => ItemModel.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    isPosRequest: false,
  );
}
```

Regles :
- Unitre l'encodage des query params (`Uri.encodeQueryComponent` ou `Uri`
  avec `queryParameters`) et des segments de chemin (`Uri.encodeComponent`).
- Pas de logique metier dans le service : uniquement HTTP + parsing.
- Pour les sources locales (Firebase, SharedPreferences), meme contrat
  `ApiResult`/`Either` ou un `LocalService` dedie.

## Repository

Contrat dans `domaine/repository/<feature>_repository.dart` : retourne des
entites du domaine et `Either<Failure, T>`.

Implementation `@LazySingleton(as: ItemsRepository)` :

```dart
@LazySingleton(as: ItemsRepository)
class ItemsRepositoryImpl implements ItemsRepository {
  ItemsRepositoryImpl(this._remoteService);
  final ItemsRemoteService _remoteService;

  @override
  Future<Either<Failure, List<Item>>> getItems({
    required int page,
    required int perPage,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getItems(page: page, perPage: perPage),
    mapping: (models) => models.map((m) => m.toDomain()).toList(growable: false),
  );
}
```

Interdit : `switch (result) { case Success(...) ... case ServerError(...) }`
dans un repository (duplication de la gestion d'erreurs). Toujours passer par
`handlerRequestMapToDomain`, qui gere : timeout -> `NetworkFailure`,
`http.ClientException` -> `NetworkFailure`, `InternalException` ->
`ServerFailure`, `NotFoundException` -> `NotFoundFailure`, `NetWorkException`
-> `NetworkFailure`, inattendu -> `InternalFailure`.

## Cache local

- `SharedPreferences` : preferences utilisateur, drapeaux, dernier element vu.
  Toujours envelopper dans un `LocalService`/`Storage` annoté `@lazySingleton`
  qui catch les erreurs et retourne une valeur par defaut (fail-open).
- `FlutterSecureStorage` : tokens uniquement (`AuthTokenStorage`).
- Ne pas appeler `SharedPreferences.getInstance()` directement dans un widget
  ou un bloc; passer par le storage dedie.
