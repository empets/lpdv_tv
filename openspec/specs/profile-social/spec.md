# profile-social

## Purpose

Provides the mobile app's API client behavior for the current user's profile, public profiles, member search, follow graph and subscriptions, using the documented `/Profil & social` endpoints.

## Requirements

### Requirement: Current user profile retrieval and update
The system SHALL retrieve the authenticated user's profile with `GET /profile` and update it with `PATCH /profile` using a Bearer token.

#### Scenario: Retrieve current profile
- **WHEN** the authenticated app requests the current profile
- **THEN** the system calls `GET /profile`
- **AND** returns the profile fields `id`, `name`, `email`, optional profile attributes and the required `followersCount` and `followingCount`

#### Scenario: Update a subset of profile fields
- **WHEN** the app sends an update with only `name` and `city`
- **THEN** the system calls `PATCH /profile` with a JSON body containing only `name` and `city`
- **AND** fields not supplied are omitted from the body
- **AND** returns the updated profile summary

#### Scenario: Clear a profile field explicitly
- **WHEN** the app sends an explicit `null` for a profile field such as `bio`
- **THEN** the JSON body includes `"bio": null`
- **AND** fields not supplied remain omitted

#### Scenario: Profile update validation error
- **WHEN** `PATCH /profile` returns `400`
- **THEN** the system surfaces the backend error message as a failure

#### Scenario: Current profile unauthenticated
- **WHEN** the request still returns `401` after the shared token-refresh flow
- **THEN** the system surfaces an authentication failure and does not return profile data

### Requirement: Password change
The authenticated system SHALL change the current user's password with `POST /profile/change-password`.

#### Scenario: Change password successfully
- **WHEN** the app submits a non-empty `currentPassword` and a `newPassword`
- **THEN** the system calls `POST /profile/change-password` with both JSON fields
- **AND** treats any successful `2xx` response as success, including `201` with an empty or undocumented JSON body

#### Scenario: Password change rejected
- **WHEN** the backend rejects the password change with `400`
- **THEN** the system surfaces the backend error message as a failure

### Requirement: Member search and public profiles
The system SHALL expose member search, public profile lookup, followers and following lists matching the documented authentication rules.

#### Scenario: Search members
- **WHEN** the authenticated app searches members with query `q`
- **THEN** the system calls `GET /members` with the `q` query parameter URL-encoded
- **AND** returns a list of profile summaries

#### Scenario: Retrieve a public profile with optional authentication
- **WHEN** the app requests `GET /users/{usernameOrId}`
- **THEN** the system URL-encodes the path value
- **AND** attaches the Bearer token when a session token is stored, or no Authorization header when none is stored
- **AND** returns the public profile including `followersCount`, `followingCount`, `isFollowing` and `isSelf`

#### Scenario: Public profile not found
- **WHEN** `GET /users/{usernameOrId}` returns `404`
- **THEN** the system returns a not-found failure

#### Scenario: List followers or following
- **WHEN** the app requests `GET /users/{id}/followers` or `GET /users/{id}/following`
- **THEN** the system calls the matching public endpoint with the encoded user id
- **AND** returns a list of profile summaries

### Requirement: Follow graph actions
The authenticated system SHALL follow and unfollow users through `POST /users/{id}/follow` and `DELETE /users/{id}/follow`.

#### Scenario: Follow a user
- **WHEN** the app follows user `id`
- **THEN** the system calls `POST /users/{id}/follow`
- **AND** returns the boolean `following` value from the response

#### Scenario: Unfollow a user
- **WHEN** the app unfollows user `id`
- **THEN** the system calls `DELETE /users/{id}/follow`
- **AND** returns the boolean `following` value from the response

#### Scenario: Follow target not found
- **WHEN** a follow or unfollow request returns `404`
- **THEN** the system returns a not-found failure

### Requirement: Subscription management
The authenticated system SHALL list, create and remove subscriptions with `GET /subscriptions`, `POST /subscriptions` and `DELETE /subscriptions`.

#### Scenario: List subscriptions
- **WHEN** the authenticated app requests subscriptions
- **THEN** the system calls `GET /subscriptions`
- **AND** returns the list of subscriptions with `targetType` in `intervenant` or `category` and `targetId`

#### Scenario: Subscribe to a target
- **WHEN** the app subscribes with `targetType` and `targetId`
- **THEN** the system sends both JSON fields to `POST /subscriptions`
- **AND** returns the boolean `subscribed` value from the response

#### Scenario: Unsubscribe from a target
- **WHEN** the app unsubscribes with `targetType` and `targetId`
- **THEN** the system sends both JSON fields in the body of `DELETE /subscriptions`
- **AND** returns the boolean `subscribed` value from the response

#### Scenario: Invalid subscription request
- **WHEN** a subscribe or unsubscribe request returns `400`
- **THEN** the system surfaces the backend error message as a failure

### Requirement: Shared authenticated transport and error handling
All profile and social API calls SHALL use the shared authenticated HTTP transport and consistent failure mapping.

#### Scenario: Authenticated endpoint
- **WHEN** the app calls an endpoint requiring authentication
- **THEN** the shared auth interceptor attaches the stored Bearer token
- **AND** a `401` triggers the existing token-refresh and request-replay flow

#### Scenario: Successful response with empty body
- **WHEN** an endpoint returns a successful `2xx` response with an empty body
- **THEN** the transport treats the response as success and passes a null payload to the mapper

#### Scenario: Network failure
- **WHEN** any profile or social request fails because of timeout or no connectivity
- **THEN** the system returns the corresponding shared network failure
