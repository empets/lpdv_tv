## Why

The home screen live teaser (`_buildLiveTeaser`) always displays an active live placeholder ("EN DIRECT", "Culte du Dimanche Matin", "3 241 spectateurs") even when no livestream is running. Users cannot tell that no live is in progress and can tap toward content that does not exist. When no live is active, the teaser must be visibly grayed and disabled.

## What Changes

- Wire the existing `LiveStreamBloc` (`GET /livestreams?status=live`) into `HomeScreen` and fetch the live catalog on screen creation.
- When at least one active live stream exists, keep the teaser in its active (non-grayed) presentation and behavior.
- When no live stream is active (empty list, loading, or request failure), gray out `_buildLiveTeaser`: muted colors, no pulsing play animation, disabled tap, and "Aucun direct en cours" in place of the placeholder title.
- Hide the hardcoded viewer count in the grayed state instead of showing placeholder numbers.
- Add widget tests covering active vs grayed teaser states.

## Capabilities

### New Capabilities

- `home-live-teaser-offline`: Home screen live teaser visual and interaction state: active when a live stream is running, grayed and disabled when none is available.

### Modified Capabilities

<!-- None: the existing live-streams API capability already supports GET /livestreams?status=live. -->

## Impact

- `lib/feature/home/presentation/page/home_screen.dart` (`_buildLiveTeaser`, `HomeScreen` bloc wiring).
- Reuses existing `LiveStreamBloc`, `GetLiveStreamsUsecase`, and `LiveStream` entity from `lib/feature/home/presentation/bloc/live_stream_bloc.dart` and `lib/feature/live/`.
- New widget tests for home live teaser states under `test/feature/home/`.
