import 'package:flutter/material.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/media/custom_video_player.dart';
import 'package:lpdv_tv/core/media/youtube_url.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Lecteur vidéo unique de l'application (YouTube ou média direct/HLS).
class AppVideoPlayer extends StatelessWidget {
  const AppVideoPlayer({
    super.key,
    required this.url,
    this.title,
    this.autoPlay = false,
    this.isLive = false,
    this.enablePip = true,
    this.loop = false,
    this.showControls = true,
  });

  final String url;
  final String? title;
  final bool autoPlay;
  final bool isLive;
  final bool enablePip;
  final bool loop;
  final bool showControls;

  @override
  Widget build(BuildContext context) {
    final raw = url.trim();
    if (raw.isEmpty) {
      return const _VideoPlayerError(key: ValueKey('video_empty'));
    }

    final youtubeId = extractYouTubeId(raw);
    if (youtubeId != null) {
      return _YouTubeVideoPlayer(
        key: ValueKey('yt_${youtubeId}_$autoPlay'),
        videoId: youtubeId,
        autoPlay: autoPlay,
      );
    }
    if (isYouTubeUrl(raw)) {
      return const _VideoPlayerError(key: ValueKey('video_invalid_youtube'));
    }

    final uri = Uri.tryParse(raw);
    final hasSupportedScheme =
        uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
    if (!hasSupportedScheme) {
      return const _VideoPlayerError(key: ValueKey('video_invalid_url'));
    }

    return CustomVideoPlayer(
      key: ValueKey('media_$raw'),
      url: raw,
      title: title,
      autoPlay: autoPlay,
      isLive: isLive,
      enablePip: enablePip,
      loop: loop,
      showControls: showControls,
    );
  }
}

class _YouTubeVideoPlayer extends StatefulWidget {
  const _YouTubeVideoPlayer({
    super.key,
    required this.videoId,
    required this.autoPlay,
  });

  final String videoId;
  final bool autoPlay;

  @override
  State<_YouTubeVideoPlayer> createState() => _YouTubeVideoPlayerState();
}

class _YouTubeVideoPlayerState extends State<_YouTubeVideoPlayer> {
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: YoutubePlayerFlags(autoPlay: widget.autoPlay),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: YoutubePlayer(
          controller: _controller,
          aspectRatio: 16 / 9,
          showVideoProgressIndicator: true,
          progressIndicatorColor: MyColors.primaryOrange,
        ),
      ),
    );
  }
}

class _VideoPlayerError extends StatelessWidget {
  const _VideoPlayerError({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.videocam_off_outlined, color: Colors.white70, size: 36),
              SizedBox(height: 8),
              Text(
                'Lecture vidéo indisponible',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
