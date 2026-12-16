## 1. NavBar Icons

- [x] 1.1 Replace the three bottom nav bar icons in `screen_overview.dart` with navigator SVGs (`icon_home-13`, `icon_live_streaming`, `icon_user`) using `SvgPicture.asset` + `ColorFilter.mode`, keeping selected=orange, unselected=muted, background=canvas
- [x] 1.2 Verify the navigator SVG assets are covered by `pubspec.yaml` assets (add the folder if missing) so `SvgPicture.asset` resolves at runtime
- [x] 1.3 Verify back arrow (`icon_arrow_left_`) is shown when a pushed route can pop (e.g., live screen from ViewMoreScreen); bottom tab instance keeps no back button

## 2. Validation

- [x] 2.1 Run `flutter analyze lib/screen_overview.dart` and verify no errors
- [x] 2.2 Run targeted `flutter test` if a navBar test exists; otherwise manual check on device/emulator
