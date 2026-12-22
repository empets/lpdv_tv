# Proposal — unified-video-player

## Why

L'application utilise aujourd'hui plusieurs lecteurs vidéo différents selon l'écran et le type d'URL : `ContentDetailScreen` bascule entre `youtube_player_flutter` (pour les vidéos YouTube, qui constituent l'essentiel du catalogue réel) et `CustomVideoPlayer` (media_kit) pour les autres URLs, `VideoPlayerScreen` (hero) et le direct HLS de `LiveSreen` utilisent directement `CustomVideoPlayer`, avec des logiques de contrôle, de cycle de vie et de détection d'URL dupliquées. L'utilisateur voit donc des lecteurs et des comportements différents, et toute correction doit être répétée dans chaque écran. Il faut un lecteur vidéo unique, partagé par toute l'application.

## What Changes

- Créer un composant unique `AppVideoPlayer` (widget et contrat communs) utilisé pour toute lecture vidéo dans l'application :
  - URLs YouTube (`youtube.com/watch`, `youtu.be`, `shorts`, `embed`, `live`) : lecture via le backend YouTube existant (`youtube_player_flutter`) à l'intérieur du même conteneur/contrat ;
  - URLs directes/HLS (`.mp4`, `.m3u8`, etc.) : lecture via le backend existant `CustomVideoPlayer` (media_kit) ;
  - API commune : `url`, `title`, `autoPlay`, `isLive`, `enablePip`, conteneur 16:9, états chargement/erreur, libération des ressources.
- Centraliser la détection d'URL YouTube (extraction/validation de l'ID, reconnaissance des formes d'URL) dans un utilitaire partagé testable.
- Remplacer les usages directs dans `ContentDetailScreen` (suppression du `YoutubePlayerController` local et de `_youtubeVideoId`), `VideoPlayerScreen` et `LiveSreen` (flux HLS) par `AppVideoPlayer`.
- Conserver le comportement existant du direct hébergé sur YouTube/Facebook (ouverture par handler externe, spec `live-streams` inchangée) : seuls les flux HLS/directs lus dans l'application passent par `AppVideoPlayer`.
- Ajouter une nouvelle capacité spec `video-playback`.

## Capabilities

### New Capabilities

- `video-playback`: Lecteur vidéo unique pour toute la lecture vidéo in-app (YouTube et flux directs/HLS), avec détection d'URL centralisée et comportements homogènes entre les écrans.

### Modified Capabilities

- None.

## Impact

- Client mobile Flutter : nouveau composant partagé `AppVideoPlayer` et utilitaire de détection d'URL YouTube (idéalement `lib/core/media/`), refactorisation de `ContentDetailScreen`, `VideoPlayerScreen` et `LiveSreen` pour ne plus instancier directement `YoutubePlayer`/`youtube_player_flutter` ni dupliquer la logique YouTube.
- Dépendances : réutilisation de `youtube_player_flutter` et `media_kit`/`media_kit_video` déjà présents (aucune nouvelle dépendance).
- Hors périmètre : lecteur audio compact (`_AudioPlayerCard`), directs Facebook/YouTube externes (comportement externe inchangé), lecture de livres/PDF, contrôles spécifiques à YouTube.
