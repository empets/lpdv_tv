## Context

`RegisterBloc` catch-all around repository call hides backend error behind generic network message.

## Goals / Non-Goals

**Goals:**
- Remove bloc try/catch.
- Surface backend error.

**Non-Goals:**
- Backend changes.
- UI redesign.

## Decisions

- Remove `try/catch`; rely on `result.fold` failure branch.

## Risks / Trade-offs

- Network errors now propagate as exceptions; bloc must handle.

## Migration Plan

None.

## Open Questions

None.
