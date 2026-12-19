# Tasks

## 1. Domaine

- [x] 1.1 Créer l'entité freezed `FeatureUpdate` (`id`, `title`, `description`, `isRequired`) dans `lib/feature/feature_update/domaine/entities/feature_update.dart` ; générer les fichiers freezed et vérifier que `flutter analyze` passe sur le fichier.
- [x] 1.2 Créer l'interface `FeatureUpdateRepository` (`checkFeatureUpdate() → Either<Failure, FeatureUpdate?>`, `markFeatureUpdateSeen(String id) → Either<Failure, bool>`) dans `lib/feature/feature_update/domaine/repository/feature_update_repository.dart` ; vérifier que `flutter analyze` passe.
- [x] 1.3 Créer `CheckFeatureUpdateUseCase implements UseCase<FeatureUpdate?, EmptyRequest>` et `MarkFeatureUpdateSeenUsecase implements UseCase<bool, String>` (`@lazySingleton`, ctor positionnel, modèle `RecordContentViewUsecase`) dans `lib/feature/feature_update/domaine/usecase/` ; vérifier avec des tests unitaires `test/feature/feature_update/domaine/` (repository mocké via mocktail, délégation Right/Left) et `flutter test test/feature/feature_update/`.

## 2. Stockage local (SharedPreferences)

- [x] 2.1 Créer `FeatureUpdateSeenStorage` (`@lazySingleton`, backend `SharedPreferences` injectable optionnel, modèle `AuthTokenStorage`) dans `lib/feature/feature_update/data/local_service/feature_update_seen_storage.dart` : clé `featureUpdateSeenIds`, `isSeen(id)`, `markSeen(id)` idempotent ; vérifier avec `test/feature/feature_update/data/feature_update_seen_storage_test.dart` (`SharedPreferences.setMockInitialValues`, persistance entre instances, id inconnu → false) et `flutter test test/feature/feature_update/`.

## 3. Data (modèle, remote service, repository)

- [x] 3.1 Créer `FeatureUpdateModel` freezed + json_serializable avec `static FeatureUpdate toDomain(...)` dans `lib/feature/feature_update/data/models/feature_update_model.dart` (modèle `SignedDownloadModel`) ; générer `.freezed.dart`/`.g.dart` ; vérifier avec `test/feature/feature_update/data/feature_update_model_test.dart` (fromJson nominal, champs manquants/invalides, toDomain) et `flutter test test/feature/feature_update/`.
- [x] 3.2 Créer `FeatureUpdateRemoteService` + `FeatureUpdateRemoteServiceImpl` (`@LazySingleton(as: ...)`, `getRequest` vers `AppConfig.baseUrl` + `feature-updates/current`, `Future<ApiResult<FeatureUpdateModel?>>`, réponse vide/null → `Success(null)`) dans `lib/feature/feature_update/data/remote_service/` ; vérifier avec `test/feature/feature_update/data/feature_update_remote_service_test.dart` (`MockClient`, `AppConfig.setup(Environment.development)` en `setUpAll`, URL/méthode, 200 avec objet, 204/vide, 500) et `flutter test test/feature/feature_update/`.
- [x] 3.3 Créer `FeatureUpdateRepositoryImpl` (`@LazySingleton(as: FeatureUpdateRepository)`, `handlerRequestMapToDomain`, filtre « déjà vu » via `FeatureUpdateSeenStorage`, `markFeatureUpdateSeen` délégué au storage, mapping model → entité) dans `lib/feature/feature_update/data/repository/feature_update_repository_impl.dart` ; vérifier avec `test/feature/feature_update/data/feature_update_repository_test.dart` (remote + storage mockés : annonce non vue → Right(update), déjà vue → Right(null), aucune annonce → Right(null), erreur réseau → Left(NetworkFailure), markSeen appelle le storage) et `flutter test test/feature/feature_update/`.

## 4. Injection de dépendances

- [x] 4.1 Régénérer la config injectable (`dart run build_runner build --delete-conflicting-outputs`) et vérifier que `lib/core/injection/injection_container.config.dart` enregistre remote service, repository, storage et usecases ; vérifier que `flutter analyze` passe.

