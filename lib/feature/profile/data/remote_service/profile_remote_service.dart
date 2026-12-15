import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/profile/data/models/profile_model.dart';
import 'package:lpdv_tv/feature/profile/data/models/subscription_model.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';

/// Appels HTTP bruts du profil et des fonctionnalités sociales.
abstract class ProfileRemoteService {
  /// `GET /profile`.
  Future<ApiResult<MyProfileModel>> getMyProfile();

  /// `PATCH /profile`.
  Future<ApiResult<ProfileSummaryModel>> updateProfile(
    UpdateProfileRequest request,
  );

  /// `POST /profile/change-password`.
  Future<ApiResult<Unit>> changePassword(ChangePasswordRequest request);

  /// `GET /members?q=...`.
  Future<ApiResult<List<ProfileSummaryModel>>> searchMembers(String query);

  /// `GET /users/{usernameOrId}`.
  Future<ApiResult<PublicProfileModel>> getPublicProfile(String usernameOrId);

  /// `GET /users/{id}/followers`.
  Future<ApiResult<List<ProfileSummaryModel>>> getFollowers(String id);

  /// `GET /users/{id}/following`.
  Future<ApiResult<List<ProfileSummaryModel>>> getFollowing(String id);

  /// `POST /users/{id}/follow`.
  Future<ApiResult<FollowStatusModel>> followUser(String id);

  /// `DELETE /users/{id}/follow`.
  Future<ApiResult<FollowStatusModel>> unfollowUser(String id);

  /// `GET /subscriptions`.
  Future<ApiResult<List<SubscriptionModel>>> getSubscriptions();

  /// `POST /subscriptions`.
  Future<ApiResult<SubscriptionStatusModel>> subscribe(
    SubscriptionActionRequest request,
  );

  /// `DELETE /subscriptions`.
  Future<ApiResult<SubscriptionStatusModel>> unsubscribe(
    SubscriptionActionRequest request,
  );
}
