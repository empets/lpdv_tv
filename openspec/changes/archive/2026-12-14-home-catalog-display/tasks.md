## 1. Domaine (entities + repository interface)

- [x] 1.1 Create `lib/feature/home/domaine/entities/respons/content_respons.dart` with `Content`, `Category`, `Intervenant`, `Tag`, `Emission`, `PageMeta`, `PageContent` domain entities mapped from the OpenAPI `Content` schema and verify fields match the contract
- [x] 1.2 Create `lib/feature/home/domaine/repository/home_repository.dart` abstract interface with `getCategoriesContents()` → `Either<Failure, PageContent>` and `getContent(String idOrSlug)` → `Either<Failure, Content>` and verify the interface is declared

## 2. Data (models + remote service + repository impl)

- [x] 2.1 Create `lib/feature/home/data/models/content_model.dart` freezed model + `toDomain()` mapper for `Content` and nested types, verify `fromJson`/`toJson` generated and mapping compiles
- [x] 2.2 Create `lib/feature/home/data/remote_service/home_remote_service.dart` abstract interface declaring `getCategoriesContents`/`getContent` remote calls returning `ApiResult`
- [x] 2.3 Create `lib/feature/home/data/remote_service/home_remote_service_impl.dart` calling `GET /contents` and `GET /contents/{idOrSlug}` via the injected `http.Client`, verify endpoints match OpenAPI
- [x] 2.4 Create `lib/feature/home/data/repository/home_repository_impl.dart` implementing the domain interface via `handlerRequestMapToDomain`, verify `Either<Failure, R>` is returned for both methods

## 3. Presentation (bloc + page)

- [x] 3.1 Use existing `CategoriContentBloc` + `ApiState<PageContent>` + `FetchContentCategorieContentEvent` (wired via `GetCategoriesContentsUsecase`) to load the catalog; verify bloc emits loading/success/failure states
- [x] 3.2 Refactor `lib/feature/home/presentation/page/home_screen.dart` to consume `CategoriContentBloc`, render the catalog list from the API, redirect to `LoginScreen` when no access token is stored, and show errors via `AppAlert`
- [x] 3.3 Create `lib/feature/home/presentation/page/content_detail_screen.dart` for rendering a single content's fields, verify navigation from list opens it

## 4. Injection + validation

- [x] 4.1 Register `HomeRepository`, `HomeRemoteService`, `GetCategoriesContentsUsecase`, `CategoriContentBloc` in `lib/core/injection/injection_container.dart`/generated config and verify `configureDependencies()` registers them
- [x] 4.2 Run `dart run build_runner build` to regenerate `injection_container.config.dart` and freezed/generated files, verify no generation errors
- [x] 4.3 Run `flutter analyze` on `lib/` and verify no errors
- [x] 4.4 Run `openspec validate --change home-catalog-display` and verify no errors

## Note sur le flux d'authentification (401)

`GET /contents` exige un jeton Bearer en pratique (le backend renvoie `401 Token manquant` sans jeton, malgré l'annotation OpenAPI `security: []`). Le flux appliqué :
1. `SplashScreen` vérifie le token stocké → sinon renvoie sur `LoginScreen`.
2. Une fois connecté, `AuthInterceptor` attache `Authorization: Bearer <accessToken>` à chaque requête et renouvelle la session sur `401` (`POST /auth/refresh`).
3. `HomeScreen` vérifie la présence du token avant d'appeler le catalogue et redirige vers `LoginScreen` si absent.
