# Architecture

## Arborescence de référence

```text
lib/
  main.dart                  # point d'entree: binding, env, DI, observer, runApp
  main_staging.dart          # variante staging (meme sequence)
  main_production.dart       # variante production
  my_app.dart                # MaterialApp, scopes racine, gates
  config/
    env.dart                 # AppConfig.setup(Environment), baseUrl
    firebase.dart            # optionnel; valeurs via dart-define, jamais en dur
  core/
    injection/
      injection_container.dart
      injection_container.config.dart   # genere par build_runner
    model/
      api/
        api_result.dart      # Success | Failed (ServerError | InternalError)
        api_error.dart       # code/message (@freezed)
        api_state.dart       # etat BLoC generique (@freezed)
        request_handler/
          api_request.dart   # get/post/patch/deleteRequest + timeout
          request_handler.dart # handlerRequestMapToDomain
      error/
        failure.dart         # Failure (domaine) + FailureCode
        exception.dart       # exceptions data jetees
      formz_model/           # inputs de formulaire (Email, Password, Text)
      usercase/usercase.dart # UseCase<Type, Params>, EmptyRequest
    interceptor/auth_interceptor.dart
    storage/auth_token_storage.dart
    session/                 # SessionController + Scope + Switcher
    theme/                   # AppTheme, ThemeController, AppThemeStorage
    app_color/               # palette unique: AppColors + AppPalette
    bloc/simple_bloc_observer.dart
  feature/<feature>/
    data/
      models/<name>_model.dart
      remote_service/<feature>_remote_service.dart
      remote_service/<feature>_remote_service_impl.dart
      local_service/<name>_storage.dart      # optionnel
      repository/<feature>_repository_impl.dart
    domaine/
      entities/<entity>.dart
      repository/<feature>_repository.dart
      usecase/<action>_usecase.dart
    presentation/
      bloc/<feature>_bloc.dart
      bloc/<feature>_event.dart
      bloc/<feature>_state.dart
      page/<feature>_screen.dart
      widget/<name>.dart
test/
  core/...
  feature/<feature>/...
```

## Sens des dépendances

```text
+---------------------------+
|      presentation         |
|  bloc / page / widget     |
+-------------+-------------+
              | appelle
              v
+---------------------------+
|         domaine           |
| entities / repository     |
| (contrat) / usecase       |
|  AUCUN import Flutter     |
+-------------^-------------+
              | implemente / retourne
+-------------+-------------+
|           data            |
| models / remote_service   |
| local_service / repo impl |
+---------------------------+
```

Regles :
- `data` peut importer `domaine`, `core`, `config`; jamais `presentation`.
- `domaine` n'importe que `dartz`, `equatable`, `freezed_annotation`, `core/model/error`,
  `core/model/usercase`. Aucun `package:flutter/*`, aucun `http`.
- `presentation` importe `domaine`, `core`, `flutter_bloc`, `flutter`. Jamais `data`.
- Un modele API ne sort jamais de la couche `data`: le repository expose
  l'entite du domaine (`model.toDomain()`).

## Flux d'un appel

```text
UI (Widget)
  | add(Event)
  v
Bloc -> Usecase.call(params)
           | Either<Failure, Entity>
           v
      Repository (contrat domaine)
           ^
           | implemente par
      RepositoryImpl
           | handlerRequestMapToDomain
           v
      RemoteServiceImpl
           | getRequest/postRequest... (http.Client intercepte)
           v
      Backend
```

## Regles d'organisation

- Un dossier par feature, en `snake_case`; un seul niveau de feature
  (`feature/home/...`, pas de sous-features profondes sans raison).
- Pas de code partage entre deux features dans l'une d'elles : le partage
  remonte dans `core/` (widgets, utils, modeles transverses) ou via un
  `usecase` d'une feature consomme par une autre via `getIt`.
- Pas de fichier orphelin a la racine de `lib/` (ex. `screen_overview.dart`):
  le placer dans `feature/<feature>/presentation/page/`.
- Pas de `state`/`event` melanges a d'autres features.
- `core/` ne depend d'aucune `feature/`.
