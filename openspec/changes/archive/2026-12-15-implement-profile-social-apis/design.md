## Context

See `proposal.md` for motivation. The app already has an injectable layered pattern (`remote service -> repository -> usecase -> bloc/screen`) and a shared `http.Client` wrapped by `AuthInterceptor`, which adds `Content-Type`, `Accept` and `Authorization` headers and retries on `401`.

`lib/core/model/api/request_handler/api_request.dart` currently exposes only `getRequest` and `postRequest`. The profile/social API needs `PATCH /profile` with optional fields and `DELETE` requests, including `DELETE /subscriptions` with a JSON body.

## Goals / Non-Goals

**Goals:**
- Implement all 12 `/Profil & social` endpoints end-to-end through remote service, repository and usecases.
- Preserve the OpenAPI null-vs-omitted semantics for `PATCH /profile`.
- Support successful `2xx` responses whose body is empty or undocumented.
- Keep authentication and error behavior consistent with existing features.

**Non-Goals:**
- Screens, navigation, presentation blocs, avatar/cover upload flows.
- Endpoints outside the `Profil & social` group.
- Changing the auth interceptor or adding new dependencies.

## Decisions

- **Feature location and layering**: Add `lib/feature/profile/` following the existing library feature layout:
  - `data/models/` for freezed/json_serializable models (`MyProfileModel`, `ProfileSummaryModel`, `PublicProfileModel`, `SubscriptionModel`, `FollowStatusModel`, `SubscriptionStatusModel`).
  - `data/remote_service/` for `ProfileRemoteService` and its `@LazySingleton` implementation.
  - `data/repository/` for `ProfileRepositoryImpl`, using `handlerRequestMapToDomain`.
  - `domaine/entities/` for domain entities and request types; `domaine/repository/` and `domaine/usecase/` for the repository contract and one injectable usecase per endpoint.
  - Models use nullable fields matching OpenAPI and map to domain entities; required OpenAPI fields become required domain fields. Counts are `int` in models/domain, consistent with existing count fields.
- **HTTP helpers**: Extend `api_request.dart` with `patchRequest` (required JSON body) and `deleteRequest` (optional JSON body), keeping headers injected by `AuthInterceptor`. Update `_handleResponse` to accept any `2xx` status and, when the body is empty, return `Success(fromJson(null))`. For non-empty `2xx` responses continue through `ApiResult.fromResponse`. Existing error branches remain unchanged. Alternative: build one generic `sendRequest`; rejected for now to keep existing `getRequest`/`postRequest` call sites untouched and minimize regression risk.
- **Void action result**: `changePassword` returns `ApiResult<Unit>` / `Either<Failure, Unit>` using `dartz`'s existing `unit`, because the OpenAPI response body for `201` is undocumented and may be empty. Successful responses map to `unit` regardless of body.
- **PATCH field presence**: Create a plain Dart `UpdateProfileRequest` whose constructor accepts a sentinel default for each of the 14 optional fields. `toJson()` emits only fields whose value is not the sentinel and emits explicit `null` values as JSON `null`. This is necessary because plain nullable freezed fields cannot distinguish "omitted" from "clear with null". Alternative: always send nulls or use `@JsonKey(includeIfNull: false)`; both violate the documented PATCH semantics.
- **Other request types**: Use freezed request entities with `toJson` for `ChangePasswordRequest` (`currentPassword`, `newPassword`), subscription actions (`targetType` enum `intervenant|category`, `targetId`) and follow/unfollow path parameters.
- **Endpoint construction**: Use URL-encoded path segments (`Uri.encodeComponent`) for `usernameOrId` and ids, and `Uri(queryParameters: {'q': query})` for `GET /members`. No leading slash in endpoint strings, matching `AppConfig.baseUrl`.
- **Response parsing**: Follow/unfollow parse `{ following: bool }`; subscribe/unsubscribe parse `{ subscribed: bool }`; list endpoints parse bare JSON arrays through the existing `fromJson` list pattern; single-object endpoints parse bare JSON objects.
- **DI and codegen**: Annotate the remote service implementation, repository implementation and usecases with `@LazySingleton`/`@lazySingleton(as: ...)`, then regenerate freezed/json and injectable files with `build_runner`.

## Risks / Trade-offs

- **Undocumented change-password response** -> Treat only HTTP success as success and ignore the body, so `201` with empty or JSON body both work.
- **Empty `2xx` body inside `ApiResult.fromResponse`** -> Handle empty bodies in the shared response helper before calling `fromJson`, avoiding JSON decode failures.
- **PATCH sentinel ergonomics** -> The request type has explicit constructor parameters and `toJson`; unit tests cover omitted fields, provided values and explicit nulls so null-clearing cannot regress.
- **Existing endpoints regression from helper changes** -> Limit changes to adding `patchRequest`/`deleteRequest` and broadening success status handling from `200/201` to all `2xx`; run `flutter analyze` and focused request-helper tests.
- **No UI consumer yet** -> No blocs/screens are added; usecases are injectable so future screens can consume the implemented API behavior without reworking the data/domain layers.
