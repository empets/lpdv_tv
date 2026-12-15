import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_stream.freezed.dart';

/// Statut d'un direct (schéma OpenAPI `LiveStream.status`).
enum LiveStreamStatus { scheduled, live, ended }

/// Filtre de liste `GET /livestreams?status=` (valeurs de l'API).
enum LiveStreamFilter { live, upcoming, past }

/// Entité domaine d'un direct (schéma OpenAPI `LiveStream`).
@freezed
abstract class LiveStream with _$LiveStream {
  factory LiveStream({
    required String id,
    required String slug,
    required String title,
    required String streamUrl,
    required bool isAudioOnly,
    required String startAt,
    String? endAt,
    required bool isActive,
    LiveStreamStatus? status,
    String? thumbnailUrl,
    String? description,
    @Default(<String>[]) List<String> tags,
  }) = _LiveStream;
}
