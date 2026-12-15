import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';

part 'live_stream_model.freezed.dart';
part 'live_stream_model.g.dart';

/// Modèle de données d'un direct (schéma OpenAPI `LiveStream`).
@freezed
abstract class LiveStreamModel with _$LiveStreamModel {
  factory LiveStreamModel({
    required String id,
    required String slug,
    required String title,
    required String streamUrl,
    required bool isAudioOnly,
    required String startAt,
    String? endAt,
    required bool isActive,
    String? status,
    String? thumbnailUrl,
    String? description,
    List<String>? tags,
  }) = _LiveStreamModel;

  factory LiveStreamModel.fromJson(Map<String, dynamic> json) =>
      _$LiveStreamModelFromJson(json);

  static LiveStream toDomain(LiveStreamModel model) {
    return LiveStream(
      id: model.id,
      slug: model.slug,
      title: model.title,
      streamUrl: model.streamUrl,
      isAudioOnly: model.isAudioOnly,
      startAt: model.startAt,
      endAt: model.endAt,
      isActive: model.isActive,
      status: _statusFromApi(model.status),
      thumbnailUrl: model.thumbnailUrl,
      description: model.description,
      tags: model.tags ?? const <String>[],
    );
  }

  static LiveStreamStatus? _statusFromApi(String? value) => switch (value) {
    'scheduled' => LiveStreamStatus.scheduled,
    'live' => LiveStreamStatus.live,
    'ended' => LiveStreamStatus.ended,
    _ => null,
  };
}
