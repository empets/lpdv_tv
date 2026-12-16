## Purpose

Ensures users see a clear, app-wide offline screen whenever the device has no real internet connection, regardless of where they are in the app, and that the screen disappears automatically once connectivity returns.

## ADDED Requirements

### Requirement: Offline screen is shown whenever internet is unavailable
The system SHALL display a full-screen offline screen over the current app content whenever it confirms that real internet access is unavailable. The offline screen MUST appear regardless of the current route, dialog, bottom sheet, or navigation state, and MUST NOT be dismissible by the user while internet remains unavailable.

#### Scenario: Connectivity lost while browsing
- **WHEN** the device loses real internet access while the user is on any screen of the app
- **THEN** the system displays the full-screen offline screen above the current content
- **AND** the offline screen remains visible until internet access returns

#### Scenario: Offline screen covers open dialogs and sheets
- **WHEN** real internet access is unavailable while a dialog or bottom sheet is open
- **THEN** the offline screen is displayed above that dialog or sheet

#### Scenario: User cannot dismiss offline screen
- **WHEN** the offline screen is visible and the user presses the system back button or taps outside its content
- **THEN** the offline screen remains visible

### Requirement: Offline screen communicates the situation
The offline screen SHALL display a user-facing message, in French, stating that there is no internet connection and that the screen will close automatically once the connection returns. The screen MUST also show a progress indicator while waiting for connectivity.

#### Scenario: Offline message content
- **WHEN** the offline screen is displayed
- **THEN** it shows a French message explaining that internet is unavailable and that it closes automatically on reconnection
- **AND** it shows a waiting/progress indicator

### Requirement: Offline screen is shown when the app starts offline
The system SHALL perform a connectivity check when the app starts and display the offline screen if real internet access is unavailable at that time.

#### Scenario: App launched without internet
- **WHEN** the app starts while the device has no real internet access
- **THEN** the offline screen is displayed once the initial connectivity check completes

### Requirement: Offline screen closes automatically when internet returns
The system SHALL detect the return of real internet access, either through a network change event or a periodic connectivity check, and SHALL remove the offline screen automatically without user action. The underlying screen, its navigation state and its widgets MUST be preserved while the offline screen was displayed.

#### Scenario: Connection restored while offline screen is visible
- **WHEN** real internet access becomes available while the offline screen is displayed
- **THEN** the system removes the offline screen automatically
- **AND** the user sees the same screen and navigation state as before the offline screen appeared

#### Scenario: Connectivity change triggers recheck
- **WHEN** the device's network state changes while the app is running
- **THEN** the system rechecks real internet access and shows or hides the offline screen accordingly

#### Scenario: Periodic recheck restores online state
- **WHEN** real internet access becomes available without a network change event while the offline screen is displayed
- **THEN** the next periodic connectivity check hides the offline screen

### Requirement: Offline detection does not treat an unverified connection as online
The system SHALL verify actual internet reachability rather than relying only on the presence of a network interface.

#### Scenario: Connected to network without internet
- **WHEN** the device is connected to Wi-Fi or mobile network but real internet reachability fails
- **THEN** the system displays the offline screen

#### Scenario: Verification in progress
- **WHEN** the system is checking internet reachability
- **THEN** it does not show the offline screen until the check fails
