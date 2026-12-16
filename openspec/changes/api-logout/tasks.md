## 1. Implement logout endpoint

- [x] 1.1 Implement POST /auth/logout to clear authentication cookies and verify the route is registered on the service (https://api.laparoledevie.tv/api/v1 or http://localhost:3011/api/v1)
- [x] 1.2 Return HTTP 201 with body { "ok": true } on successful logout and verify the response matches the OpenAPI contract
- [x] 1.3 Ensure the endpoint is public (no Authorization header required), matching security: [] in the OpenAPI contract
- [x] 1.4 Return HTTP 429 with an error body when the rate limit is exceeded, verifying against the OpenAPI 429 response

## 2. Verify

- [x] 2.1 Confirm POST /auth/logout clears auth cookies and returns { ok: true } with HTTP 201, matching the auth-logout spec scenarios
