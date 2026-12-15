import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

/// Profil de l'utilisateur connecté (schéma OpenAPI `MyProfile`).
@freezed
abstract class MyProfile with _$MyProfile {
  factory MyProfile({
    required String id,
    required String name,
    required String email,
    String? username,
    String? avatarUrl,
    String? coverUrl,
    String? bio,
    String? phone,
    String? phone2,
    String? birthDate,
    String? address,
    String? city,
    String? country,
    String? nationality,
    String? churchId,
    String? conversionDate,
    required int followersCount,
    required int followingCount,
  }) = _MyProfile;

  factory MyProfile.fromJson(Map<String, dynamic> json) =>
      _$MyProfileFromJson(json);
}

/// Résumé d'un profil (schéma OpenAPI `ProfileSummary`).
@freezed
abstract class ProfileSummary with _$ProfileSummary {
  factory ProfileSummary({
    required String id,
    required String name,
    String? username,
    String? avatarUrl,
    String? bio,
  }) = _ProfileSummary;

  factory ProfileSummary.fromJson(Map<String, dynamic> json) =>
      _$ProfileSummaryFromJson(json);
}

/// Profil public d'un utilisateur (schéma OpenAPI `PublicProfile`).
@freezed
abstract class PublicProfile with _$PublicProfile {
  factory PublicProfile({
    required String id,
    required String name,
    String? username,
    String? avatarUrl,
    String? coverUrl,
    String? bio,
    String? city,
    String? country,
    required int followersCount,
    required int followingCount,
    required bool isFollowing,
    required bool isSelf,
  }) = _PublicProfile;

  factory PublicProfile.fromJson(Map<String, dynamic> json) =>
      _$PublicProfileFromJson(json);
}

/// État de suivi retourné par les actions follow / unfollow.
@freezed
abstract class FollowStatus with _$FollowStatus {
  factory FollowStatus({required bool following}) = _FollowStatus;

  factory FollowStatus.fromJson(Map<String, dynamic> json) =>
      _$FollowStatusFromJson(json);
}
