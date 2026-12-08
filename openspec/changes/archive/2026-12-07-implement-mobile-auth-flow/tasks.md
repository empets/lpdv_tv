## 1. Configuration

- [x] 1.1 Set real API base URLs in `lib/config/env.dart` (dev/staging/prod) and verify values

## 2. Auth Module

- [x] 2.1 Create auth repository with login/register/refresh/logout/me methods and verify methods exist
- [x] 2.2 Add token storage via `flutter_secure_storage` and verify storage calls work
- [x] 2.3 Add AuthBloc state handling and verify bloc exposes current session

## 3. API Integration

- [x] 3.1 Add `http_interceptor` Bearer token attach + 401 refresh + retry logic and verify interceptor is registered

## 4. Validation

- [x] 4.1 Run `flutter analyze` and verify no errors
