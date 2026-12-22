# Design — unified-video-player

## Context

Voir `proposal.md` — Why. État actuel vérifié :

- `CustomVideoPlayer` (`lib/feature/home/presentation/page/widget/custome_moove_player.dart`) est le lecteur media_kit complet (contrôles, plein écran, PiP, `url`, `title`, `autoPlay`, `isLive`, `enablePip`).
- `ContentDetailScreen` gère un `YoutubePlayerController` (`youtube_player_flutter`) pour les URLs YouTube (`_youtubeVideoId`, `_validYoutubeId`, `_startVideo`, `_stopVideo`) et utilise `CustomVideoPlayer` pour les autres URLs ; l'API réelle renvoie majoritairement des URLs YouTube dans `videoUrl`.
- `VideoPlayerScreen` (slides hero) utilise directement `CustomVideoPlayer`.
- `LiveSreen` utilise `CustomVideoPlayer` pour les flux HLS et `_ExternalLivePlayer` (ouverture externe) pour YouTube/Facebook, conformément à la spec `live-streams` qu'il ne faut pas casser.
- `_AudioPlayerCard` (écran de détail) utilise directement `media_kit.Player` pour l'audio : hors périmètre.

Les dépendances `youtube_player_flutter`, `media_kit` et `media_kit_video` sont déjà présentes.

## Goals / Non-Goals

**Goals :**
- Un seul composant `AppVideoPlayer` pour toute lecture vidéo in-app, avec un contrat et un conteneur communs.
- Centraliser la détection/validation des URLs YouTube dans un utilitaire testable.
- Supprimer les usages directs de `YoutubePlayer`/`youtube_player_flutter` et `CustomVideoPlayer` hors du composant unifié.

**Non-Goals :**
- Changer le comportement des directs YouTube/Facebook externes (spec `live-streams`).
- Refondre les contrôles internes de `CustomVideoPlayer` ou le lecteur audio `_AudioPlayerCard`.
- Ajouter un nouveau moteur de lecture (pas de dépendance supplémentaire).

## Decisions

### 1. Module média partagé `lib/core/media/`
Créer :
- `youtube_url.dart` : `String? extractYouTubeId(String? rawUrl)` et `bool isYouTubeUrl(String? rawUrl)`. Reconnaît `youtube.com/watch?v=`, `youtu.be/<id>`, `youtube.com/shorts/<id>`, `youtube.com/embed/<id>`, `youtube.com/live/<id>`, `youtube-nocookie.com`, avec validation d'un identifiant de 11 caractères.
- `app_video_player.dart` : `AppVideoPlayer({required String url, String? title, bool autoPlay = false, bool isLive = false, bool enablePip = true})`.
  - Classe l'URL via les utilitaires : si hôte YouTube et ID valide → widget interne YouTube ; si hôte YouTube mais ID invalide → état d'erreur discret ; sinon → `CustomVideoPlayer` (media_kit).
  - Le widget interne YouTube encapsule `YoutubePlayerController`/`YoutubePlayer` dans un conteneur `AspectRatio(16/9)` noir et libère le contrôleur dans `dispose` ; `autoPlay` est transmis via `YoutubePlayerFlags(autoPlay: widget.autoPlay)`.
  - Le widget est sans état côté sélection et utilise `ValueKey(url)` sur le lecteur retourné pour que tout changement d'URL recrée et libère automatiquement le lecteur précédent.
- Déplacer/renommer `custome_moove_player.dart` vers `lib/core/media/custom_video_player.dart` (même implémentation media_kit, imports mis à jour) pour que `core/media` ne dépende pas de la feature `home`. Aucun changement de comportement.

Alternative écartée : laisser `CustomVideoPlayer` dans `feature/home` et y importer depuis `live`/`core` — inversion de dépendance et code déjà partagé entre features ; un module `core/media` est plus cohérent.

### 2. Refactorisation des écrans
- `ContentDetailScreen` :
  - supprimer `youtube_player_flutter`, `_youtubeController`, `_youtubeVideoId`, `_validYoutubeId` et la logique de création de contrôleur dans `_startVideo` ;
  - `_startVideo` passe simplement `_showVideo = true` (et `_showAudio = false`) ; `_stopVideo` passe `_showVideo = false` ;
  - `_buildPlayer()` retourne `AppVideoPlayer(key: ValueKey(content.id), url: content.videoUrl!, title: content.title, autoPlay: true, enablePip: false)` ;
  - `_playContent(next)` continue de positionner `_showVideo` selon la présence d'une `videoUrl` ; le changement de `key`/URL fait recycler le lecteur. Le lecteur audio compact et le reste de l'écran (favori, contenus liés) restent inchangés.
- `VideoPlayerScreen` : remplacer `CustomVideoPlayer` par `AppVideoPlayer(url: url ?? fallback, title: title)` (mêmes options par défaut).
- `LiveSreen` : dans `_buildPlayer`, la branche HLS utilise `AppVideoPlayer(key: ValueKey(live.id), url: live.streamUrl, isLive: true)` ; la branche `isExternalLiveStreamUrl` reste inchangée (ouverture externe).

### 3. Tests et vérification
- Tests unitaires de `youtube_url.dart` : extraction pour `watch?v=`, `youtu.be`, `shorts`, `embed`, `live`, `youtube-nocookie` ; rejet des identifiants invalides, des URLs non YouTube et des URLs directes/HLS (`m3u8`, `mp4`).
- Vérification statique (`flutter analyze`, recherche ciblée) qu'aucun écran n'instancie directement `YoutubePlayer` ou `CustomVideoPlayer` en dehors de `lib/core/media/app_video_player.dart` (et du widget interne).
- Exécution des tests existants (favoris, contenus, live, intervenants, library) pour vérifier l'absence de régression.

## Risks / Trade-offs

- [YouTube nécessite le plugin natif `youtube_player_flutter` dans un WebView/iframe, media_kit pour les autres flux] → le lecteur unique reste un façade qui délègue au bon moteur interne tout en garantissant un contrat, un conteneur et un cycle de vie homogènes ; l'interface utilisateur YouTube garde ses contrôles natifs (limitation du plugin).
- [Changement d'URL sans recréation du lecteur] → `ValueKey(url)` et contrôleurs libérés dans `dispose` garantissent l'arrêt et la libération de l'ancien flux.
- [Tests widget avec media_kit/plateformes natives difficiles] → tests unitaires de la classification d'URL et vérification statique des usages ; les tests existants continuent de couvrir les écrans.
- [Déplacement de `custome_moove_player.dart`] → mettre à jour tous les imports et vérifier par analyse ; fichier déplacé sans modification de logique.

## Migration Plan

Refactorisation interne sans impact API ni données. Rollback : restaurer les imports et les usages directs précédents.

## Open Questions

- Aucune question bloquante : le comportement externe des directs YouTube/Facebook est conservé ; le lecteur audio compact reste hors périmètre.
