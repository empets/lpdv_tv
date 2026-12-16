## Context

The `POST /auth/logout` endpoint is declared in `lpdv-mobile.openapi.json` under the `Authentification` tag, marked public (`security: []`), returning `{ ok: true }` with HTTP 201 on success and HTTP 429 on rate limit. The endpoint description states it clears authentication cookies. The `api/` directory contains only API contract files (OpenAPI, Postman collection, environments, HTML docs); there is no server implementation present in this repository, so this change assumes implementation will target the service owning `https://api.laparoledevie.tv/api/v1` (or `http://localhost:3011/api/v1` locally).

## Goals / Non-Goals

**Goals:**
- Implement `POST /auth/logout` to clear authentication cookies and return `{ ok: true }` with HTTP 201.
- Return HTTP 429 when rate-limited, matching the OpenAPI contract.
- Keep the endpoint public (no authentication required), matching `security: []`.

**Non-Goals:**
- Revoking server-side access/refresh tokens (token invalidation is out of scope unless the service supports it).
- Changes to the mobile client (the `mobile-authentication` spec already describes calling logout on sign-out).
- Modifying the OpenAPI contract (it already declares the endpoint).

## Decisions

- **Clear cookies, not tokens**: The contract says "efface les cookies d'authentification" (clear authentication cookies), so the implementation clears the auth cookies and returns `{ ok: true }` rather than attempting server-side token revocation.
- **Public endpoint**: No bearer token required, consistent with the OpenAPI `security: []` on the operation.

## Risks / Trade-offs

- [Risk] Cookies may not be present or may already be cleared → Mitigation: clearing an absent cookie is a no-op; always return 201 `{ ok: true }`.
- [Risk] Rate limiting may not be implemented on the target service → Mitigation: return 429 only when the rate limiter signals it; otherwise rely on 201.
