## Why

The home screen's "Concerts & Événements" section currently shows hardcoded placeholder cards instead of the real events catalog. Users cannot see upcoming concerts and events published by the platform.

## What Changes

- Load upcoming events from `GET /events?scope=upcoming` (public endpoint) and render them in the "Concerts & Événements" home section.
- Display each event card with its title, start date, location (when available) and image URL.
- Show loading, error and empty states consistent with the other home sections.

## Capabilities

### New Capabilities

- `home-events`: Displays upcoming events on the home screen from the public events API.

### Modified Capabilities

## Impact

- `lib/feature/home/`: event model, remote service, repository, usecase, bloc and `home_screen.dart` section.
- `GET /events` public API (`api/lpdv-mobile.openapi.json`, schema `EventItem`).
- Injectable DI config regeneration.
- Out of scope: event detail screen, public event registration (`POST /events/{id}/register`), reminders (`/events/{id}/remind`, `/event-reminders`), past events.
