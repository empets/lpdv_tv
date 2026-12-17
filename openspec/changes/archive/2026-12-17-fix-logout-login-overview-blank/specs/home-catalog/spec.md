## MODIFIED Requirements

### Requirement: Home lists catalog contents

The system SHALL display a paginated list of published contents on the home screen by calling `GET /contents` with an authenticated Bearer token. The user must be logged in first (access token stored locally). The root screen, not the home screen itself, SHALL decide whether to show the login screen when no token is available.

#### Scenario: List contents successfully (authenticated)

- **WHEN** the user is logged in and opens the home screen
- **THEN** the system attaches the stored Bearer token and calls `GET /contents` and renders the returned contents
- **AND** the list supports pagination via `page` and `perPage` query parameters

#### Scenario: List contents filtered by type

- **WHEN** the user is logged in and filters contents by `type` (video, audio, or article)
- **THEN** the system calls `GET /contents?type=<type>` with the Bearer token and renders only matching contents

#### Scenario: List contents not authenticated

- **WHEN** the user is not logged in
- **THEN** the system shows the login screen from the root session state and does not mount the home screen or call `GET /contents`

#### Scenario: List contents after logout then login

- **WHEN** the user logs out, logs in again and reaches the overview screen
- **THEN** the home screen mounts fresh, calls `GET /contents` with the new access token and renders the returned contents instead of an empty screen

#### Scenario: List contents network failure

- **WHEN** the `GET /contents` call fails due to a network error
- **THEN** the system surfaces a network error message to the user
