## 1. Implementation

- [x] 1.1 Remove try/catch in `RegisterBloc` and let backend error propagate
- [x] 1.2 Update failure handling to use propagated error

## 2. Validation

- [x] 2.1 Run `openspec validate --change propagate-backend-error-register-bloc` and verify no errors
- [x] 2.2 Run `flutter analyze` on touched files and verify no errors
