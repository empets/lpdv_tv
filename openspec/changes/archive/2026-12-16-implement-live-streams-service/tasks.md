## 1. Data & Domain

- [x] 1.1 Add freezed/json_serializable `LiveStreamModel`, `LiveChatMessageModel`, `LiveChatMessageRequest`, `LiveReminderResponseModel` and domain entities/enums (`LiveStream`, `LiveStreamStatus`, `LiveStreamFilter`, `LiveChatMessage`) under `lib/feature/live/`, then run `dart run build_runner build --delete-conflicting-outputs` and verify generated `.freezed.dart`/`.g.dart` files exist
- [x] 1.2 Add `LiveRemoteService`/`LiveRemoteServiceImpl` implementing all 8 `Directs` endpoints (`GET/POST /livestreams`, `GET /livestreams/viewers`, `GET /livestreams/livestream-reminders`, `GET /livestreams/{idOrSlug}`, `GET/POST /livestreams/{id}/chat`, `GET /livestreams/{id}/viewers`, `POST /livestreams/{id}/remind`) with tolerant list/reminder/single-viewer parsing and URL-encoded paths/queries; verify with MockClient unit tests covering each URL, method and body
- [x] 1.3 Add `LiveRepository`/`LiveRepositoryImpl` using `handlerRequestMapToDomain` and one `@lazySingleton` usecase per operation under `lib/feature/live/domaine/usecase/`; verify repository mappings through unit tests or analyzer
- [x] 1.4 Add `LiveStreamsBloc`, `LiveChatBloc` and `LiveRemindersBloc` with `ApiState`/submission states, then regenerate DI with `dart run build_runner build --build-filter="lib/core/injection/*"` and verify `LiveRemoteService`, `LiveRepository` and blocs resolve from `injection_container.config.dart`

## 2. Live Screen

- [x] 2.1 Rewrite `lib/feature/live/live_screen.dart` to provide the blocs via `getIt`, load livestreams/reminders/viewers/chat on start, and render loading, empty, error-with-retry states; verify no hardcoded stream URL, title, description, viewer count or schedule remains in the file
- [x] 2.2 Render active livestream playback with `CustomVideoPlayer(isLive: true, url: live.streamUrl)`, title/description and real viewer badge (omitted when unavailable), and open YouTube/Facebook stream URLs externally via `url_launcher`; verify widget/unit tests cover active, URL-host detection and no-active cases
- [x] 2.3 Render upcoming scheduled streams sorted by start time with reminder toggle from the reminder bloc, and a chat panel showing history with authenticated send and error handling; verify tests cover reminder success/failure state and chat send success/error
- [x] 2.4 Add a conditional back button in `LiveSreen` when `Navigator.canPop(context)` is true while keeping the bottom-tab instance without back button; verify both routes in widget test or manual check

## 3. ViewMoreScreen Access & Validation

- [x] 3.1 Add the "En direct" entry to `ViewMoreScreen`, fix the icon rendering to use SVG vs raster by item instead of `index != 0`, and push `LiveSreen(isActive: true)` on tap; verify tapping opens the screen and back returns to `ViewMoreScreen`
- [x] 3.2 Verify the bottom "En direct" tab still opens the same API-backed screen with no back button and no regression in `screen_overview.dart`
- [x] 3.3 Run `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze` and targeted `flutter test` for the new live files and verify no issues
