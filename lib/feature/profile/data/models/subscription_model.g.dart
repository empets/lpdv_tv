// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    _SubscriptionModel(
      targetType: $enumDecode(
        _$SubscriptionTargetTypeEnumMap,
        json['targetType'],
      ),
      targetId: json['targetId'] as String,
    );

Map<String, dynamic> _$SubscriptionModelToJson(_SubscriptionModel instance) =>
    <String, dynamic>{
      'targetType': _$SubscriptionTargetTypeEnumMap[instance.targetType]!,
      'targetId': instance.targetId,
    };

const _$SubscriptionTargetTypeEnumMap = {
  SubscriptionTargetType.intervenant: 'intervenant',
  SubscriptionTargetType.category: 'category',
};

_SubscriptionStatusModel _$SubscriptionStatusModelFromJson(
  Map<String, dynamic> json,
) => _SubscriptionStatusModel(subscribed: json['subscribed'] as bool);

Map<String, dynamic> _$SubscriptionStatusModelToJson(
  _SubscriptionStatusModel instance,
) => <String, dynamic>{'subscribed': instance.subscribed};
