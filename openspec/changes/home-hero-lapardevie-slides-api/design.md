# Design — home-hero-lapardevie-slides-api

## Architecture approach

Follow the existing home-screen feature architecture: `domaine/entities`, `domaine/usecase`, `presentation/bloc`, `presentation/page`. Reuse the established `ApiState`/`SuccessState`/`FailedState`/`LoadState` pattern and `getIt` injection already used by `HomeScreen`'s blocs.

## New files

1. `lib/feature/home/domaine/entities/home_hero_slide.dart`
   - Entity: `id`, `title`, `description`, `image`, `video`, `cta1`, `cta2`, `ctaLink1`, `ctaLink2`, `durationSeconds`.

2. `lib/feature/home/domaine/repository/home_hero_repository.dart` (+ implementation)
   - Method `Future<List<HomeHeroSlide>> getSlides()` calling `GET /slides` via the existing API client/dio.

3. `lib/feature/home/domaine/usecase/get_home_hero_slides_usecase.dart`
   - `GetHomeHeroSlidesUsecase` calling the repository.

4. `lib/feature/home/presentation/bloc/home_hero_bloc.dart` + `home_hero_event.dart` + `home_hero_state.dart`
   - Bloc exposes `ApiState<List<HomeHeroSlide>>`; event `FetchHomeHeroSlides`.

5. `lib/feature/home/presentation/page/home_screen.dart` (edit only)
   - `_buildHero(context)` becomes bloc-driven: renders first slide with image/video background, title, description, two CTA buttons; falls back to static design on error/empty; shows skeleton while loading.
   - Add `BlocProvider<HomeHeroBloc>` in `MultiBlocProvider` dispatching `FetchHomeHeroSlides`.

## Reused patterns

- `ApiState` from `core/model/api/api_state.dart`.
- `getIt` injection (as other blocs do).
- `MediaCard`/`_Section`/`CustomeEventTitleCard` style consistent with existing sections (gradient overlay, GoogleFonts, `flutter_screenutil`).
- Navigation via `MaterialPageRoute` to `/shows` (`shows` screen) and `/library` (library screen) — map CTA links to existing routes rather than raw URLs.

## Where `_buildHero` reads data

`_buildHero(BuildContext context)` will use `BlocBuilder<HomeHeroBloc, ApiState<List<HomeHeroSlide>>>`:
- `LoadState`/`InitialState` → keep current static placeholder (or light skeleton).
- `SuccessState` with slides → render first slide dynamically.
- `FailedState` → render static fallback.

## Assumptions

- Existing API client base URL already targets `https://api.laparoledevie.tv/api/v1` in production (per `lpdv-production.postman_environment.json`).
- `/slides` response shape matches the website payload observed: `[{id,title,description,image,video,cta1,cta2,ctaLink1,ctaLink2,durationSeconds}]`.
- CTA links `/shows` and `/library` map to existing Flutter routes/screens; no new screens created.
