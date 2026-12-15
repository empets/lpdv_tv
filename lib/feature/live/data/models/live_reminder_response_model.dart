import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_reminder_response_model.freezed.dart';
part 'live_reminder_response_model.g.dart';

/// Réponse de `POST /livestreams/{id}/remind` : `{ reminded: boolean }`.
@freezed
abstract class LiveReminderResponseModel with _$LiveReminderResponseModel {
  factory LiveReminderResponseModel({required bool reminded}) =
      _LiveReminderResponseModel;

  factory LiveReminderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LiveReminderResponseModelFromJson(json);
}
