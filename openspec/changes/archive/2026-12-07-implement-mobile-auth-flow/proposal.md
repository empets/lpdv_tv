## Why

Mobile app (`lpdv_tv`) has no auth flow yet. Backend API already defines full auth surface (`/api/v1/auth/*`) with Bearer tokens, 15 min access / 14 days refresh. Client currently runs on placeholder API URLs.

## What Changes

- Implement mobile authentication flow:
  - `POST /auth/register` and `POST /auth/login` → store `{ user, accessToken, refreshToken }`
  - Access token expiry (15 min) handled via `POST /auth/refresh` with `{ refreshToken }`
  - `POST /auth/logout` + local token cleanup
  - `GET /auth/me` session restore
- Store tokens securely (Keychain / Keystore via `flutter_secure_storage`)

## Capabilities

### New Capabilities
- `mobile-authentication`: mobile auth flow — Bearer token usage, refresh rotation, logout, session restore

### Modified Capabilities
- None

## Impact

- `lib/config/env.dart`: real base URLs (dev/staging/prod) instead of `api.example.com`
- New `lib/core/auth/` or `lib/feature/auth/` module
- Consumes API from `api/lpdv-mobile.openapi.json`
- Existing deps already available: `flutter_secure_storage`, `http_interceptor`, `flutter_bloc`, `equatable`, `dartz`
