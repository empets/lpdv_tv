## Why

The Laparoledevie TV mobile API already declares a public `POST /auth/logout` endpoint in its OpenAPI contract, but there is no server-side implementation or spec covering the logout behavior. Users cannot sign out, so authentication cookies/tokens remain active on the client and the session cannot be terminated on demand.

## What Changes

- Implement the `POST /auth/logout` API endpoint: clear authentication cookies and return `{ ok: true }` with HTTP 201.
- Add a new capability spec `auth-logout` describing the logout behavior, scenarios, and acceptance criteria.

## Capabilities

### New Capabilities
- `auth-logout`: The logout API (`POST /auth/logout`) that clears authentication cookies and confirms sign-out with `{ ok: true }`.

### Modified Capabilities
- None.

## Impact

- API contract: `lpdv-mobile.openapi.json` (endpoint already declared, implementation to match).
- Server auth/session layer: cookie clearing on logout.
- Mobile client: existing `mobile-authentication` spec already references calling `POST /auth/logout` on sign-out; no client change required by this change.
