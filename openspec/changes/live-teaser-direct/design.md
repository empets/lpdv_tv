## Context

See proposal.md - Why. The home screen (`lib/feature/home/presentation/page/home_screen.dart`) already renders `_buildLiveTeaser` with hardcoded placeholder text and viewer count. There is no `LiveStream` domain entity, no repository method, and no remote service endpoint for livestreams in the home feature. The existing `live-streams` spec covers the API client but not the home teaser UI.

## Goals / Non-Goals

**Goals:**
- `_buildLiveTeaser` shows real live stream info (title, description, thumbnail, viewer count) when a stream is active.
- `_buildLiveTeaser` is grayed and shows "aucun direct" when no stream is live.
- Reuse existing `EN DIRECT` label, play icon, and chevron navigation.

**Non-Goals:**
- Building the full live player screen (already exists via `VideoPlayerScreen` / live-streams spec).
- Chat, reminders, or upcoming streams in the teaser.
- WebSocket / real-time viewer count updates (viewer count fetched on load only).

## Decisions

| Decision | Rationale | Alternatives considered |
|---|---|---|
| New `LiveStream` domain entity in `lib/feature/home/domaine/entities/respons/` | Keeps home domain self-contained; mirrors existing `Content`/`Event` entity pattern | Reuse `Content` entity (livestream fields differ: streamUrl, isActive, status) |
| Fetch via `GET /livestreams?status=live` | Matches existing `live-streams` API contract and spec | Dedicated `/livestreams/active` endpoint (does not exist) |
| Viewer count from `GET /livestreams/{id}/viewers` | Matches existing `live-streams` spec requirement | Omit count in teaser (spec requires real count) |
| Teaser lives in `HomeScreen` only, not a separate widget | Minimal change, consistent with existing `_buildLiveTeaser` private widget | Extract to standalone widget (over-engineering for one screen) |

## Risks / Trade-offs

- [Risk] `GET /livestreams` endpoint may not be implemented on the API side yet → Mitigation: teaser falls back to grayed "aucun direct" on error/empty, so no crash.
- [Risk] Viewer count request fails → Mitigation: omit count, still show stream info if available.
- [Trade] Viewer count fetched once on load, not polled → stale counts acceptable for teaser; real-time not required by spec.

## Migration Plan

No migration required; purely additive UI behavior on the home screen.

## Open Questions

None.
