import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/profile/data/models/profile_model.dart';
import 'package:lpdv_tv/feature/profile/data/models/subscription_model.dart';
import 'package:lpdv_tv/feature/profile/data/remote_service/profile_remote_service.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';

/// Appels HTTP bruts du profil et des fonctionnalités sociales.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: ProfileRemoteService)
class ProfileRemoteServiceImpl implements ProfileRemoteService {
  ProfileRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  static List<ProfileSummaryModel> _profileSummariesFromJson(dynamic items) {
    return (items as List)
        .map(
          (item) => ProfileSummaryModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<ApiResult<MyProfileModel>> getMyProfile() async {
    return getRequest<MyProfileModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'profile',
      fromJson: (items) => MyProfileModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<ProfileSummaryModel>> updateProfile(
    UpdateProfileRequest request,
  ) async {
    return patchRequest<ProfileSummaryModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'profile',
      body: request.toJson(),
      fromJson: (items) => ProfileSummaryModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<Unit>> changePassword(ChangePasswordRequest request) async {
    return postRequest<Unit>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'profile/change-password',
      body: request.toJson(),
      fromJson: (_) => unit,
      ignoreResponseBody: true,
    );
  }

  @override
  Future<ApiResult<List<ProfileSummaryModel>>> searchMembers(
    String query,
  ) async {
    final encodedQuery = Uri(queryParameters: {'q': query}).query;
    return getRequest<List<ProfileSummaryModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'members?$encodedQuery',
      fromJson: _profileSummariesFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<PublicProfileModel>> getPublicProfile(
    String usernameOrId,
  ) async {
    return getRequest<PublicProfileModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'users/${Uri.encodeComponent(usernameOrId)}',
      fromJson: (items) => PublicProfileModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<ProfileSummaryModel>>> getFollowers(String id) async {
    return getRequest<List<ProfileSummaryModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'users/${Uri.encodeComponent(id)}/followers',
      fromJson: _profileSummariesFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<ProfileSummaryModel>>> getFollowing(String id) async {
    return getRequest<List<ProfileSummaryModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'users/${Uri.encodeComponent(id)}/following',
      fromJson: _profileSummariesFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<FollowStatusModel>> followUser(String id) async {
    return postRequest<FollowStatusModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'users/${Uri.encodeComponent(id)}/follow',
      body: const <String, dynamic>{},
      fromJson: (items) => FollowStatusModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<FollowStatusModel>> unfollowUser(String id) async {
    return deleteRequest<FollowStatusModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'users/${Uri.encodeComponent(id)}/follow',
      fromJson: (items) => FollowStatusModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<List<SubscriptionModel>>> getSubscriptions() async {
    return getRequest<List<SubscriptionModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'subscriptions',
      fromJson: (items) => (items as List)
          .map(
            (item) => SubscriptionModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<SubscriptionStatusModel>> subscribe(
    SubscriptionActionRequest request,
  ) async {
    return postRequest<SubscriptionStatusModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'subscriptions',
      body: request.toJson(),
      fromJson: (items) => SubscriptionStatusModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<SubscriptionStatusModel>> unsubscribe(
    SubscriptionActionRequest request,
  ) async {
    return deleteRequest<SubscriptionStatusModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'subscriptions',
      body: request.toJson(),
      fromJson: (items) => SubscriptionStatusModel.fromJson(items as Map<String, dynamic>),
    );
  }
}
