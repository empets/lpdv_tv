# Tasks

## 1. Version installée et comparaison

- [x] 1.1 Ajouter `package_info_plus` en dépendance directe dans `pubspec.yaml` et vérifier que `flutter pub get` réussit sans nouvelle résolution de paquet.
- [x] 1.2 Créer la valeur `AppVersion` (parsing `majeur.mineur.révision`, préfixe `v` toléré, chaîne invalide rejetée, comparaison numérique) dans `lib/feature/app_version/domaine/entities/app_version.dart` ; vérifier avec `test/feature/app_version/domaine/app_version_test.dart` (tous les cas de comparaison de la spec, chaînes invalides) et `flutter test test/feature/app_version/`.
- [x] 1.3 Créer la source `AppVersionInfo` (`@lazySingleton`, lit `PackageInfo.fromPlatform()`, injectable pour les tests) dans `lib/feature/app_version/data/app_version_info.dart` ; vérifier que `flutter analyze` passe sur le fichier.

## 2. Source distante (Realtime Database)

- [x] 2.1 Créer `AppVersionRemoteService` + `AppVersionRemoteServiceImpl` (`@LazySingleton(as: ...)`, lit le nœud `config/appVersion`, retourne la version minimale ou `null` si absente) dans `lib/feature/app_version/data/remote_service/` ; vérifier avec `test/feature/app_version/data/app_version_remote_service_test.dart` (base de données mockée : nœud absent, objet avec `minimumVersion`, valeur vide ou illisible, erreur de lecture) et `flutter test test/feature/app_version/`.

## 3. Domaine et repository

- [x] 3.1 Créer l'interface `AppVersionRepository` (`getMinimumVersion() → Either<Failure, AppVersion?>`) dans `lib/feature/app_version/domaine/repository/app_version_repository.dart` ; vérifier que `flutter analyze` passe.
- [x] 3.2 Créer `AppVersionRepositoryImpl` (`@LazySingleton(as: AppVersionRepository)`, délègue au remote service, mappe les erreurs en `Failure`) dans `lib/feature/app_version/data/repository/app_version_repository_impl.dart` ; vérifier avec `test/feature/app_version/data/app_version_repository_test.dart` (version présente → `Right`, absente → `Right(null)`, erreur → `Left`) et `flutter test test/feature/app_version/`.
- [x] 3.3 Créer `CheckAppVersionUseCase` (`@lazySingleton`, compare la version installée à la version minimale ; retourne `bool isOutdated` ; toute erreur ou version illisible → `false`) et `OpenStoreUsecase` (`@lazySingleton`, ouvre l'URL du store) dans `lib/feature/app_version/domaine/usecase/` ; vérifier avec `test/feature/app_version/domaine/app_version_usecase_test.dart` (obsolète, à jour, illisible, erreur de lecture) et `flutter test test/feature/app_version/`.

## 4. Injection de dépendances

- [x] 4.1 Régénérer la config injectable (`dart run build_runner build --build-filter="lib/core/injection/*"`) et vérifier que `lib/core/injection/injection_container.config.dart` enregistre la source de version, le remote service, le repository et les usecases ; vérifier que `flutter analyze` ne signale aucune erreur.

## 5. Presentation — AppVersionBloc

- [x] 5.1 Créer events (`AppVersionCheckRequested`, `AppVersionUpdatePressed`) et states Equatable (`AppVersionInitial`, `AppVersionUpToDate`, `AppVersionOutdated`) dans `lib/feature/app_version/presentation/bloc/` ; vérifier que `flutter analyze` passe.
- [x] 5.2 Créer `AppVersionBloc` (`@injectable`, état initial `AppVersionInitial`, échec de l'ouverture du store sans changement d'état) dans `lib/feature/app_version/presentation/bloc/app_version_bloc.dart` ; vérifier avec `test/feature/app_version/presentation/app_version_bloc_test.dart` (`bloc_test` + mocktail : obsolète, à jour, illisible, erreur, appui sur mise à jour) et `flutter test test/feature/app_version/`.

## 6. Presentation — écran bloquant et branchement

- [x] 6.1 Créer `AppVersionBlockingScreen` (`PopScope(canPop: false)`, message, bouton unique « Mettre à jour ») et `AppVersionBlockingRoute extends PageRoute<void>` opaque dans `lib/feature/app_version/presentation/page/app_version_blocking_screen.dart` ; vérifier avec `test/feature/app_version/presentation/app_version_blocking_screen_test.dart` (retour système sans effet, un seul bouton, callback appelé) et `flutter test test/feature/app_version/`.
- [x] 6.2 Créer `AppVersionGate` (`BlocProvider.value` + `BlocListener`, garde anti-doublon) dans `lib/feature/app_version/presentation/page/app_version_gate.dart` ; vérifier avec un widget test (états pilotés par un bloc réel créé dans le corps du test : route poussée une seule fois, retirée au retour à `AppVersionUpToDate`) et `flutter test test/feature/app_version/`.
- [x] 6.3 Câbler dans `lib/my_app.dart` (création du bloc dans `initState`, vérification en post-frame, `AppVersionGate` sous `MaterialApp`, fermeture dans `dispose`) ; vérifier que `flutter analyze` ne signale aucune erreur et que `flutter test test/feature/app_version/` reste vert.

## 7. Vérification d'intégration

- [x] 7.1 Rédiger la fiche de vérification manuelle `docs/verification/app-version-check.md` (créer le nœud `config/appVersion` dans la console Firebase, puis : version minimale supérieure → blocage et retour sans effet ; « Mettre à jour » ouvre le store ; version minimale égale → rien ; nœud absent ou valeur illisible → rien ; mode avion → rien) et vérifier que chaque étape est exécutable telle qu'écrite.
- [ ] 7.2 Exécuter la fiche sur le téléphone pour les 5 cas et noter le résultat de chaque cas dans la fiche ; vérifier que `flutter analyze` et `flutter test` (suite complète) ne signalent aucune erreur.

## Workflow follow-up

- Confirmer dans la console Firebase le chemin du nœud et le nom de la clé, et fournir l'URL du store (voir design.md — Open Questions).
- Archiver le changement une fois la revue projet satisfaite (`/opsx-archive`).
