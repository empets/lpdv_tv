## Why

The home screen's live teaser (`_buildLiveTeaser`) currently shows static placeholder content ("Regarder le direct du moment", hardcoded viewer count) regardless of whether a livestream is actually live. Users cannot tell if a direct is ongoing, and when none is live the teaser still invites them to watch. The teaser should display the live stream's real information when a stream is active, and fall back to a grayed state with "aucun direct" when no stream is live.

## What Changes

- Fetch the active livestream from `GET /livestreams?status=live` (or `GET /livestreams/{id}` when a live stream exists).
- Add a `LiveStream` domain entity (id, slug, title, description, streamUrl, thumbnailUrl, isActive/status, viewer count).
- Add repository and remote service methods to read livestreams and viewer counts.
- Wire the home screen `_buildLiveTeaser` to show live stream title, description, and real viewer count when a stream is active; otherwise gray the teaser and show "aucun direct".
- Keep the existing `EN DIRECT` label and chevron navigation to the live screen.

## Capabilities

### New Capabilities

- `home-live-teaser`: Home screen live teaser that displays active stream info when live, grayed "aucun direct" placeholder otherwise.

### Modified Capabilities

- `live-streams`: Add a requirement that `GET /livestreams?status=live` returns the active live stream so the home teaser can display it. (Spec already exists; requirement text changes.)

## Impact

- `lib/feature/home/` (domaine entity, repository contract + impl, remote service + impl).
- `lib/feature/home/presentation/page/home_screen.dart` (`_buildLiveTeaser`).
- Existing `live-streams` spec gains a requirement (delta spec).
