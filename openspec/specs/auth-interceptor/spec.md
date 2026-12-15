# auth-interceptor Specification

## Purpose

Let mobile auth debugging reproduce intercepted HTTP requests as curl commands.

## Requirements

### Requirement: Auth interceptor logs intercepted requests as curl commands
The system SHALL log each intercepted HTTP request as a curl command containing the request method, URL, headers and body.

#### Scenario: Authenticated request logging
- **WHEN** an authenticated request passes through the auth interceptor
- **THEN** the system produces a curl command with the request method, URL, headers and body
- **AND** the curl command is written to the interceptor logs

#### Scenario: Auth endpoint logging
- **WHEN** an auth endpoint request passes through the auth interceptor
- **THEN** the system produces a curl command with the request method, URL, headers and body
- **AND** the curl command is written to the interceptor logs
