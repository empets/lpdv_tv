import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';

/// Catalogue des directs affiché par l'écran En direct.
class LiveCatalog {
  const LiveCatalog({required this.streams, this.viewerCounts = const {}});

  final List<LiveStream> streams;

  /// Compteurs de spectateurs par id de direct. Absent si non chargé.
  final Map<String, int> viewerCounts;

  /// Direct en cours : statut `live`, ou `isActive` (spec `live-streams`).
  LiveStream? get activeStream {
    for (final stream in streams) {
      if (stream.status == LiveStreamStatus.live || stream.isActive) {
        return stream;
      }
    }
    return null;
  }

  /// Directs programmés hors direct actif, triés par date de début croissante.
  List<LiveStream> get upcomingStreams {
    final active = activeStream;
    return streams
        .where(
          (stream) =>
              stream.status == LiveStreamStatus.scheduled && stream != active,
        )
        .toList()
      ..sort((a, b) => _startOf(a).compareTo(_startOf(b)));
  }

  static DateTime _startOf(LiveStream stream) =>
      DateTime.tryParse(stream.startAt) ??
      DateTime.fromMillisecondsSinceEpoch(0);
}
