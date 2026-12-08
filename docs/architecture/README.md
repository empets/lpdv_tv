# Architecture — lpdv_tv

Dossier d'architecture. Brouillon issue d'exploration.

## Vue d'ensemble

```
main.dart / main_{env}.dart
        |
        v
   MyApp
   |-- ScreenUtilInit (designSize 360x690)
   |-- MaterialApp
   |-- ConnectivityWrapper
   |-- OverviewScreen
        |
        v
 IndexedStack (3 onglets)
   |-- HomeScreen
   |-- LiveSreen
   |-- ViewMoreScreen
        |
        v
  BottomNavigationBar (Home / En direct / Plus)
```

## Couches

- `lib/main*.dart`: entrypoints par flavor (development / staging / production) -> `MyApp`
- `lib/my_app.dart`: root widget. ScreenUtilInit + MaterialApp + theme + connectivity
- `lib/screen_overview.dart`: shell root. IndexedStack + bottom nav
- `lib/config/env.dart`: Environment enum, AppConfig baseUrl
- `lib/core/`: app_color, connexion (connectivity), custom widgets shared
- `lib/feature/`: par feature (home, live, view_more) sous `presentation/page/`
- `lib/gen/`: assets generated (flutter_gen)

## Tech notes

- Video: media_kit + media_kit_video. `CustomVideoPlayer`, `PipWidget`, `_FullscreenPlayer`
- Responsive: flutter_screenutil (360x690 design)
- UI: flutter_animate, google_fonts, flutter_svg
- Deps installed mais non utilisés: flutter_bloc, go_router, firebase (auth/messaging/db/storage), supabase, etc.

## Constats exploration

- Architecture monolithale: widgets custom epingles dans screens
- IndexedStack garde state, LiveSreen isActive flag manuel
- Pas de routing réel (Navigator + stack index)
- Test Flutter template (counter) — non pertinent
- API backend placeholder (dev/stg/prod api.example.com)
