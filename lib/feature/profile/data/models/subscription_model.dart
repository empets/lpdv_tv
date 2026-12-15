import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/profile/domaine/entities/subscription.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

/// Modèle d'un abonnement (schéma OpenAPI `Subscription`).
@freezed
abstract class SubscriptionModel with _$SubscriptionModel {
  factory SubscriptionModel({
    required SubscriptionTargetType targetType,
    required String targetId,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  static Subscription toDomain(SubscriptionModel model) {
    return Subscription(
      targetType: model.targetType,
      targetId: model.targetId,
    );
  }
}

/// Réponse des actions d'abonnement / désabonnement.
@freezed
abstract class SubscriptionStatusModel with _$SubscriptionStatusModel {
  factory SubscriptionStatusModel({required bool subscribed}) =
      _SubscriptionStatusModel;

  factory SubscriptionStatusModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusModelFromJson(json);

  static SubscriptionStatus toDomain(SubscriptionStatusModel model) {
    return SubscriptionStatus(subscribed: model.subscribed);
  }
}
