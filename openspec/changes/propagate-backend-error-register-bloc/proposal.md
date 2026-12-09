## Why

`RegisterBloc` enveloppe le `repository.call` dans un `try/catch` catch-all qui masque toute erreur (backend comprise) derrière un message générique réseau.

## What Changes

- Retirer le `try/catch` du bloc `RegisterBloc`.
- Laisser l'erreur backend remonter via `ApiResult.fold` / exceptions.

## Capabilities

### New Capabilities
- `registration-error-handling`: registration flow surfaces backend errors to the presentation layer instead of masking them.

### Modified Capabilities
- None

## Impact

- `lib/feature/auth/presentation/bloc/register_bloc.dart`.
- Aucun changement backend.
