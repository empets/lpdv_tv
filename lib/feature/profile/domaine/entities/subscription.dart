import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription.freezed.dart';
part 'subscription.g.dart';

/// Type de cible d'un abonnement.
enum SubscriptionTargetType { intervenant, category }

/// Abonnement de l'utilisateur connecté (schéma OpenAPI `Subscription`).
@freezed
abstract class Subscription with _$Subscription {
  factory Subscription({
    required SubscriptionTargetType targetType,
    required String targetId,
  }) = _Subscription;

  factory Subscription.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionFromJson(json);
}

/// État d'abonnement retourné par les actions subscribe / unsubscribe.
@freezed
abstract class SubscriptionStatus with _$SubscriptionStatus {
  factory SubscriptionStatus({required bool subscribed}) = _SubscriptionStatus;

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusFromJson(json);
}
