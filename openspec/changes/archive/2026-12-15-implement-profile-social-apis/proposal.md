## Why

The mobile app currently implements only auth, home catalog and library API calls. The 12 endpoints in the Postman folder « Profil & social » are documented but have no client implementation, models, domain contracts or injectable entry points.

## What Changes

- Add a `profile` feature implementing all 12/12 endpoints of the OpenAPI tag `Profil & social`:
  - Current profile: `GET /profile`, `PATCH /profile`, `POST /profile/change-password`.
  - Members and public profiles: `GET /members?q=...`, `GET /users/{usernameOrId}`, `GET /users/{id}/followers`, `GET /users/{id}/following`.
  - Follow graph: `POST /users/{id}/follow`, `DELETE /users/{id}/follow`.
  - Subscriptions: `GET /subscriptions`, `POST /subscriptions`, `DELETE /subscriptions`.
- Extend the shared HTTP request helpers to support `PATCH` and `DELETE` with JSON bodies and successful `2xx` responses with an empty body.
- Add freezed/json_serializable data models, domain entities, request types, repository contract/implementation, usecases and injectable registration for these endpoints.
- Preserve PATCH semantics: omitted fields are not sent, explicit `null` clears a field.
- Rely on the existing auth interceptor for optional/required Bearer tokens and token refresh on `401`.

## Capabilities

### New Capabilities

- `profile-social`: Mobile API client support for the current user's profile, public profiles, members, follow graph and subscriptions.

### Modified Capabilities

## Impact

- New feature folders under `lib/feature/profile/` (data models, remote service, repository, domain entities, request models, usecases).
- `lib/core/model/api/request_handler/api_request.dart`: add `PATCH`/`DELETE` JSON helpers and handle empty successful responses.
- Regenerated `lib/core/injection/injection_container.config.dart` and freezed/json files.
- APIs: all 12 endpoints in `api/lpdv-mobile.openapi.json` tagged `Profil & social` and grouped under `/Profil & social` in the Postman collection.
- Out of scope: screens, navigation, UI state/blocs, avatar/cover upload, and endpoints outside the `Profil & social` group (for example `/feed/subscriptions`).
