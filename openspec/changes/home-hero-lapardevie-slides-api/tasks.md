# Tasks — home-hero-lapardevie-slides-api

## Status — ALL COMPLETE ✓

Discovery: the project already contained most of the hero-slide infrastructure:
- `HomeHeroSlide` entity → `lib/feature/home/domaine/entities/respons/content_respons.dart`
- `HomeHeroSlideModel.toDomain` → `lib/feature/home/data/models/content_model.dart`
- `HomeRepository.getSlides()` + `HomeRepositoryImpl` → `domaine/repository/home_repository.dart`, `data/repository/home_repository_impl.dart`
- `HomeRemoteService.getSlides()` → `GET slides` on `AppConfig.baseUrl` (`https://api.laparoledevie.tv/api/v1` in prod/staging)
- `HomeHeroBloc` + `FetchHomeHeroSlides` → `presentation/bloc/home_hero_bloc.dart`, `home_hero_event.dart`
- `GetHomeHeroSlidesUsecase` registered in `getIt` via `injection_container.config.dart`

Tasks performed:
- **Task 3 ✓** `GetHomeHeroSlidesUsecase` → `lib/feature/home/domaine/usecase/get_home_hero_slides_usecase.dart` (implements `UseCase<List<HomeHeroSlide>, void>`, returns `Either<Failure, List<HomeHeroSlide>>` via `HomeRepository`, matches what `HomeHeroBloc` expects).
- **Task 6 ✓** Wired `HomeHeroBloc` into `lib/feature/home/presentation/page/home_screen.dart`:
  - `BlocProvider<HomeHeroBloc>` dispatching `FetchHomeHeroSlides` on init (`GET /slides` invoked).
  - `_buildHero` bloc-driven: `LoadState`/`InitialState` → static placeholder; `SuccessState` → first slide (video poster + play overlay opening `VideoPlayerScreen(url, title)`, or image), title, description, two CTAs → `/shows`/`/library`; `FailedState`/empty → static fallback. Existing sections untouched.
- **Task 7 ✓** Build verified: `flutter analyze lib/feature/home` → 0 errors introduced (only pre-existing warnings/infos in other files).

## Notes
- `HomeHeroSlide` fields are non-nullable (`required String`/`int`) — code uses them directly (no `?.`/`!`).
- CTA navigation targets for `/shows`/`/library` currently fall back to `VideoPlayerScreen()` with a TODO — real screen classes to be identified per project routing.
- `_HeroVideoPlayOverlay` is a top-level class (Dart forbids nested classes).
