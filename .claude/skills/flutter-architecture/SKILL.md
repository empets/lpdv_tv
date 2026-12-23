---
name: flutter-architecture
description: >
  Use when creating a new Flutter project or migrating/organizing an existing
  Flutter app with clean architecture. Triggers: "initialise un projet Flutter",
  "nouveau projet Flutter", "migre mon projet", "architecture Flutter",
  "structure Domain Data Presentation", "ajoute une feature", "BLoC",
  "injectable/GetIt", "Freezed", "Either/Failure". Generates or aligns
  lib/ layering (data/domaine/presentation), DI, models, network, routing,
  theme, cache, logging and tests following the team conventions.
---

# flutter-architecture

Skill d'architecture Flutter de référence (clean architecture + BLoC + injectable/GetIt + Freezed + dartz `Either` + http/http_interceptor + tests `bloc_test`/`mocktail`).

## Règles non négociables

1. **Aucune clé, URL privée, ni code métier dans les templates** : utiliser
   `String.fromEnvironment('API_BASE_URL')`, des constantes génériques et des
   noms neutres (`Feature`, `Item`). Ne jamais copier une config Firebase réelle.
2. **Une feature = un dossier** `lib/feature/<snake_case>/` avec exactement :
   `data/`, `domaine/`, `presentation/`.
   - `data/`: `models/`, `remote_service/`, `repository/` (+ `local_service/` si cache).
   - `domaine/`: `entities/`, `repository/`, `usecase/`.
   - `presentation/`: `bloc/`, `page/`, `widget/`.
   Toujours écrire **`domaine/`** (jamais `domain/`, jamais `prensentation/`).
3. **Sens des dépendances** : `presentation -> domaine <- data`.
   - `domaine` n'importe ni Flutter, ni `data`, ni `presentation`.
   - `data` implémente les contrats de `domaine` et retourne des entités du domaine,
     jamais un modèle API.
   - `presentation` ne manipule que des entités/usecases du domaine.
4. **DI** : tout service/repo/usecase/bloc est annoté `injectable`
   (`@lazySingleton`, `@LazySingleton(as: X)`, `@injectable`, `@module`).
   Toujours régénérer via `build_runner` après ajout/changement d'annotation.
5. **État** :
   - App-wide (session, thème, connectivité) : `ChangeNotifier` + `Scope`/`ListenableBuilder`.
   - Feature : BLoC avec **event et state dédiés dans des fichiers séparés**
     (`<feature>_event.dart`, `<feature>_state.dart`), `Equatable` ou `@freezed`.
     Pour un flux CRUD simple, `ApiState<T>` Freezed est accepté.
   - Erreurs : `state.error`/`actionError` via `Failure.message`, jamais `toString()`.
6. **Erreurs** : `exception.dart` (data, jetées) séparé de `failure.dart`
   (domaine, retournée). Un repository retourne `Either<Failure, T>` et passe
   par `handlerRequestMapToDomain` — pas de `switch` manuel sur `ApiResult`.
7. **Réseau** : `http` + `http_interceptor` uniquement (pas de `dio`, pas de `get`,
   pas de `go_router`). Headers d'auth posés par `AuthInterceptor` ; les services
   n'écrivent aucun header.
8. **Modèles** : `@freezed` + `json_serializable` (`fromJson`/`toJson`) + méthode
   `toDomain()`. Entités : `@freezed` (ou `Equatable`/classe pure si logique
   métier, ex. parsing de version).
9. **Cas d'usage** : une classe par action, `implements UseCase<Output, Params>`,
   `EmptyRequest` quand il n'y a pas de paramètre. Params = classe simple dédiée.
10. **Tests** : miroir de `lib/` dans `test/`, nommage `*_test.dart`.
    BLoC -> `bloc_test` + repo mocké (`mocktail`) ; service -> `MockClient` de
    `http/testing.dart` ; usecase -> repo mocké ; page -> `testWidgets`.
11. **Logging** : `developer.log` via un `BlocObserver` et un interceptor sanitisé.
    **Jamais** de loggers contenant `Authorization`, tokens, corps sensibles ou
    `curl` complet.
12. **Thème** : une seule palette (`AppColors` + `AppPalette` clair/sombre),
    `ThemeController` (`ChangeNotifier`) persisté en `SharedPreferences`.
13. **Lints** : `very_good_analysis` dans `analysis_options.yaml`, exclure
    `build/**`, `lib/gen/**`, `**/*.freezed.dart`, `**/*.g.dart`,
    `**/*.config.dart`.
