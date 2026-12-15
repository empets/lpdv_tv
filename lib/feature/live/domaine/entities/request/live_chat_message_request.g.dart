// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_chat_message_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LiveChatMessageRequest _$LiveChatMessageRequestFromJson(
  Map<String, dynamic> json,
) => _LiveChatMessageRequest(
  liveId: json['liveId'] as String,
  body: json['body'] as String,
);

Map<String, dynamic> _$LiveChatMessageRequestToJson(
  _LiveChatMessageRequest instance,
) => <String, dynamic>{'liveId': instance.liveId, 'body': instance.body};
