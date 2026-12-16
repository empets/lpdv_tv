## Context

See `proposal.md` (Why) and `specs/offline-screen/spec.md` for the required behavior.

Today `ConnectivityWrapper` lives at `MaterialApp.home`, i.e. inside the root route below the root `Navigator`. It shows a `NoInternetDialog` via `showDialog`, and that dialog is currently an empty scaffold whose text and icon are commented out. The component already has the ingredients needed for detection (`connectivity_plus` stream, `hasRealInternet()` DNS lookup, 3-second retry timer), but presentation through `showDialog` is fragile: dialogs can be popped or covered by later routes, and the wrapper's context only controls the home route. `MyApp` is a `StatelessWidget`, and `injection_container.dart` / `get_it` is available for dependency injection. `internet_connection_checker` is already declared in `pubspec.yaml`.

## Goals / Non-Goals

**Goals:**
- Offline screen visible above all routes, dialogs, sheets, and nested navigators, from any point in the app.
- Reliable automatic dismissal on reconnect with no loss of navigation state or widget state.
- Single connectivity source of truth that reacts to network changes, periodic rechecks, and app foregrounding.
- Testable split between detection (connectivity controller) and presentation (offline screen).

**Non-Goals:**
- Offline caching, queued requests, or offline-capable content.
- Changes to API error handling, interceptors, or failure messages.
- Custom retry button or manual dismissal (connectivity returns automatically).

## Decisions

### Present the offline screen as a full-screen route on the root navigator

Push an opaque `PageRoute` (`OfflineScreenRoute`) on the app's root navigator when connectivity becomes unavailable; remove that route programmatically with `Navigator.removeRoute` when connectivity returns. Underlying routes stay mounted, so their state and navigation stack are preserved exactly.

- Chosen over `showDialog`: a route cannot be accidentally dismissed by user taps or `Navigator.pop` from other code, and it covers every route beneath it including already-open dialogs and sheets.
- Chosen over a `Stack` in `MaterialApp.builder`: a stack above the `Navigator` makes it hard to block system back from popping the underlying route and complicates focus/semantics; a route with `PopScope(canPop: false)` blocks dismissal in the standard way.
- Because it is an opaque route, nothing below (dialogs, snackbars, routes) can render above it.
- Guard against double push/remove with the controller's state plus a stored route reference; push via `WidgetsBinding.instance.addPostFrameCallback` when triggered before first frame; use `PageRouteBuilder(opaque: true, transitionDuration: Duration.zero)` (or default fullscreen page route) so showing/hiding does not animate awkwardly.

### Centralize connectivity state in a `ConnectivityController` (`ChangeNotifier`)

A controller under `lib/core/connexion/` exposes `ConnectivityStatus { checking, online, offline }` and notifies listeners on change. It:
- performs an immediate reachability check on start;
- listens to `Connectivity().onConnectivityChanged` and rechecks on every event;
- while offline, runs a periodic recheck (keep existing 3-second interval); while online, stops the timer;
- rechecks when the app resumes from background via `WidgetsBindingObserver`;
- serializes checks and ignores stale results (no overlap from a burst of events).

Reachability delegates to the existing `hasRealInternet()` DNS lookup (or an injected `Future<bool> Function()`), preserving the current definition of "real internet". This keeps the controller testable with an injected checker and event stream without touching real network APIs. The controller is owned by a stateful root widget (`MyApp` becomes `StatefulWidget`, or a dedicated small gate stateful widget) and disposed there. Alternatives: keeping logic inside `ConnectivityWrapper` state (hard to test, couples presentation and detection); using `internet_connection_checker` directly (also valid, but the existing DNS check already works and switching adds no user-visible value now).

### Root wiring in `MyApp`

`MyApp` becomes stateful: owns `GlobalKey<NavigatorState>`, creates and listens to `ConnectivityController`, passes the key to `MaterialApp`, and pushes/removes `OfflineScreenRoute` in response to status changes. `home` no longer wraps `OverviewScreen` in `ConnectivityWrapper`. Push/remove only when the navigator is mounted; ignore statuses during `dispose`.

### Offline screen UI

`OfflineScreen` is a `StatelessWidget` scaffold with `PopScope(canPop: false)`, centered layout, a no-wifi icon, a title such as "Pas de connexion internet", explanatory text stating that the screen closes automatically once reconnected, and a progress indicator. Styling uses existing `flutter_screenutil` scaling and app typography conventions. The existing commented-out `ConnectivityWrapper` / `NoInternetDialog` code is replaced by this split.

## Risks / Trade-offs

- [Periodic checks while offline (every 3 s) cause small network activity] → acceptable, existing behavior; stops as soon as online.
- [False "offline" on DNS hiccup or slow lookup] → check timeout remains 5 s; periodic recheck and connectivity events recover automatically; no manual dismissal needed.
- [Rapid connectivity flips could push/remove routes repeatedly] → guard with state equality, single stored route reference, and serialized checks.
- [Route pushed while app is backgrounded or before first frame] → schedule post-frame and skip when navigator not mounted; on resume recheck immediately.
- [Nested navigators or custom routes could sit above if pushed after offline route] → offline screen is opaque and absorbs interaction, preventing user-triggered navigation while offline.

## Migration Plan

No data migration. Replace existing wrapper in `MyApp`, keep `hasRealInternet()` and remove/refactor unused dialog code. Rollback is reverting the change to `my_app.dart` and `check_connexion.dart`.
