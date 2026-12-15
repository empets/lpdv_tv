## Context

The home screen already renders three API-backed sections ("Les plus regardés", "En ce moment", "Nos Émissions") following the feature layers: remote service (`getRequest` + `ApiResult`), repository (`handlerRequestMapToDomain`), usecase (`UseCase`), injectable bloc (`ApiState<T>`). The "Concerts & Événements" section still uses three hardcoded `MediaCard` items. The OpenAPI schema exposes a public `GET /events` returning an array of `EventItem`.

## Goals / Non-Goals

**Goals:**
- Render upcoming events from the public API in the home section.
- Follow the same data/domain/presentation layering as the existing home sections.

**Non-Goals:**
- Event detail screen, registration endpoint, reminders, pagination or past events.

## Decisions

- **API call**: `GET /events?scope=upcoming`. The endpoint returns a bare array, which `ApiResult.fromResponse` handles directly. Upcoming scope matches the home section intent (future events).
- **Models**: Add `EventModel` (freezed/json_serializable) in `lib/feature/home/data/models/` and domain entity `Event` in `lib/feature/home/domaine/entities/respons/`, mapping `id`, `slug`, `title`, `startAt`, `endAt`, `location`, `imageUrl`, `description`. `startAt`/`endAt` kept as `String?` (ISO-8601) consistent with existing date fields; parsed/formatted in presentation.
- **Layers**: Extend `HomeRemoteService`/`HomeRepository` with `getUpcomingEvents()`, add `GetUpcomingEventsUsecase` and `UpcomingEventBloc` (`@injectable`, `ApiState<List<Event>>`), mirroring `PopularContentBloc`.
- **Presentation**: Replace the placeholder `_Section` child with a `BlocBuilder<UpcomingEventBloc, ApiState<List<Event>>>` rendering loading, error, empty states and horizontal `MediaCard` list. Meta shows formatted date and location joined with `·`, matching existing card metadata style. No `onTap` since no detail screen is in scope.

## Risks / Trade-offs

- **Date formatting**: No locale date formatter is added; use a small local formatter (French month abbreviations) to match existing hardcoded meta style (`30 sept. 2026`) without a new dependency.
- **Unknown image URLs**: `MediaCard` already handles missing/unloadable images via placeholder background.
