// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LiveChatMessageModel _$LiveChatMessageModelFromJson(
  Map<String, dynamic> json,
) => _LiveChatMessageModel(
  id: json['id'] as String,
  liveId: json['liveId'] as String,
  userId: json['userId'] as String,
  userName: json['userName'] as String,
  body: json['body'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$LiveChatMessageModelToJson(
  _LiveChatMessageModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'liveId': instance.liveId,
  'userId': instance.userId,
  'userName': instance.userName,
  'body': instance.body,
  'createdAt': instance.createdAt,
};
