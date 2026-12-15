// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MyProfileModel _$MyProfileModelFromJson(Map<String, dynamic> json) =>
    _MyProfileModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      username: json['username'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      coverUrl: json['coverUrl'] as String?,
      bio: json['bio'] as String?,
      phone: json['phone'] as String?,
      phone2: json['phone2'] as String?,
      birthDate: json['birthDate'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
      nationality: json['nationality'] as String?,
      churchId: json['churchId'] as String?,
      conversionDate: json['conversionDate'] as String?,
      followersCount: (json['followersCount'] as num).toInt(),
      followingCount: (json['followingCount'] as num).toInt(),
    );

Map<String, dynamic> _$MyProfileModelToJson(_MyProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'username': instance.username,
      'avatarUrl': instance.avatarUrl,
      'coverUrl': instance.coverUrl,
      'bio': instance.bio,
      'phone': instance.phone,
      'phone2': instance.phone2,
      'birthDate': instance.birthDate,
      'address': instance.address,
      'city': instance.city,
      'country': instance.country,
      'nationality': instance.nationality,
      'churchId': instance.churchId,
      'conversionDate': instance.conversionDate,
      'followersCount': instance.followersCount,
      'followingCount': instance.followingCount,
    };

_ProfileSummaryModel _$ProfileSummaryModelFromJson(Map<String, dynamic> json) =>
    _ProfileSummaryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      username: json['username'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      bio: json['bio'] as String?,
    );

Map<String, dynamic> _$ProfileSummaryModelToJson(
  _ProfileSummaryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'username': instance.username,
  'avatarUrl': instance.avatarUrl,
  'bio': instance.bio,
};

_PublicProfileModel _$PublicProfileModelFromJson(Map<String, dynamic> json) =>
    _PublicProfileModel(
      id: json['id'] as String,
      name: json['name'] as String,
      username: json['username'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      coverUrl: json['coverUrl'] as String?,
      bio: json['bio'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
      followersCount: (json['followersCount'] as num).toInt(),
      followingCount: (json['followingCount'] as num).toInt(),
      isFollowing: json['isFollowing'] as bool,
      isSelf: json['isSelf'] as bool,
    );

Map<String, dynamic> _$PublicProfileModelToJson(_PublicProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
      'avatarUrl': instance.avatarUrl,
      'coverUrl': instance.coverUrl,
      'bio': instance.bio,
      'city': instance.city,
      'country': instance.country,
      'followersCount': instance.followersCount,
      'followingCount': instance.followingCount,
      'isFollowing': instance.isFollowing,
      'isSelf': instance.isSelf,
    };

_FollowStatusModel _$FollowStatusModelFromJson(Map<String, dynamic> json) =>
    _FollowStatusModel(following: json['following'] as bool);

Map<String, dynamic> _$FollowStatusModelToJson(_FollowStatusModel instance) =>
    <String, dynamic>{'following': instance.following};
