# mobile-authentication Specification

## Purpose
Defines how the mobile app authenticates users against the Laparoledevie TV API.

## Requirements

### Requirement: Mobile app authenticates users via Bearer token flow
The mobile app SHALL authenticate users through the API auth endpoints using Bearer access tokens issued on login or registration.

#### Scenario: Successful login
- **WHEN** user submits credentials to `POST /auth/login`
- **THEN** system stores the returned user, accessToken and refreshToken
- **AND** subsequent authenticated requests use `Authorization: Bearer <accessToken>`

#### Scenario: Access token expired
- **WHEN** an authenticated request returns `401`
- **THEN** system calls `POST /auth/refresh` with the stored refreshToken
- **AND** system stores the new token couple and retries the original request

#### Scenario: User logs out
- **WHEN** user logs out
- **THEN** system calls `POST /auth/logout` and removes locally stored tokens

#### Scenario: Session restore
- **WHEN** app starts with no stored session
- **THEN** system does not call `GET /auth/me` without a valid token
