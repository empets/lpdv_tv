## 1. Connectivity controller

- [x] 1.1 Create `ConnectivityStatus` and `ConnectivityController` (`ChangeNotifier`) under `lib/core/connexion/` with injectable reachability checker and connectivity stream; perform initial check, recheck on stream events, poll every 3 seconds while offline only, and recheck on app resume. Verify with unit tests covering online start, offline start, loss, restore, no overlapping/stale checks.
- [x] 1.2 Add unit tests in `test/core/connexion/connectivity_controller_test.dart` for the scenarios in `specs/offline-screen/spec.md` and verify `flutter test test/core/connexion/connectivity_controller_test.dart` passes.
- [x] 1.3 Ensure controller stops its timer, stream subscription, and lifecycle observer on `dispose`. Verify with a test or explicit disposal check that no work continues after dispose.

## 2. Offline screen widget

- [x] 2.1 Implement `OfflineScreen` (`StatelessWidget`) under `lib/core/connexion/` with `PopScope(canPop: false)`, centered no-wifi icon, French title/message stating connection returns automatically, and a progress indicator, using existing screenutil/app styling. Verify by inspecting the widget and rendering it in a test.
- [x] 2.2 Add widget tests in `test/core/connexion/offline_screen_test.dart` asserting the French message, progress indicator, and that system back does not pop the route; verify `flutter test test/core/connexion/offline_screen_test.dart` passes.

## 3. App-wide route wiring

- [ ] 3.1 Add a full-screen offline route (opaque `PageRoute` with zero-duration transition) that removes itself via controller-driven `Navigator.removeRoute` rather than `pop`. Verify route push/removal in a widget test using a `MaterialApp` with a navigator key.
- [ ] 3.2 Convert `MyApp` to a `StatefulWidget` that owns a `GlobalKey<NavigatorState>` and `ConnectivityController`, assigns the key to `MaterialApp`, pushes the offline route when status becomes `offline`, removes it when `online`, and disposes resources. Remove the `ConnectivityWrapper` parent from `home`. Verify the existing app builds and `flutter analyze` reports no errors.
- [ ] 3.3 Verify offline screen stays above pushed routes, dialogs and bottom sheets, and that after reconnection the same underlying route with preserved state is visible; add a widget test for this in `test/core/connexion/offline_route_test.dart` and run it.

## 4. Cleanup and verification

- [ ] 4.1 Remove or replace the unused `ConnectivityWrapper` / `NoInternetDialog` dialog code while keeping `hasRealInternet()` used by the controller. Verify no references to `showDialog` remain in `lib/core/connexion/check_connexion.dart` and `dart analyze` passes.
- [ ] 4.2 Run `flutter test` for the full suite and `flutter analyze`, and verify all new tests pass and no analyzer errors remain.
