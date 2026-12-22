# Tasks — unified-video-player

## 1. Détection d'URL YouTube partagée

- [x] 1.1 Créer `lib/core/media/youtube_url.dart` avec `extractYouTubeId(String? rawUrl)` et `isYouTubeUrl(String? rawUrl)` gérant `youtube.com/watch?v=`, `youtu.be`, `shorts`, `embed`, `live` et `youtube-nocookie`, avec validation d'un identifiant de 11 caractères
- [x] 1.2 Ajouter `test/core/media/youtube_url_test.dart` couvrant toutes les formes d'URL YouTube valides, les identifiants invalides, les URLs non YouTube et les URLs directes/HLS (`mp4`, `m3u8`), puis vérifier avec `flutter test test/core/media/youtube_url_test.dart`

## 2. Composant lecteur unifié

- [x] 2.1 Déplacer `lib/feature/home/presentation/page/widget/custome_moove_player.dart` vers `lib/core/media/custom_video_player.dart` (sans changer la logique media_kit) et mettre à jour tous les imports, puis vérifier avec `flutter analyze`
- [x] 2.2 Créer `lib/core/media/app_video_player.dart` : `AppVideoPlayer({url, title, autoPlay, isLive, enablePip})` sélectionnant le widget YouTube interne (contrôleur créé/libéré dans `dispose`, conteneur 16/9 noir, `autoPlay` transmis) ou `CustomVideoPlayer`, avec état d'erreur discret pour une URL YouTube invalide et `ValueKey(url)` pour recycler le lecteur au changement d'URL
- [x] 2.3 Vérifier la compilation et l'absence d'erreur avec `flutter analyze lib/core/media`

## 3. Migration des écrans vers `AppVideoPlayer`

- [x] 3.1 Refactoriser `ContentDetailScreen` : supprimer `youtube_player_flutter`, `_youtubeController`, `_youtubeVideoId`, `_validYoutubeId` et la logique de contrôleur locale ; `_startVideo`/`_stopVideo` pilotent seulement `_showVideo` ; `_buildPlayer` retourne `AppVideoPlayer(key: ValueKey(content.id), url: content.videoUrl!, title: content.title, autoPlay: true, enablePip: false)`, puis vérifier avec `flutter analyze`
- [x] 3.2 Remplacer `CustomVideoPlayer` par `AppVideoPlayer` dans `VideoPlayerScreen` (mêmes paramètres par défaut) et dans `LiveSreen` pour la branche HLS (`isLive: true`), en conservant `_ExternalLivePlayer` pour les directs YouTube/Facebook, puis vérifier avec `flutter analyze`
- [x] 3.3 Vérifier qu'aucun écran n'instancie directement `YoutubePlayer`/`YoutubePlayerController` ou `CustomVideoPlayer` en dehors de `lib/core/media/app_video_player.dart` (recherche ciblée dans `lib/`), et vérifier que le changement de contenu dans l'écran de détail recrée bien le lecteur (`ValueKey(content.id)`)

## 4. Vérification finale

- [x] 4.1 Exécuter `flutter test test/core/media test/feature/favorites test/feature/contents test/feature/live test/feature/intervenants test/feature/library` et corriger toute régression
- [x] 4.2 Exécuter `flutter analyze` sur l'ensemble du projet et corriger toute erreur introduite

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
