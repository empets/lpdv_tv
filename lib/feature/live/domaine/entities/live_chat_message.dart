import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_chat_message.freezed.dart';

/// Entité domaine d'un message du chat d'un direct (schéma `LiveChatMessage`).
@freezed
abstract class LiveChatMessage with _$LiveChatMessage {
  factory LiveChatMessage({
    required String id,
    required String liveId,
    required String userId,
    required String userName,
    required String body,
    required String createdAt,
  }) = _LiveChatMessage;
}
