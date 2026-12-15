## Context

`AuthInterceptor` (`lib/core/interceptor/auth_interceptor.dart`) already logs each request via `log('🚀 REQUEST ...')`. Dev wants full curl-equivalent visibility for manual reproduction.

## Goals / Non-Goals

**Goals:**
- Emit curl command (method, URL, headers, body) per intercepted request.

**Non-Goals:**
- No new dependencies.
- No change to auth flow logic.

## Decisions

- **Format**: `curl -X <METHOD> <BASEURL><path> -H "Content-Type: application/json" -H "Accept: application/json" -d '<body>'`.
- **Placement**: in `interceptRequest`, build from `request.method`, `request.url`, `request.headers`, `request.body`.
- **Bearer token**: included in headers before curl build.

## Risks / Trade-offs

- Body may be binary/streamed; curl body only for string bodies.

## Migration Plan

None. Additive logging.
