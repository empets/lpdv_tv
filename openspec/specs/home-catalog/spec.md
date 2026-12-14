# home-catalog

## Purpose

Lets the mobile app display the content catalog (videos, audios, articles) on the home screen, with a paginated list and a detail view for each content item. Access requires an authenticated session (a valid access token stored at login).

## Requirements

### Requirement: Home lists catalog contents

The system SHALL display a paginated list of published contents on the home screen by calling `GET /contents` with an authenticated Bearer token. The user must be logged in first (access token stored locally).

#### Scenario: List contents successfully (authenticated)

- **WHEN** the user is logged in and opens the home screen
- **THEN** the system attaches the stored Bearer token and calls `GET /contents` and renders the returned contents
- **AND** the list supports pagination via `page` and `perPage` query parameters

#### Scenario: List contents filtered by type

- **WHEN** the user is logged in and filters contents by `type` (video, audio, or article)
- **THEN** the system calls `GET /contents?type=<type>` with the Bearer token and renders only matching contents

#### Scenario: List contents not authenticated

- **WHEN** the user opens the home screen without a stored access token
- **THEN** the system does not call `GET /contents` and redirects to the login screen

#### Scenario: List contents network failure

- **WHEN** the `GET /contents` call fails due to a network error
- **THEN** the system surfaces a network error message to the user

### Requirement: Home displays content detail

The system SHALL display the detail of a single content by calling `GET /contents/{idOrSlug}` with an authenticated Bearer token.

#### Scenario: Open content detail successfully (authenticated)

- **WHEN** the user is logged in and taps a content item from the catalog list
- **THEN** the system calls `GET /contents/{idOrSlug}` with the Bearer token and renders the content's title, description, media URLs, category, intervenant, tags, and emission

#### Scenario: Content detail not authenticated

- **WHEN** the user is not logged in and taps a content item
- **THEN** the system redirects to the login screen instead of calling the API

#### Scenario: Content detail not found

- **WHEN** the `GET /contents/{idOrSlug}` call returns `404`
- **THEN** the system surfaces a "content not found" message to the user
