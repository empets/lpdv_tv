## ADDED Requirements

### Requirement: Session state drives the root screen
The system SHALL resolve the root screen from the stored session state: `LoginScreen` when no valid access token is stored, and `OverviewScreen` when a session is active. The root screen SHALL be replaced as a whole on session changes, without child screens pushing auth routes onto the navigation stack.

#### Scenario: App starts without a stored session
- **WHEN** the application starts and no access token is stored
- **THEN** the system displays `LoginScreen` as the root screen
- **AND** no authenticated screen is mounted or calls authenticated endpoints

#### Scenario: App starts with a stored session
- **WHEN** the application starts and an access token is stored
- **THEN** the system displays `OverviewScreen` with its Home, En direct and Compte tabs available

#### Scenario: Logout switches the root to login
- **WHEN** the user logs out successfully
- **THEN** the stored tokens are removed and the root screen becomes `LoginScreen`
- **AND** the authenticated `OverviewScreen` and its tabs are fully disposed without errors

#### Scenario: Login after logout restores a functional overview
- **WHEN** the user logs in again after logging out
- **THEN** the root screen becomes a fresh `OverviewScreen`
- **AND** the Home, En direct and Compte tabs are rendered with their content and the Home screen loads its catalog data using the new session token

#### Scenario: Session screens dispose safely
- **WHEN** the authenticated root screen is removed during logout or session change while asynchronous initialization (session check or media player) is still in progress
- **THEN** the system completes disposal without throwing and ignores any pending initialization result
