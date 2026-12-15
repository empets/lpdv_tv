import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/profile/domaine/entities/subscription.dart';

part 'profile_request.freezed.dart';
part 'profile_request.g.dart';

/// Requête `POST /profile/change-password`.
@freezed
abstract class ChangePasswordRequest with _$ChangePasswordRequest {
  factory ChangePasswordRequest({
    required String currentPassword,
    required String newPassword,
  }) = _ChangePasswordRequest;

  factory ChangePasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordRequestFromJson(json);
}

/// Requête `POST /subscriptions` et `DELETE /subscriptions`.
@freezed
abstract class SubscriptionActionRequest with _$SubscriptionActionRequest {
  factory SubscriptionActionRequest({
    required SubscriptionTargetType targetType,
    required String targetId,
  }) = _SubscriptionActionRequest;

  factory SubscriptionActionRequest.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionActionRequestFromJson(json);
}
