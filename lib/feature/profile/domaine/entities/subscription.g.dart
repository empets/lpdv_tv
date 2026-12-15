// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Subscription _$SubscriptionFromJson(Map<String, dynamic> json) =>
    _Subscription(
      targetType: $enumDecode(
        _$SubscriptionTargetTypeEnumMap,
        json['targetType'],
      ),
      targetId: json['targetId'] as String,
    );

Map<String, dynamic> _$SubscriptionToJson(_Subscription instance) =>
    <String, dynamic>{
      'targetType': _$SubscriptionTargetTypeEnumMap[instance.targetType]!,
      'targetId': instance.targetId,
    };

const _$SubscriptionTargetTypeEnumMap = {
  SubscriptionTargetType.intervenant: 'intervenant',
  SubscriptionTargetType.category: 'category',
};

_SubscriptionStatus _$SubscriptionStatusFromJson(Map<String, dynamic> json) =>
    _SubscriptionStatus(subscribed: json['subscribed'] as bool);

Map<String, dynamic> _$SubscriptionStatusToJson(_SubscriptionStatus instance) =>
    <String, dynamic>{'subscribed': instance.subscribed};
