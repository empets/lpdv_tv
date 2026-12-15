import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';
part 'event.g.dart';

/// Entité domaine d'un événement (schéma OpenAPI `EventItem`).
@freezed
abstract class Event with _$Event {
  factory Event({
    required String id,
    required String slug,
    required String title,
    String? description,
    String? imageUrl,
    String? startAt,
    String? endAt,
    String? location,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}
