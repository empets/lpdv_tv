// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MyProfile _$MyProfileFromJson(Map<String, dynamic> json) => _MyProfile(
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

Map<String, dynamic> _$MyProfileToJson(_MyProfile instance) =>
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

_ProfileSummary _$ProfileSummaryFromJson(Map<String, dynamic> json) =>
    _ProfileSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      username: json['username'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      bio: json['bio'] as String?,
    );

Map<String, dynamic> _$ProfileSummaryToJson(_ProfileSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
      'avatarUrl': instance.avatarUrl,
      'bio': instance.bio,
    };

_PublicProfile _$PublicProfileFromJson(Map<String, dynamic> json) =>
    _PublicProfile(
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

Map<String, dynamic> _$PublicProfileToJson(_PublicProfile instance) =>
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

_FollowStatus _$FollowStatusFromJson(Map<String, dynamic> json) =>
    _FollowStatus(following: json['following'] as bool);

Map<String, dynamic> _$FollowStatusToJson(_FollowStatus instance) =>
    <String, dynamic>{'following': instance.following};
