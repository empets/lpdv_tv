## Why

The "En direct" screen currently renders hardcoded placeholder content (video URL, title, description, viewer count and schedule), while the API exposes the complete `Directs` tag (livestreams, chat, viewers, reminders). Users cannot see real live streams, and `ViewMoreScreen` has no access to the live service.

## What Changes

- Add a `live` feature data/domain layers implementing all 8 endpoints of the OpenAPI tag `Directs`:
  - List and detail: `GET /livestreams`, `GET /livestreams/{idOrSlug}`.
  - Audience: `GET /livestreams/viewers`, `GET /livestreams/{id}/viewers`.
  - Chat: `GET /livestreams/{id}/chat`, `POST /livestreams/{id}/chat`.
  - Reminders: `GET /livestreams/livestream-reminders`, `POST /livestreams/{id}/remind`.
- Replace the hardcoded content of `LiveSreen` with API-backed live playback, upcoming streams, viewer counts, chat history/send and reminder toggle, with loading, empty and error states.
- Add an "En direct" entry in `ViewMoreScreen` that opens the live screen.
- Keep existing auth interceptor behavior for authenticated endpoints (chat send, reminders).

## Capabilities

### New Capabilities

- `live-streams`: Mobile API client and UI for livestreams, audience counters, live chat and stream reminders.

### Modified Capabilities

## Impact

- New feature layers under `lib/feature/live/` (models, remote service, repository, entities, request types, usecases, blocs, presentation rewrite of `live_screen.dart`).
- `lib/feature/view_more/prensentation/page/view_more_screen.dart`: add the "En direct" entry and navigation.
- `lib/screen_overview.dart`: adapt `LiveSreen` construction if needed for the pushed route.
- Regenerated freezed/json files and `lib/core/injection/injection_container.config.dart`.
- APIs: all 8 endpoints in `api/lpdv-mobile.openapi.json` tagged `Directs`.
- Out of scope: Socket.IO realtime transport, embedded WebView playback for YouTube/Facebook streams, push notification registration, and endpoints outside the `Directs` group.
