## Why

Le flux d'authentification mobile (`AuthInterceptor`) masque les requêtes réelles (Bearer attach, refresh, retry) dans des logs basiques. Impossible de reproduire à l'identique un appel via `curl` pour debugger.

## What Changes

- `AuthInterceptor` émet, pour chaque requête interceptée, une commande `curl` complète (méthode, URL, headers, body).

## Capabilities

### New Capabilities
- `auth-interceptor`: `AuthInterceptor` SHALL log each intercepted request as a curl command.

### Modified Capabilities
- None

## Impact

- `lib/core/interceptor/auth_interceptor.dart`.
- Aucun changement de contrat API.
