## Context

`lib/feature/home/` currently contains only `presentation/` (hardcoded widgets in `home_screen.dart`) and no data or domain layers. The auth feature (`lib/feature/auth/`) establishes the clean architecture pattern to mirror: `data/` (repository impl + remote service impl + models), `domaine/` (repository interface, usecases, request/response entities), `presentation/` (bloc, events, states, pages). The app's `SplashScreen` checks for a stored access token and routes to `LoginScreen` when absent, otherwise to `OverviewScreen` (which hosts `HomeScreen`). The catalog endpoints `GET /contents` and `GET /contents/{idOrSlug}` require an authenticated Bearer token in practice (the backend returns `401 Token manquant` without it), despite the OpenAPI `security: []` annotation. `handlerRequestMapToDomain` already centralizes `Either<Failure, R>` mapping and network/API error translation.

## Goals / Non-Goals

**Goals:**
- Add `data/`, `domaine/`, and refactor `presentation/` under `lib/feature/home/` following the auth feature's clean architecture
- Fetch and display the paginated catalog (`GET /contents`) and a content detail (`GET /contents/{idOrSlug}`)
- Map the OpenAPI `Content` schema to domain entities, then to UI models
- Surface backend and network errors via `Either<Failure, R>` and the bloc's `errorMessage`

**Non-Goals:**
- Backend changes
- Favorites / watch later / playlists (authenticated user features)
- Offline caching / local persistence

## Decisions

- **Layer split**: mirror `lib/feature/auth/` exactly — `data/` (`repository_impl`, `remote_service_impl`, `models`), `domaine/` (`repository` interface, `usecase`, `entities/request`, `entities/respons`), `presentation/` (`bloc`, `event`, `state`, `page`). Chosen because it is the project's established convention; keeps home and auth consistent and maintainable.
- **HTTP handling**: reuse `handlerRequestMapToDomain` + `AuthInterceptor`-provided `InterceptedClient` (Bearer attach already present, harmless on public endpoints). Chosen over a raw `http.Client` to keep error translation and interceptor behavior uniform with auth.
- **State management**: `flutter_bloc` + `Equatable` + `Freezed` entities, matching auth. Chosen over `getx`/`provider` to stay consistent with the rest of the app.
- **Injection**: register new repository/usecase/bloc in `injection_container.dart` as `@LazySingleton`, regenerate `injection_container.config.dart` via `build_runner`. Follows the existing generated pattern.

## Risks / Trade-offs

- [Catalog schema evolution] OpenAPI `Content` has many optional/nested fields (category, intervenant, emission, tags, subtitles, transcript) → map only what the UI needs now; extend models as fields are consumed.
- [Intercepteur auth sur catalogue] `AuthInterceptor` attache `Authorization: Bearer` quand un token est stocké et renouvelle la session sur `401`. Le catalogue nécessite donc une session ouverte (login d'abord). Aucun impact fonctionnel si déjà authentifié.
- [Liste vide / pagination] `GET /contents` retourne `{ data, meta }` ; gérer `data` vide et `meta.lastPage` pour désactiver le chargement infini.

## Migration Plan

None. Additive feature; no existing behavior replaced.

## Open Questions

None.
