# registration-error-handling Specification

## Purpose

Let mobile registration surface backend errors to the user instead of masking them.

## Requirements

### Requirement: Registration surfaces backend errors
The system SHALL propagate backend errors from the registration flow to the user-facing error state instead of masking them with a generic message.

#### Scenario: Backend registration error
- **WHEN** registration fails with a backend error
- **THEN** the system propagates the backend error to the error state

#### Scenario: Registration network error
- **WHEN** registration fails due to a network error
- **THEN** the system surfaces a network error message to the error state
