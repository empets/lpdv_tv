# home-events

## Purpose

Displays the upcoming concerts and events published on the platform in the "Concerts & Événements" section of the home screen.

## Requirements

### Requirement: Home displays upcoming events
The system SHALL load upcoming events by calling the public endpoint `GET /events?scope=upcoming` and render them in the "Concerts & Événements" section of the home screen.

#### Scenario: Upcoming events loaded
- **WHEN** the user opens the home screen and the events request succeeds
- **THEN** the "Concerts & Événements" section displays the returned events
- **AND** each card shows the event title, its start date, and its location when available
- **AND** the card uses the event image URL as its background when available

#### Scenario: No upcoming events
- **WHEN** the events request succeeds with an empty list
- **THEN** the section displays an empty-state message instead of placeholder cards

#### Scenario: Events request fails
- **WHEN** the events request fails with a backend or network error
- **THEN** the section displays an error message instead of placeholder cards

#### Scenario: Events loading
- **WHEN** the events request is in progress
- **THEN** the section displays a loading indicator

### Requirement: Events section excludes placeholder data
The system SHALL NOT display hardcoded placeholder event cards in the "Concerts & Événements" section.

#### Scenario: Placeholder removed
- **WHEN** the home screen is built
- **THEN** the "Concerts & Événements" section only renders data obtained from the events API or a loading, error or empty state
