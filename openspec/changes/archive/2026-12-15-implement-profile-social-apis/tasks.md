## 1. Shared HTTP Transport

- [x] 1.1 Extend `lib/core/model/api/request_handler/api_request.dart` with `patchRequest` and `deleteRequest` (optional JSON body), and make `_handleResponse` accept any `2xx` status while returning `Success(fromJson(null))` for an empty body; verify existing `getRequest`/`postRequest` call sites are unchanged and `flutter analyze` passes on the file

## 2. Models, Entities and Requests

- [x] 2.1 Add freezed/json_serializable data models under `lib/feature/profile/data/models/` for `MyProfile`, `ProfileSummary`, `PublicProfile`, `Subscription`, `FollowStatus` and `SubscriptionStatus`, matching the OpenAPI fields and nullable/required rules; verify all `*.freezed.dart` and `*.g.dart` files are generated
- [x] 2.2 Add domain entities and request types under `lib/feature/profile/domaine/entities/`, including `UpdateProfileRequest` with sentinel defaults so omitted fields are excluded and explicit `null` values are serialized, plus `ChangePasswordRequest` and subscription action request with `targetType` enum `intervenant|category`; verify a serialization test covers omitted, provided and null-clear fields
- [x] 2.3 Add domain mappings (`Model.toDomain`) for profile summaries, current/public profiles, subscriptions and status responses; verify mapping test or generated-code compilation covers required fields and nullable values

## 3. Remote Service, Repository and Usecases

- [x] 3.1 Add `ProfileRemoteService` and implementation under `lib/feature/profile/data/` for all 12 endpoints: `GET/PATCH /profile`, `POST /profile/change-password`, `GET /members?q`, `GET /users/{usernameOrId}`, `GET /users/{id}/followers`, `GET /users/{id}/following`, `POST/DELETE /users/{id}/follow`, `GET/POST/DELETE /subscriptions`; verify path values are `Uri.encodeComponent`-encoded, `q` is query-encoded, and change-password maps successful responses to `unit`
- [x] 3.2 Add `ProfileRepository` and implementation with all 12 methods using `handlerRequestMapToDomain` and shared failure mapping; verify repository compiles against the remote service and each model maps to its domain type
- [x] 3.3 Add one `@lazySingleton` usecase per endpoint under `lib/feature/profile/domaine/usecase/`; verify all 12 usecases exist and expose the expected request/result types
- [x] 3.4 Regenerate dependency injection (`lib/core/injection/injection_container.config.dart`) with `build_runner`; verify `ProfileRemoteService`, `ProfileRepository` and all 12 usecases are registered in the generated config

## 4. Verification

- [x] 4.1 Add focused unit tests for `patchRequest`/`deleteRequest` transport methods (JSON body, `DELETE` with body, empty `2xx` response, `404` failure) and `UpdateProfileRequest.toJson` omitted/null semantics; verify the tests pass
- [x] 4.2 Run `flutter analyze` and the focused profile/request tests; verify no analyzer issues and all added tests pass
