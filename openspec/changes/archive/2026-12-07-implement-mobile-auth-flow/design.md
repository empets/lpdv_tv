## Context

See proposal.md - Why. Mobile app (`lpdv_tv`) currently runs on placeholder API URLs (`api.example.com`) and has no auth flow. Backend exposes `POST /auth/login`, `POST /auth/register`, `POST /auth/refresh`, `POST /auth/logout`, `GET /auth/me` with Bearer tokens (access 15 min, refresh 14 days).

## Goals / Non-Goals

**Goals:**
- Implement mobile auth flow per `specs/mobile-authentication/spec.md`

**Non-Goals:**
- Web cookie-based auth
- Social login (Google/Apple)
- Backend changes

## Decisions

- **Token storage**: `flutter_secure_storage` (Keychain/Keystore). Chosen over `shared_preferences` (insecure).
- **HTTP handling**: `http_interceptor` for Bearer attach + 401 refresh + retry. Chosen over manual fetch per call.
- **State management**: `flutter_bloc` + repository pattern. Auth state exposed via bloc.
- **Refresh**: on `401`, call `POST /auth/refresh` with `{ refreshToken }`, store new couple, retry original request.

## Risks / Trade-offs

- Refresh token rotation: refresh failure (`401`) → force logout. → clear tokens, return to login.
- Short access token TTL (15 min) with silent refresh: risk of refresh rate limit (20/min). → queue single refresh.

## Migration Plan

None. Feature addition, no existing behavior replaced.

## Open Questions

- Social login strategy (Google / Apple) — deferred.
