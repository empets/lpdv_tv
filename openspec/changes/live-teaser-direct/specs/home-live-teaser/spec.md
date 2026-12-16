## Purpose

Lets the home screen live teaser show the active livestream's real information when a stream is live, and fall back to a grayed "aucun direct" placeholder when no stream is live.

## ADDED Requirements

### Requirement: Home teaser displays active live stream

The system SHALL, when a livestream with status `live` (or `isActive` true) exists, display the live teaser with the stream's title, description, thumbnail, and real viewer count.

#### Scenario: Active live stream is shown

- **WHEN** `GET /livestreams?status=live` returns a livestream with status `live`
- **THEN** the home teaser shows the stream's title, description, thumbnail, and viewer count
- **AND** the teaser is not grayed

### Requirement: Home teaser shows "aucun direct" when no live stream

The system SHALL, when no livestream is live, gray the live teaser and display "aucun direct" instead of stream information.

#### Scenario: No active live stream

- **WHEN** `GET /livestreams?status=live` returns an empty list
- **THEN** the home teaser is grayed and displays "aucun direct"
- **AND** no viewer count or stream title is shown

## Modified Capabilities

### Requirement: Livestreams list supports status=live filter

The app SHALL read public livestream data from `GET /livestreams` supporting the optional `status` (`live`, `upcoming`, `past`) and `lang` (`fr`, `en`) filters on the list, including filtering to only active live streams via `status=live`.

#### Scenario: Filter livestreams by live status

- **WHEN** the app requests `GET /livestreams?status=live`
- **THEN** the app returns only livestreams with status `live`

## MODIFIED Requirements

### Requirement: Active live stream available from catalog

The app SHALL read public livestream data from `GET /livestreams` and `GET /livestreams/{idOrSlug}`, supporting the optional `status` (`live`, `upcoming`, `past`) and `lang` (`fr`, `en`) filters on the list.

#### Scenario: Fetch active live stream

- **WHEN** `GET /livestreams?status=live` responds with a JSON array of livestreams
- **THEN** the app maps each item (id, slug, title, streamUrl, isAudioOnly, startAt, endAt, isActive, status, thumbnailUrl, description, tags)

#### Scenario: Active live stream not found

- **WHEN** `GET /livestreams?status=live` responds with an empty array
- **THEN** the app reports no active live stream
