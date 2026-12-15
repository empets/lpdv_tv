// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChangePasswordRequest _$ChangePasswordRequestFromJson(
  Map<String, dynamic> json,
) => _ChangePasswordRequest(
  currentPassword: json['currentPassword'] as String,
  newPassword: json['newPassword'] as String,
);

Map<String, dynamic> _$ChangePasswordRequestToJson(
  _ChangePasswordRequest instance,
) => <String, dynamic>{
  'currentPassword': instance.currentPassword,
  'newPassword': instance.newPassword,
};

_SubscriptionActionRequest _$SubscriptionActionRequestFromJson(
  Map<String, dynamic> json,
) => _SubscriptionActionRequest(
  targetType: $enumDecode(_$SubscriptionTargetTypeEnumMap, json['targetType']),
  targetId: json['targetId'] as String,
);

Map<String, dynamic> _$SubscriptionActionRequestToJson(
  _SubscriptionActionRequest instance,
) => <String, dynamic>{
  'targetType': _$SubscriptionTargetTypeEnumMap[instance.targetType]!,
  'targetId': instance.targetId,
};

const _$SubscriptionTargetTypeEnumMap = {
  SubscriptionTargetType.intervenant: 'intervenant',
  SubscriptionTargetType.category: 'category',
};
