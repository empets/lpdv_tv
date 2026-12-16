## Purpose

Defines the logout behavior of the Laparoledevie TV mobile API: signing a user out by clearing authentication cookies and confirming sign-out.

## ADDED Requirements

### Requirement: Logout clears authentication cookies and confirms sign-out
The system SHALL expose a public `POST /auth/logout` endpoint that clears the user's authentication cookies and returns `{ ok: true }` with HTTP 201.

#### Scenario: Successful logout
- **WHEN** a client calls `POST /auth/logout`
- **THEN** the system clears the authentication cookies
- **AND** the system returns HTTP 201 with body `{ "ok": true }`

#### Scenario: Logout is public and requires no authentication
- **WHEN** a client calls `POST /auth/logout` without any `Authorization` header or session cookie
- **THEN** the system still processes the request and returns HTTP 201 with `{ "ok": true }`

#### Scenario: Logout rate limited
- **WHEN** a client exceeds the allowed rate of `POST /auth/logout` requests
- **THEN** the system returns HTTP 429 with an error body
