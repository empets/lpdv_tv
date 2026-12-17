## Purpose

Defines how the home screen live teaser changes visual and interaction state depending on whether a livestream is currently active.

## ADDED Requirements

### Requirement: Grayed live teaser when no live stream is active
The home screen live teaser SHALL display a grayed, disabled state whenever no active livestream is available. This includes an empty live stream list, a request still in progress, and a failed request.

#### Scenario: No live stream returned
- **WHEN** the live stream request returns an empty list
- **THEN** the live teaser uses muted gray styling instead of red accent colors
- **AND** it displays the text "Aucun direct en cours" in place of the stream title
- **AND** it does not display the "EN DIRECT" live label or any viewer count

#### Scenario: Live stream request fails
- **WHEN** the live stream request fails
- **THEN** the live teaser displays the same grayed state with "Aucun direct en cours"

#### Scenario: Live stream list loading
- **WHEN** the live stream request is in progress
- **THEN** the live teaser displays the grayed state rather than the active live placeholder

#### Scenario: Grayed teaser is not interactive
- **WHEN** the live teaser is grayed
- **THEN** tapping it triggers no navigation or action
- **AND** the pulsing play animation is not running

### Requirement: Active live teaser when a live stream exists
The home screen live teaser SHALL keep its active styling when the live stream request returns at least one livestream.

#### Scenario: Active live stream returned
- **WHEN** the live stream request returns at least one livestream
- **THEN** the live teaser uses its active styling with the red "EN DIRECT" label and play accent
- **AND** it does not display the "Aucun direct en cours" grayed text
