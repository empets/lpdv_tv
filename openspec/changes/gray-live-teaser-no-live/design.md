## Context

See `proposal.md` - Why. `lib/feature/home/presentation/page/home_screen.dart` renders `_buildLiveTeaser` with hardcoded placeholder content and does not subscribe to any live stream state. The project already has `LiveStreamBloc` (`lib/feature/home/presentation/bloc/live_stream_bloc.dart`) registered in DI, backed by `GetLiveStreamsUsecase` and `GET /livestreams?status=live`, plus `LiveStream` entity with `status` and `isActive` fields. `HomeScreen` already composes several blocs through `MultiBlocProvider` using `getIt` for dependencies.

A separate unarchived change, `live-teaser-direct`, plans the active live data wiring for the same teaser. This change stays focused on the active/no-live visual and interaction state and must not overwrite that work when both are applied.

## Goals / Non-Goals

**Goals:**
- Drive the home live teaser from `LiveStreamBloc` state.
- Render a clearly grayed, non-interactive teaser with "Aucun direct en cours" when no active live stream is available.
- Keep the active teaser presentation intact when a live stream exists.
- Make the teaser states directly testable without bootstrapping the full `HomeScreen` DI graph.

**Non-Goals:**
- Fetching or displaying real stream title, description, thumbnail, or viewer count (owned by `live-teaser-direct`).
- Navigating to a player on tap (not part of this change).
- Polling or real-time updates of live status.

## Decisions

| Decision | Rationale | Alternatives considered |
|---|---|---|
| Add `BlocProvider<LiveStreamBloc>` to `HomeScreen`'s `MultiBlocProvider` and dispatch `FetchLiveStreamsEvent` on creation | Matches existing home bloc wiring pattern and reuses `LiveStreamBloc` registered in DI | Create a new bloc/usecase (duplicates existing feature) |
| Determine live state with `SuccessState<List<LiveStream>>` containing at least one stream with `status == LiveStreamStatus.live` or `isActive == true` | Handles both API contract flags; empty, loading, initial, and failed states all map to the grayed state | Trust only list non-emptiness (could treat non-live rows as live) |
| Extract a pure presentational `LiveTeaser` widget (e.g. `lib/feature/home/presentation/widget/live_teaser.dart`) with an `isLive` flag; `_buildLiveTeaser` only wraps it in `BlocBuilder` | Widget tests can pump the teaser in both states without `getIt`, network, or unrelated blocs | Test `HomeScreen` end-to-end (heavy setup); or keep inline and rely on bloc tests only (no UI proof) |
| Grayed state uses palette muted colors (no red accents), static play icon (no pulsing animation), no chevron, no tap handler, single text "Aucun direct en cours" | Clear visual and interactive affordance for disabled state; reuses theme palette so light/dark both work | `Opacity` over the active widget (leaves animation/tap active, hard to assert); red icon with gray text (still reads as live) |
| Active state preserves existing placeholder styling in this change | Keeps this change isolated from `live-teaser-direct` active-data work | Reimplement active content here (overlaps pending change) |

## Risks / Trade-offs

- [Overlap with `live-teaser-direct` on `_buildLiveTeaser`] → Keep active branch content unchanged here; let `live-teaser-direct` replace only the active content, preserving the live/grayed switch and `LiveTeaser` contract.
- [Live status stale until screen rebuild] → Fetch happens once per `HomeScreen` creation, consistent with existing home blocs; no polling required by spec.
- [Request failure treated as no live] → Grayed state is the required fallback; error surfacing for live requests is handled elsewhere (live screen) and not shown on home teaser.

## Migration Plan

No migration required; UI-only change with no persisted data or API changes. Rollback is reverting the home screen and widget files.
