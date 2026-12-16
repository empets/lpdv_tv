## Why

When the device loses internet access, users can keep navigating the app and trigger failing requests instead of getting a clear, app-wide explanation. The current `ConnectivityWrapper` already detects loss of real connectivity, but its dialog content is commented out and it relies on `showDialog`, which can be dismissed or buried by route and dialog operations, so it is not reliably visible across the whole app.

## What Changes

- Replace the hollow `NoInternetDialog` with a complete offline screen presenting a clear no-internet message.
- Display the offline screen above every route, dialog, and bottom sheet whenever real internet is unavailable, regardless of where the user is in the app.
- Automatically hide the offline screen as soon as internet connectivity is restored, without losing the current navigation state.
- Cover the case where the app starts while offline.
- Remove the dialog-based presentation (`showDialog` / `Navigator.pop`) so the overlay lifecycle is independent of the navigation stack.

## Capabilities

### New Capabilities

- `offline-screen`: App-wide offline screen shown whenever the device has no real internet connection and hidden automatically once connectivity returns.

### Modified Capabilities

<!-- None: no existing spec covers connectivity or offline behavior. -->

## Impact

- `lib/core/connexion/check_connexion.dart`: connectivity detection and overlay presentation.
- `lib/my_app.dart`: root composition of the connectivity wrapper with the app.
- No new dependencies; uses existing `connectivity_plus` and `internet_connection_checker` / DNS check approach.
