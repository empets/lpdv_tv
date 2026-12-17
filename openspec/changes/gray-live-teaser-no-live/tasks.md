## 1. Teaser widget

- [x] 1.1 Extract the current teaser UI into a pure presentational `LiveTeaser` widget with an `isLive` flag (e.g. `lib/feature/home/presentation/widget/live_teaser.dart`) and verify the active state renders the existing `EN DIRECT` label, pulsing red play icon, and chevron
- [x] 1.2 Implement the grayed state in `LiveTeaser` when `isLive` is false: muted palette colors, static gray play icon, no chevron, no tap handler, and text `Aucun direct en cours`; verify the widget renders those elements and has no pulsing animation

## 2. Home screen wiring

- [x] 2.1 Register `LiveStreamBloc` in `HomeScreen`'s `MultiBlocProvider` via `getIt<LiveStreamBloc>()` and dispatch `FetchLiveStreamsEvent` on creation; verify the bloc emits load then success/failed and the screen builds without errors
- [x] 2.2 Update `_buildLiveTeaser` to wrap `LiveTeaser` in `BlocBuilder<LiveStreamBloc, ApiState<List<LiveStream>>>`, treating only `SuccessState` with at least one stream whose `status == LiveStreamStatus.live` or `isActive == true` as live; verify all other states (initial, load, failed, empty, non-live streams) render the grayed teaser

## 3. Tests and verification

- [x] 3.1 Add widget tests under `test/feature/home/` for `LiveTeaser` active and grayed states covering the spec scenarios (text, absence of viewer count/live label, disabled tap, no animation) and verify they pass with `flutter test test/feature/home/`
- [x] 3.2 Run `flutter analyze` on changed files and verify no new errors or warnings
