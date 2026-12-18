# Design

## Context

Voir `proposal.md` (Why). L'app est une Flutter app Clean Architecture + BLoC : features sous `lib/feature/<name>/` avec `domaine/` (orthographe existante), `data/` (`remote_service`, `repository`, `models`) et `presentation/` (`bloc`, `page`). Les repositories retournent `Either<Failure, T>` (dartz) via le helper `handlerRequestMapToDomain` ; les remote services retournent `ApiResult<T>` via `getRequest/postRequest` (`lib/core/model/api/request_handler/api_request.dart`) avec `AppConfig.baseUrl`. DI : get_it + injectable (`lib/core/injection/injection_container.dart`). Le wrapper `lib/my_app.dart` possède déjà un `GlobalKey<NavigatorState>` et un overlay global (`OfflineScreenPresenter` qui push une `PageRoute` opaque au-dessus de tout). `shared_preferences` est déclaré mais jamais utilisé ; `AuthTokenStorage` est le modèle de wrapper de stockage.

## Goals / Non-Goals

**Goals:**
- Chaîne complète domaine → data → presentation pour `feature_update`, conforme aux conventions existantes.
- Listener global dans `lib/my_app.dart`, indépendant de la navigation et de l'état de session.
- Blocage inviolable pour le cas requis (retour système inclus), fail-open pour toute erreur.
- Mémorisation locale durable par identifiant de fonctionnalité.

**Non-Goals:**
- Pas de redirection vers un store ni de mécanisme de mise à jour réel : le bouton du cas requis acquitte l'annonce et débloque.
- Pas de Firebase Remote Config dans cette itération : source = API HTTP existante (le remote service isole la source).
- Pas d'affichage en cours de session (uniquement au lancement), pas de file d'attente de plusieurs annonces (une seule annonce courante).
- Pas de changement du flux auth/session ni de l'écran offline.

## Decisions

### 1. Structure de la feature `lib/feature/feature_update/`

- `domaine/entities/feature_update.dart` : entité freezed `FeatureUpdate { String id, String title, String description, bool isRequired }` (+ `.freezed.dart`/`.g.dart` si JSON côté entité, sinon modèle seul).
- `domaine/repository/feature_update_repository.dart` :
  - `Future<Either<Failure, FeatureUpdate?>> checkFeatureUpdate();`
  - `Future<Either<Failure, bool>> markFeatureUpdateSeen(String id);`
- `domaine/usecase/check_feature_update_usecase.dart` : `CheckFeatureUpdateUseCase implements UseCase<FeatureUpdate?, EmptyRequest>` (nommage imposé par la story ; le reste du repo utilise le suffixe `Usecase`, écart assumé et limité à cette classe).
- `domaine/usecase/mark_feature_update_seen_usecase.dart` : `MarkFeatureUpdateSeenUsecase implements UseCase<bool, String>`.
- `data/models/feature_update_model.dart` : freezed + json_serializable, `static FeatureUpdate toDomain(...)` (modèle `SignedDownloadModel`).
- `data/remote_service/feature_update_remote_service.dart` + `_impl.dart` : `Future<ApiResult<FeatureUpdateModel?>>` via `getRequest` ; endpoint supposé `feature-updates/current` (à confirmer, voir Open Questions). Réponse vide/204/null → `Success(null)`.
- `data/repository/feature_update_repository_impl.dart` : `@LazySingleton(as: FeatureUpdateRepository)` ; `handlerRequestMapToDomain` pour le remote ; filtre « déjà vu » via le stockage local ; `markFeatureUpdateSeen` délègue au stockage local.

Alternative écartée : mettre le filtre « déjà vu » dans le bloc — le repository garde la logique d'accès aux données (remote + local), le bloc reste orchestration pure.

### 2. Stockage local : `FeatureUpdateSeenStorage`

`lib/feature/feature_update/data/local_service/feature_update_seen_storage.dart` (ou `lib/core/storage/`) : `@lazySingleton`, wrappe `SharedPreferences`, backend injectable optionnel pour les tests (modèle `AuthTokenStorage`). Clé `featureUpdateSeenIds` (liste de strings) ; `Future<bool> isSeen(String id)`, `Future<void> markSeen(String id)`. Premier usage de `shared_preferences` du projet ; aucune nouvelle dépendance.

Alternative écartée : `flutter_secure_storage` — pas de donnée sensible, `SharedPreferences` est explicitement demandé par la story.

### 3. BLoC : états sous-classes Equatable (style `content-view`)

