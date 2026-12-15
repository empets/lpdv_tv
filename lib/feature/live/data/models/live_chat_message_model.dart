import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';

part 'live_chat_message_model.freezed.dart';
part 'live_chat_message_model.g.dart';

/// Modèle de données d'un message de chat (schéma OpenAPI `LiveChatMessage`).
@freezed
abstract class LiveChatMessageModel with _$LiveChatMessageModel {
  factory LiveChatMessageModel({
    required String id,
    required String liveId,
    required String userId,
    required String userName,
    required String body,
    required String createdAt,
  }) = _LiveChatMessageModel;

  factory LiveChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$LiveChatMessageModelFromJson(json);

  static LiveChatMessage toDomain(LiveChatMessageModel model) {
    return LiveChatMessage(
      id: model.id,
      liveId: model.liveId,
      userId: model.userId,
      userName: model.userName,
      body: model.body,
      createdAt: model.createdAt,
    );
  }
}
