## Context

The bottom navigation bar in `lib/screen_overview.dart` currently mixes Material default icons (`Icons.home`, `Icons.person_outline`) with a single SVG (`iconLiving`). The proposal requests replacing all three with SVG icons from `assets/images/navigator/` (`icon_home-13`, `icon_live_streaming`, `icon_user`) while preserving base colors (`primaryOrange` selected, `muted` unselected, `canvas` background). `assets.gen.dart` already exposes these four navigator icons; `pubspec.yaml` already declares `assets/images/image.png`.

## Goals / Non-Goals

**Goals:**
- Replace bottom nav bar icons with navigator SVGs
- Keep base colors unchanged
- Show `icon_arrow_left_` back arrow when a route can pop (e.g., live screen opened from ViewMoreScreen)

**Non-Goals:**
- Changing the navigation logic or tabs themselves (Home, En direct, Compte)
- Changing the color palette (`MyColors`, `MyPalette`)
- Changing `ViewMoreScreen` or other feature screens

## Decisions

- Edit `lib/screen_overview.dart` only: rebuild the `BottomNavigationBar.items` using `SvgPicture.asset(...)` with `ColorFilter.mode(...)` matching current selected/unselected behavior
- Use `assets.gen.dart` getters: `iconHome13.path`, `iconLiveStreaming.path`, `iconUser.path`
- Add a back-arrow row/icon conditionally via `Navigator.of(context).canPop()` in the pushed page header (handled per pushed page, e.g., `LiveSreen` already does this); screen_overview keeps the bare BottomNavigationBar without back button
- Do not modify `assets.gen.dart` or `pubspec.yaml` (already updated)

## Risks / Trade-offs

- SVG icons must be declared as assets in `pubspec.yaml` (already present for image.png; the navigator SVGs are referenced via `assets.gen.dart` which generates from the `assets/images/navigator` folder — confirm the folder is covered by the pubspec assets glob)
- If the navigator folder is not covered by a pubspec assets entry, `SvgPicture.asset` will fail at runtime; verify with flutter analyze + a device/manual check

## Migration Plan

- Revert `lib/screen_overview.dart` icon changes to restore Material defaults