14. **Pas de routes nommées obligatoires** : navigation impérative (`Navigator`)
    + gates racine (`SessionSwitcher`, gates de version/feature). `go_router`
    n'est pas utilisé.

Consulter `references/` pour le détail et `templates/` pour les fichiers de base.

## Étape 0 — Inspection et arbitrage

Avant toute écriture :
1. Lire `pubspec.yaml`, `analysis_options.yaml`, `lib/main*.dart`, `lib/`.
2. Relever les patterns contradictoires (nommage `domaine` vs `domain`,
   `ApiState` vs states dédiés, palettes multiples, deps déclarées non utilisées,
   clés en dur, logs de tokens).
3. Si plusieurs patterns se contredisent, **demander à l'utilisateur lequel
   garder** et ne jamais en imposer un silencieusement.
4. Ne jamais réécrire tout un projet existant sans plan validé.

## Initialiser un nouveau projet

1. `flutter create --org com.<org> --project-name <name> <name>`
2. Dépendances (voir `references/di-versions.md` ou pub.dev pour les versions
   courantes) :
   - deps : `flutter_bloc`, `dartz`, `equatable`, `freezed_annotation`,
     `injectable`, `get_it`, `http`, `http_interceptor`, `shared_preferences`,
     `flutter_secure_storage`, `formz`, `very_good_analysis` (dev)
   - dev : `build_runner`, `freezed`, `json_serializable`, `injectable_generator`,
     `bloc_test`, `mocktail`
3. Copier les templates `core/` dans `lib/core/` et `lib/config/`, remplacer
   `<package>` par le nom du package (`snake_case`), compléter `env.dart` avec
   les URLs via `--dart-define` ou valeurs locales.
4. Créer `main.dart` à partir de `templates/main.dart` (binding, env, DI,
   observer, `runApp`).
5. Créer `lib/feature/<first_feature>/` à partir de `templates/feature/`.
6. Créer les tests à partir de `templates/test/`.
7. Lancer la vérification finale (ci-dessous).

## Migrer un projet existant

1. Établir la cartographie (`lib/` -> features, couches, deps réelles utilisées
   vs déclarées).
2. Arbitrer les contradictions avec l'utilisateur (voir Étape 0).
3. Migrer par **tranches verticales** : une feature à la fois, en gardant
   l'application compilable après chaque étape.
   - Extraire entités/usecases ; déplacer les modèles dans `data/models/` avec
     `toDomain()`.
   - Introduire `handlerRequestMapToDomain` dans les repos.
   - Séparer `failure.dart` (domaine) et `exception.dart` (data) ; supprimer les
     doublons (`PlateFormFailure`/`PlatformFailure`, `NetworkException` dans
     `failure.dart`).
   - Uniformiser `domaine/` (renommer `domain/`, `prensentation/`).
   - Remplacer les modèles `fromJson` manuels par Freezed si retenu.
   - Retirer du `pubspec.yaml` les dépendances mortes (dio, get, go_router, etc.)
     uniquement après vérification `grep`.
   - Supprimer les logs de tokens/curl et toute clé en dur (passer par
     `--dart-define`/fichiers ignorés).
4. Ajouter `analysis_options.yaml` et corriger les lints au fil des touches.
5. Ajouter les tests manquants sur les features migrées.
6. Vérification finale à chaque jalon.

## Vérification finale

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

Critères de sortie :
- `build_runner` termine sans erreur (`.freezed.dart`, `.g.dart`, `.config.dart`
  à jour).
- `flutter analyze` : 0 erreur (les warnings doivent être justifiés).
- `flutter test` : 100 % vert.
- Aucune clé/URL privée dans le code ou les logs.

## Références

- `references/architecture.md` — couches, dépendances, arborescence.
- `references/naming.md` — conventions de nommage avec exemples.
- `references/presentation-bloc.md` — BLoC, events/states, pagination, erreurs.
- `references/data-network.md` — http_interceptor, ApiResult, mapping.
- `references/di.md` — injectable/GetIt, module, régénération.
- `references/models-freezed.md` — Freezed, JSON, `toDomain`.
- `references/errors-either.md` — Failure/Exception, Either, codes.
- `references/app-wide-routing-theme-cache.md` — session, thème, cache, routing,
  logging.
- `references/tests.md` — stratégie et exemples de tests.

Templates : `templates/core/`, `templates/feature/`, `templates/test/`,
`templates/main.dart`, `templates/injection_container.dart`,
`templates/analysis_options.yaml`, `templates/pubspec.yaml`.
