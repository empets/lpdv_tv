## 1. Data & Domain

- [x] 1.1 Add `EventModel` (freezed/json_serializable) and domain `Event` entity matching `EventItem`, generate code with `build_runner`, verify generated files exist
- [x] 1.2 Add `getUpcomingEvents()` to `HomeRemoteService`/`HomeRemoteServiceImpl` calling `GET /events?scope=upcoming` and verify it returns `ApiResult<List<EventModel>>`
- [x] 1.3 Add `getUpcomingEvents()` to `HomeRepository`/`HomeRepositoryImpl` via `handlerRequestMapToDomain`, and add `GetUpcomingEventsUsecase`
- [x] 1.4 Add `UpcomingEventBloc` emitting `ApiState<List<Event>>` and regenerate injectable DI config

## 2. Presentation

- [x] 2.1 Replace the hardcoded "Concerts & Événements" section in `home_screen.dart` with a `BlocBuilder` rendering loading, error, empty states and horizontal event cards (title, formatted start date, location, image URL)
- [x] 2.2 Verify no placeholder event card data remains in `home_screen.dart`

## 3. Validation

- [x] 3.1 Run `flutter analyze` on touched files and verify no issues
