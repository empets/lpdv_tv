## Context

See `proposal.md` for motivation. The app follows feature layers (`data/models`, `data/remote_service`, `data/repository`, `domaine/entities`, `domaine/repository`, `domaine/usecase`, `presentation/bloc`) with injectable DI, freezed/json_serializable models and `ApiResult`/`ApiState` states. Existing HTTP helpers already support GET/POST, query strings in the endpoint, Bearer injection via `AuthInterceptor`, and empty 2xx bodies. The `live` feature currently only contains a hardcoded `LiveSreen`; `ViewMoreScreen` renders static service rows.

## Goals / Non-Goals

**Goals:**
- Cover all 8 `Directs` OpenAPI endpoints through the same data/domain/presentation layers.
- Drive `LiveSreen` from real API data, including playback, viewer count, chat and reminders, accessible both from the bottom tab and `ViewMoreScreen`.
- Keep changes contained in the `live` feature plus the `ViewMoreScreen`/overview wiring, without changing shared request helpers.

**Non-Goals:**
- Socket.IO realtime chat/viewers; REST history and send only, with manual refresh on entering the live stream.
- WebView embedding for YouTube/Facebook streams; external launch through `url_launcher`.
- Push notifications for reminders; the API reminder flag is the only persisted state.
- Selecting/filtering past streams in UI, pagination controls, or chat moderation.

## Decisions

- **Feature layout**: create `lib/feature/live/data`, `domaine`, `presentation` mirroring `home`/`library`. Keep the existing file path `lib/feature/live/live_screen.dart` (and class name `LiveSreen`) to avoid breaking `screen_overview.dart`, or move presentation under `presentation/page` only if imports are updated consistently; prefer keeping the screen path to minimize churn.
- **Models**: `LiveStreamModel` and `LiveChatMessageModel` (freezed/json_serializable) with `String?` ISO dates like existing models. Domain entities `LiveStream` (with `LiveStreamStatus` enum mapped from `scheduled|live|ended`) and `LiveChatMessage`. Distinguish API filter enum `LiveStreamFilter {live, upcoming, past}` from object status because their values differ (`scheduled` vs `upcoming`, `ended` vs `past`).
- **Remote service**: `LiveRemoteService`/`LiveRemoteServiceImpl` (`@LazySingleton(as: ...)`) methods for all 8 endpoints:
  - `getLiveStreams({LiveStreamFilter? status, String? lang})` uses `livestreams` with encoded query; mapper accepts either a bare list or `{data, meta}` envelope.
  - `getLiveStream(idOrSlug, {lang})` encodes path segment and returns one model.
  - `getViewerCount(liveId)` parses undocumented single-count JSON tolerantly (number, or object with `count`/`viewers`).
  - `getViewerCounts(List<String> ids)` calls `livestreams/viewers` with `ids` joined by commas; maps `Map<String, dynamic>` values to ints; empty ids short-circuits to empty map without a request.
  - `getChatMessages(liveId, {limit})`, `sendChatMessage(liveId, LiveChatMessageRequest)`; send posts `{liveId, body}` and ignores the 201 body (returns `Unit`).
  - `getRemindedLiveStreams()` parses undocumented response shape tolerantly (list/paginated envelope of livestream objects or ids) into a set of reminded livestream ids; `setReminder(liveId)` posts and parses `{reminded: bool}`.
- **Repository/usecases/DI**: one `LiveRepository`/`LiveRepositoryImpl` using `handlerRequestMapToDomain` (and mapping maps to domain); one usecase per operation, `@lazySingleton`; regenerate `injection_container.config.dart` with build_runner.
- **State management**: `LiveStreamsBloc` loads the catalog (no status filter, `lang=fr`), picks the active stream (`status == live` or `isActive`), exposes upcoming streams (`status == scheduled`) sorted by `startAt`, and loads bulk viewer counts for visible streams. Chat uses `LiveChatBloc` (fetch history, send message with loading/error state). Reminders are loaded/toggled via a `LiveRemindersBloc` or combined events in `LiveStreamsBloc`; prefer a separate small `LiveRemindersBloc` to keep state responsibilities isolated and testable. All blocs `@injectable`, provided in `LiveSreen` using `getIt`.
- **Live screen**: rewrite hardcoded sections:
  - Header keeps existing title/visual, adds back button when `Navigator.canPop(context)` so pushed route from `ViewMoreScreen` can return; bottom-tab instance keeps no back button.
  - Loading/error/empty states via `ApiState` builders; error has retry.
  - Active stream rendered with `CustomVideoPlayer(isLive: true, url: live.streamUrl)`; title/description from stream fields; viewer badge from real counts (omitted when unavailable). External YouTube/Facebook URLs are detected by host and opened with `url_launcher` on play tap instead of the HLS player.
  - Upcoming streams list replaces hardcoded "13h30 Heure de Gloire" rows, showing title, formatted start time/date and reminder toggle wired to the reminder bloc.
  - Chat panel shows history messages and input; send disabled while empty/submitting; errors surfaced via existing `AppAlert`.
  - Keep existing widget style (`CustomeCardWithTextAndIcon`, palette, fonts) where possible; remove hardcoded strings/URL/count.
- **ViewMoreScreen**: add an "En direct" item (using existing `iconLiving` asset) and refactor row rendering to distinguish SVG vs raster icons instead of `index != 0`; tapping the live row pushes `MaterialPageRoute(builder: (_) => const LiveSreen(isActive: true))`. Other rows remain without navigation (out of scope).
- **Reminder list parsing**: because `GET /livestreams/livestream-reminders` has no documented schema, parser accepts `List<dynamic>`, `{data: [...]}` and objects with `id`/`liveId`, ignoring unknown entries. If backend returns another shape, UI still works with an empty set and POST toggle state; document in risk.

## Risks / Trade-offs

- **Undocumented reminder list and single-viewer response shapes** → tolerant parsers avoid crashes; UI primarily uses documented bulk viewer maps and POST `{reminded}` state; verify against backend during implementation.
- **No Socket.IO** → chat/viewers are snapshots fetched on load or refresh; acceptable for this scope and recorded as non-goal.
- **External YouTube/Facebook streams** → external launch rather than in-app playback avoids adding a WebView dependency; user leaves app to watch.
- **Reminder endpoints require auth** → rely on existing `AuthInterceptor`; failed 401/other errors leave state unchanged and surface a message.
- **Duplicate live UI entry (tab + Plus row)** → both share the same `LiveSreen` widget; pushed instance adds back navigation based on `Navigator.canPop`.

## Migration Plan

- Additive feature files and UI rewrite; no data migration. Rollback is reverting the touched `live` feature, `ViewMoreScreen` and `screen_overview` files and regenerated DI code.

## Open Questions

- Exact JSON shapes of `GET /livestreams/livestream-reminders` and `GET /livestreams/{id}/viewers` are not documented in OpenAPI; resolve by observing the live backend during implementation without changing the public behavior.
