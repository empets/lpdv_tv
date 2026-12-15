import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

/// Modèle de données d'un événement (schéma OpenAPI `EventItem`).
@freezed
abstract class EventModel with _$EventModel {
  factory EventModel({
    String? id,
    String? slug,
    String? title,
    String? description,
    String? imageUrl,
    String? startAt,
    String? endAt,
    String? location,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);

  /// Conversion vers l'entité de domaine.
  static Event toDomain(EventModel model) {
    return Event(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title.getOrEmpty(),
      description: model.description,
      imageUrl: model.imageUrl,
      startAt: model.startAt,
      endAt: model.endAt,
      location: model.location,
    );
  }
}
