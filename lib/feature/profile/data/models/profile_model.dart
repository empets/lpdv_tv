import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

/// Modèle de données du profil connecté (schéma OpenAPI `MyProfile`).
@freezed
abstract class MyProfileModel with _$MyProfileModel {
  factory MyProfileModel({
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
  }) = _MyProfileModel;

  factory MyProfileModel.fromJson(Map<String, dynamic> json) =>
      _$MyProfileModelFromJson(json);

  static MyProfile toDomain(MyProfileModel model) {
    return MyProfile(
      id: model.id,
      name: model.name,
      email: model.email,
      username: model.username,
      avatarUrl: model.avatarUrl,
      coverUrl: model.coverUrl,
      bio: model.bio,
      phone: model.phone,
      phone2: model.phone2,
      birthDate: model.birthDate,
      address: model.address,
      city: model.city,
      country: model.country,
      nationality: model.nationality,
      churchId: model.churchId,
      conversionDate: model.conversionDate,
      followersCount: model.followersCount,
      followingCount: model.followingCount,
    );
  }
}

/// Modèle résumé d'un profil (schéma OpenAPI `ProfileSummary`).
@freezed
abstract class ProfileSummaryModel with _$ProfileSummaryModel {
  factory ProfileSummaryModel({
    required String id,
    required String name,
    String? username,
    String? avatarUrl,
    String? bio,
  }) = _ProfileSummaryModel;

  factory ProfileSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileSummaryModelFromJson(json);

  static ProfileSummary toDomain(ProfileSummaryModel model) {
    return ProfileSummary(
      id: model.id,
      name: model.name,
      username: model.username,
      avatarUrl: model.avatarUrl,
      bio: model.bio,
    );
  }
}

/// Modèle de profil public (schéma OpenAPI `PublicProfile`).
@freezed
abstract class PublicProfileModel with _$PublicProfileModel {
  factory PublicProfileModel({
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
  }) = _PublicProfileModel;

  factory PublicProfileModel.fromJson(Map<String, dynamic> json) =>
      _$PublicProfileModelFromJson(json);

  static PublicProfile toDomain(PublicProfileModel model) {
    return PublicProfile(
      id: model.id,
      name: model.name,
      username: model.username,
      avatarUrl: model.avatarUrl,
      coverUrl: model.coverUrl,
      bio: model.bio,
      city: model.city,
      country: model.country,
      followersCount: model.followersCount,
      followingCount: model.followingCount,
      isFollowing: model.isFollowing,
      isSelf: model.isSelf,
    );
  }
}

/// Réponse des actions suivre / ne plus suivre.
@freezed
abstract class FollowStatusModel with _$FollowStatusModel {
  factory FollowStatusModel({required bool following}) = _FollowStatusModel;

  factory FollowStatusModel.fromJson(Map<String, dynamic> json) =>
      _$FollowStatusModelFromJson(json);

  static FollowStatus toDomain(FollowStatusModel model) {
    return FollowStatus(following: model.following);
  }
}
