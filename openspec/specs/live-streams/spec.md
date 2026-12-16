# live-streams

## Purpose

Provides the mobile API client and UI for the platform's livestreams: catalog and detail, audience counters, live chat and stream reminders, reachable from the "En direct" tab and from `ViewMoreScreen`.

## Requirements

### Requirement: Livestream catalog and detail
The app SHALL read public livestream data from `GET /livestreams` and `GET /livestreams/{idOrSlug}`, supporting the optional `status` (`live`, `upcoming`, `past`) and `lang` (`fr`, `en`) filters on the list.

#### Scenario: List returns a bare array
- **WHEN** `GET /livestreams` responds with a JSON array of livestreams
- **THEN** the app maps each item (id, slug, title, streamUrl, isAudioOnly, startAt, endAt, isActive, status, thumbnailUrl, description, tags)

#### Scenario: List returns a paginated envelope
- **WHEN** `GET /livestreams` responds with `{ data: [...], meta: {...} }`
- **THEN** the app extracts and maps the livestreams from `data`

#### Scenario: Detail by id or slug
- **WHEN** the app requests `GET /livestreams/{idOrSlug}`
- **THEN** the app returns the matching livestream object

#### Scenario: Catalog request fails
- **WHEN** the API returns an error or is unreachable
- **THEN** the app surfaces a failure and does not crash

### Requirement: Audience counters
The app SHALL load spectator counts from `GET /livestreams/viewers?ids=a,b,c` for multiple livestreams and from `GET /livestreams/{id}/viewers` for one livestream.

#### Scenario: Bulk counters
- **WHEN** the app requests counters for multiple livestream ids
- **THEN** the app returns a map of livestream id to numeric viewer count

#### Scenario: Single counter
- **WHEN** the app requests the counter for one livestream id
- **THEN** the app returns the numeric viewer count for that livestream

### Requirement: Live chat
The app SHALL read public chat history from `GET /livestreams/{id}/chat` (optional `limit`) and send messages through `POST /livestreams/{id}/chat` with a body containing `liveId` and non-empty `body`, using the authenticated Bearer token for sending.

#### Scenario: Load chat history
- **WHEN** a livestream has chat messages
- **THEN** the app maps each message (id, liveId, userId, userName, body, createdAt) and displays the history

#### Scenario: Send a chat message
- **WHEN** an authenticated user submits a non-empty message for a livestream
- **THEN** the app sends `{ liveId, body }` to `POST /livestreams/{id}/chat` and refreshes or appends the sent message

#### Scenario: Send chat message rejected
- **WHEN** the chat send request fails (unauthorized, validation or network error)
- **THEN** the app reports the error and keeps the user's input available

### Requirement: Stream reminders
The app SHALL load the authenticated user's reminded livestreams from `GET /livestreams/livestream-reminders` and toggle a reminder for a livestream through `POST /livestreams/{id}/remind`, using the response `{ reminded: boolean }` as the new reminder state.

#### Scenario: Load existing reminders
- **WHEN** an authenticated user opens the live screen
- **THEN** the app marks fetched reminded livestreams as reminded

#### Scenario: Toggle reminder on
- **WHEN** user taps the reminder action on a non-reminded livestream and the API responds `{ reminded: true }`
- **THEN** the app displays the livestream as reminded

#### Scenario: Toggle reminder fails
- **WHEN** the reminder request fails
- **THEN** the app reports the error and leaves the previous reminder state unchanged

### Requirement: Live screen displays API data
`LiveSreen` SHALL replace all hardcoded livestream content with API data: the active live stream's stream URL, title and description in the player area, real viewer counters, and upcoming streams from the catalog. The screen SHALL show loading, empty and error states and allow retrying.

#### Scenario: Active live stream exists
- **WHEN** the catalog contains a livestream with status `live` (or `isActive` true)
- **THEN** the screen plays its `streamUrl` in the live video player and shows its title, description and viewer count

#### Scenario: Stream URL is hosted by YouTube or Facebook
- **WHEN** the active livestream `streamUrl` points to YouTube or Facebook
- **THEN** the app opens the URL with the platform/external handler instead of passing it to the HLS player

#### Scenario: No active live stream
- **WHEN** the catalog contains no active live stream
- **THEN** the screen shows an empty live state and still lists upcoming scheduled streams

#### Scenario: Load failure
- **WHEN** the livestream catalog request fails
- **THEN** the screen shows an error state with a retry action

#### Scenario: Viewer count unavailable
- **WHEN** the audience counter request fails or returns no count
- **THEN** the screen omits the count instead of showing hardcoded or zero viewer data

### Requirement: ViewMoreScreen exposes the live service
`ViewMoreScreen` SHALL include an "En direct" entry that opens the live screen, with back navigation returning to `ViewMoreScreen`.

#### Scenario: Open live from the Plus screen
- **WHEN** user taps the "En direct" entry in `ViewMoreScreen`
- **THEN** the app opens the live screen populated from the API

#### Scenario: Return to Plus screen
- **WHEN** user navigates back from the live screen opened from `ViewMoreScreen`
- **THEN** the app returns to `ViewMoreScreen`

#### Scenario: Live tab remains available
- **WHEN** user selects the bottom "En direct" tab
- **THEN** the same API-backed live screen is displayed without a back button
