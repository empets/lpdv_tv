# Spec Delta

## ADDED Requirements

### Requirement: Content detail video player is visually consistent

When the user starts video playback from the content detail screen, the system SHALL display a video player with the same presentation regardless of the video source: a 16/9 frame on a black background, an orange progress bar at the bottom, a play/pause control, elapsed time and total duration, and a fullscreen control.

#### Scenario: Play a non-YouTube video from a content opened in "Les plus regardés"

- **WHEN** the user taps a video card in the "Les plus regardés" section and then taps "Regarder la vidéo"
- **THEN** the video is displayed in a 16/9 frame on a black background with an orange progress bar, a play/pause control, elapsed time and total duration, and a fullscreen control

#### Scenario: Play a YouTube video from a content opened in "En ce moment"

- **WHEN** the user taps a video card in the "En ce moment" section and then taps "Regarder la vidéo"
- **THEN** the video is displayed with the same presentation: 16/9 frame, orange progress bar, play/pause control, elapsed time and total duration, and a fullscreen control

#### Scenario: Open the same video from either section

- **WHEN** the same content is opened from "Les plus regardés" and from "En ce moment"
- **THEN** the player shown after tapping "Regarder la vidéo" has the same presentation in both cases

### Requirement: Content detail video player keeps speed and volume controls

The content detail video player for non-YouTube videos SHALL provide playback speed and volume controls in the top right corner of the player.

#### Scenario: Change playback speed

- **WHEN** the user taps the speed control while a non-YouTube video is playing in the content detail screen
- **THEN** a list of playback speeds is displayed and selecting one applies it to the video

#### Scenario: Change volume

- **WHEN** the user taps the volume control while a non-YouTube video is playing in the content detail screen
- **THEN** a volume slider is displayed and moving it changes the video volume

### Requirement: Content detail video player hides controls during playback

The content detail video player for non-YouTube videos SHALL hide its controls automatically a few seconds after playback starts and show them again when the user taps the player.

#### Scenario: Controls hide while playing

- **WHEN** a video is playing in the content detail screen and the user does not touch the player for a few seconds
- **THEN** the controls are hidden and only the video remains visible

#### Scenario: Controls reappear on tap

- **WHEN** the user taps the player while the controls are hidden
- **THEN** the controls are displayed again

### Requirement: Content detail video source selection is unchanged

The system SHALL select the video player of the content detail screen from the video URL: a YouTube URL uses the YouTube player, any other video URL uses the built-in player. The "Regarder la vidéo" and "Écouter l'audio" buttons SHALL keep their current behavior, including for contents without video.

#### Scenario: Content without video URL

- **WHEN** the user opens a content that has no video URL from "Les plus regardés"
- **THEN** no "Regarder la vidéo" button is shown and the audio button behaves as it does today

#### Scenario: Play a suggested content

- **WHEN** the user taps a suggested content card in the content detail screen
- **THEN** the detail switches to that content and its video, if any, is displayed with the same presentation as the previous one
