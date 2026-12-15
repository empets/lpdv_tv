import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_chat_message_request.freezed.dart';
part 'live_chat_message_request.g.dart';

/// Requête `POST /livestreams/{id}/chat` (schéma OpenAPI `SendChatDto`).
@freezed
abstract class LiveChatMessageRequest with _$LiveChatMessageRequest {
  factory LiveChatMessageRequest({
    required String liveId,
    required String body,
  }) = _LiveChatMessageRequest;

  factory LiveChatMessageRequest.fromJson(Map<String, dynamic> json) =>
      _$LiveChatMessageRequestFromJson(json);
}