## 5. Presentation — FeatureUpdateBloc

- [x] 5.1 Créer events (`FeatureUpdateCheckRequested`, `FeatureUpdateDismissed`, `FeatureUpdateActionPressed`) et states Equatable (`FeatureUpdateInitial`, `FeatureUpdateNone`, `FeatureUpdateOptional(update)`, `FeatureUpdateRequired(update)`) dans `lib/feature/feature_update/presentation/bloc/feature_update_event.dart` / `feature_update_state.dart` (style `content-view`) ; vérifier que `flutter analyze` passe.
- [x] 5.2 Créer `FeatureUpdateBloc` (`@injectable`, ctor usecases injectés, état initial `FeatureUpdateInitial`) dans `lib/feature/feature_update/presentation/bloc/feature_update_bloc.dart` : check → None si Left ou Right(null), Optional/Required selon `isRequired` ; Dismissed/ActionPressed → markSeen puis None ; échec de persistance → None quand même (fail-open) ; vérifier avec `test/feature/feature_update/presentation/feature_update_bloc_test.dart` (`bloc_test` + mocktail, repository mocké + usecases réels : tous les scénarios specs dont fail-open et déjà-vu) et `flutter test test/feature/feature_update/`.

## 6. Presentation — UI et listener global dans my_app

- [x] 6.1 Créer le dialog optionnel `FeatureUpdateOptionalDialog` (titre, description, « Découvrir » / « Plus tard », `barrierDismissible: true`, style `MyPalette.of(context)` + screenutil) dans `lib/feature/feature_update/presentation/page/feature_update_optional_dialog.dart` ; vérifier avec un widget test (boutons présents, tap barrier ferme) et `flutter test test/feature/feature_update/`.
- [x] 6.2 Créer l'écran bloquant `FeatureUpdateBlockingScreen` (`PopScope(canPop: false)`, titre, description, bouton unique « Continuer ») et `FeatureUpdateBlockingRoute extends PageRoute<void>` opaque (modèle `OfflineScreenRoute`) dans `lib/feature/feature_update/presentation/page/feature_update_blocking_screen.dart` ; vérifier avec `test/feature/feature_update/presentation/feature_update_blocking_screen_test.dart` (retour système sans effet via `simulateSystemBack`/`Navigator.maybePop`, un seul bouton d'action, callback action appelé) et `flutter test test/feature/feature_update/`.
- [x] 6.3 Créer `FeatureUpdateGate` (`BlocProvider.value` + `BlocListener`, garde anti-doublon) dans `lib/feature/feature_update/presentation/page/feature_update_gate.dart` : Optional → `showDialog` dismissable dont toute fermeture ajoute `FeatureUpdateDismissed` ; Required → push `FeatureUpdateBlockingRoute` sur le `navigatorKey`, action → `FeatureUpdateActionPressed`, retour à None → `removeRoute` ; vérifier avec un widget test (états Optional/Required/None pilotés par un bloc mocké : dialog affiché/fermé, route push/remove, pas de doublon) et `flutter test test/feature/feature_update/`.
- [ ] 6.4 Câbler dans `lib/my_app.dart` : créer `FeatureUpdateBloc` via `getIt<...>()` dans `initState`, déclencher `FeatureUpdateCheckRequested` en post-frame, envelopper le `child` (`SessionSwitcher`) avec `FeatureUpdateGate` dans le builder `ScreenUtilInit` (sous `MaterialApp`), fermer le bloc dans `dispose` ; vérifier que `flutter analyze` passe et que `flutter test` (suite complète) reste vert.

## 7. Vérification d'intégration

- [ ] 7.1 Exécuter `flutter analyze` et `flutter test` (suite complète) sans erreur ; vérifier manuellement sur device/émulateur les 5 critères d'acceptation : aucune annonce → rien ; non requise → dialog fermable ; requise → blocage + back sans effet ; déjà vue → non réaffichée après redémarrage ; API en erreur (endpoint injoignable) → aucun blocage.

## Workflow follow-up

- Archiver le changement une fois la revue projet satisfaite (`/opsx-archive`).
- Confirmer avec le backend le chemin d'endpoint et les clés JSON avant la mise en production (voir design.md — Open Questions).