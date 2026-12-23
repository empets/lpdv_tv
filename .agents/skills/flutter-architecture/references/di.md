# Injection de dependances — injectable + GetIt

## Fichiers

- `lib/core/injection/injection_container.dart` : `getIt`, module
  d'infrastructure, `configureDependencies()`.
- `lib/core/injection/injection_container.config.dart` : **genere**, ne jamais
  editer a la main.

```dart
final GetIt getIt = GetIt.instance;

@module
abstract class InjectableModule {
  @lazySingleton
  http.Client get httpClient =>
      InterceptedClient.build(interceptors: [getIt<AuthInterceptor>()]);

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}

@InjectableInit(initializerName: 'init', preferRelativeImports: true)
Future<void> configureDependencies() async {
  await getIt.init();
}
```

## Annotations

| Cible | Annotation |
|---|---|
| RemoteService impl | `@LazySingleton(as: XRemoteService)` |
| Repository impl | `@LazySingleton(as: XRepository)` |
| Usecase | `@lazySingleton` |
| Storage / controller de service | `@lazySingleton` |
| BLoC | `@injectable` |
| Module infra | `@module` + `@lazySingleton`/`@preResolve` |

- Injecter par constructeur : `FeatureRepositoryImpl(this._remoteService);`.
- Ne jamais appeler `getIt<T>()` a l'interieur d'un usecase/repository/bloc
  (sauf point d'entree `my_app.dart` pour les blocs racine). Les dependances
  arrivent par constructeur, ce qui les rend mockables.
- Pour un objet a parametre d'execution, preferer une factory
  `@injectable` / `GetIt` `registerFactory` plutot qu'un singleton mutable.

## Regeneration

```bash
dart run build_runner build --delete-conflicting-outputs
# ou cible :
dart run build_runner build --build-filter="lib/core/injection/*"
```

- Tout ajout/suppression d'annotation ou de constructeur injecte impose une
  regeneration avant `flutter analyze`/`flutter test`.
- En mode watch : `dart run build_runner watch --delete-conflicting-outputs`.
- Si conflit de fichier genere : `--delete-conflicting-outputs` puis relancer.
- Ne jamais commiter un `.config.dart` obsolete : le CI doit lancer
  `build_runner` avant analyse.

## Tests

- Pas de `configureDependencies()` dans les tests unitaires : construire les
  objets manuellement (repo mocke -> usecase -> bloc).
- Pour un test necessitant le graphe : enregistrer des mocks avec
  `getIt.registerLazySingleton<X>(() => mock)` et `await getIt.reset()` en
  `tearDown`.
- Ne pas modifier `configureDependenciesTest()` a vide; utiliser `setUp`
  explicite par fichier.

## Erreurs frequentes

- Oubli de `@LazySingleton(as: ...)` sur une impl -> `getIt<XRemoteService>()`
  leve `Object/factory with type ... is not registered`.
- Deux implementations enregistrees pour le meme contrat -> conflit; garder
  une seule annotation.
- `@preResolve` sur un getter synchrone -> erreur de generation; `@preResolve`
  exige un `Future`.
- Import circulaire dans le module (httpClient -> AuthInterceptor -> storage) :
  garder `AuthInterceptor` sans dependance vers des services/repositories.
