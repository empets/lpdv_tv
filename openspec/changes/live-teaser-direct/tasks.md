## 1. Domain & data layer

- [x] 1.1 Reuse existing `feature/live` `LiveRepository` and `LiveStream` entity for live data (no duplicate home entity); verified `feature/live` covers `GET /livestreams?status=live`
- [x] 1.2 Wire `LiveStreamBloc` in home to `feature/live` `GetLiveStreamsUsecase`; verified bloc compiles and emits load/success/failed states

## 2. Home screen live teaser

- [x] 2.1 Add `LiveStreamBloc` provider to `HomeScreen` and fetch active live stream on session restore
- [x] 2.2 Update `_buildLiveTeaser` to show live stream title and description when active; verify against mock data
- [x] 2.3 Update `_buildLiveTeaser` to gray the teaser and show "Aucun direct" when no stream is live or on error; verify gray styling and fallback text
- [x] 2.4 Wire teaser to navigate to `VideoPlayerScreen` (streamUrl/title) on tap when live; verify navigation opens the live stream player

## 3. Verification

- [x] 3.1 Run analyzer (`flutter analyze`) on changed files and verify no errors (only pre-existing info/warnings remain)
- [x] 3.2 Add feature/widget tests for home live teaser behavior (live vs no-live) and verify they pass