`presentation/bloc/feature_update_bloc.dart` (+ fichiers event/state séparés) :
- Events : `FeatureUpdateCheckRequested`, `FeatureUpdateDismissed` (optionnel : « Plus tard », « Découvrir », fermeture extérieure), `FeatureUpdateActionPressed` (requis : bouton unique).
- States : `FeatureUpdateInitial`, `FeatureUpdateNone`, `FeatureUpdateOptional(FeatureUpdate)`, `FeatureUpdateRequired(FeatureUpdate)` — les 4 états de la story.
- `CheckRequested` → usecase de check ; `Left` → `FeatureUpdateNone` (fail-open) ; `Right(null)` → `None` ; `Right(update)` → `Optional` ou `Required` selon `isRequired`.
- `Dismissed` / `ActionPressed` → `markFeatureUpdateSeen(id)` puis `FeatureUpdateNone` ; un échec de persistance ne bloque pas (fail-open, l'annonce pourra réapparaître au prochain lancement).

Alternative écartée : état unique `copyWith` (style notification) — la story nomme explicitement 4 états distincts, les sous-classes Equatable sont plus lisibles ici.

### 4. Câblage global dans `lib/my_app.dart`

- `_MyAppState.initState` crée `FeatureUpdateBloc` avec les usecases via `getIt<...>()`, et déclenche `FeatureUpdateCheckRequested` en post-frame (comme `_sessionController.initialize()`).
- Nouveau widget `FeatureUpdateGate` (presentation) : `BlocProvider.value` + `BlocListener` enveloppant le `child` (`SessionSwitcher`) dans le builder de `ScreenUtilInit`, sous `MaterialApp` pour disposer d'un context de dialog.
- État `Optional` → `showDialog(barrierDismissible: true)` (titre, description, « Découvrir » / « Plus tard »). Toute fermeture (boutons ou barrier/back) ajoute `FeatureUpdateDismissed`.
- État `Required` → push sur `_navigatorKey` d'une `FeatureUpdateBlockingRoute extends PageRoute<void>` opaque (modèle `OfflineScreenRoute`), contenant `PopScope(canPop: false)` + titre/description + bouton unique (« Continuer »). L'action ajoute `FeatureUpdateActionPressed` ; à l'émission de `FeatureUpdateNone`, `navigator.removeRoute(route)` (jamais `pop`, préserve l'état dessous).
- Garde anti-doublon : le listener mémorise dialog/route déjà présent et n'agit que sur les transitions d'état ; le bloc n'émet `Optional`/`Required` qu'une fois par lancement.

Alternatives écartées :
- Presenter `ChangeNotifier` seul (modèle `OfflineScreenPresenter` sans BLoC) — la story impose un BLoC ; on réuse seulement le mécanisme de route opaque.
- `showDialog(barrierDismissible: false)` pour le cas requis — une route push sur le navigateur racine garantit l'inaccessibilité du reste de l'app et la désactivation du back, precedent offline éprouvé.

### 5. Tests

Miroir `test/feature/feature_update/` : bloc (`bloc_test` + mocktail, mock du repository + usecases réels), repository (remote + storage mockés), remote service (`MockClient` de `http/testing.dart`, `AppConfig.setup(Environment.development)` en `setUpAll`), modèle (fromJson/toDomain), storage (`SharedPreferences.setMockInitialValues`), widget test de l'écran bloquant (back sans effet, bouton unique débloque).

## Risks / Trade-offs

- [Endpoint/payload backend non confirmés] → contrat isolé dans le remote service + modèle ; fail-open si l'endpoint n'existe pas encore ; à valider avec le backend avant merge.
- [Id réutilisé par l'API pour une annonce différente] → le flag « vu » est par id ; contrat API : un id unique par annonce (documenté dans le remote service).
- [Interaction avec l'overlay offline] → les deux routes vivent sur le navigateur racine ; si offline au lancement, le check échoue (fail-open) et aucune route bloquante n'est push ; l'offline reste prioritaire visuellement.
- [Réaffichage intempestif sur rebuild/hot restart] → garde anti-doublon du listener + émission unique par lancement + flag persisté.
- [Échec d'écriture SharedPreferences] → fail-open : l'app ne bloque pas, l'annonce pourra réapparaître au prochain lancement.

## Migration Plan

Changement additif : nouvelle feature + régénération injectable (`dart run build_runner build --delete-conflicting-outputs`) + câblage dans `my_app.dart`. Aucune migration de données. Rollback : retirer le `FeatureUpdateGate` et la création du bloc dans `my_app.dart` (le reste du code est inerte sans câblage).

## Open Questions

- Chemin exact de l'endpoint et clés JSON (`feature-updates/current`, `{id, title, description, isRequired}` supposés) — à confirmer avec le backend ; n'affecte ni les specs ni le découpage des tâches.
- Libellé exact du bouton requis (« Mettre à jour » vs « Continuer ») — défaut « Continuer », ajustable sans impact structurel.