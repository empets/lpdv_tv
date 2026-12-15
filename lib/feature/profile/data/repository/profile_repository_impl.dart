import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/profile/data/models/profile_model.dart';
import 'package:lpdv_tv/feature/profile/data/models/subscription_model.dart';
import 'package:lpdv_tv/feature/profile/data/remote_service/profile_remote_service.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/subscription.dart';
import 'package:lpdv_tv/feature/profile/domaine/repository/profile_repository.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._remoteService);

  final ProfileRemoteService _remoteService;

  @override
  Future<Either<Failure, MyProfile>> getMyProfile() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getMyProfile(),
        mapping: MyProfileModel.toDomain,
      );

  @override
  Future<Either<Failure, ProfileSummary>> updateProfile(
    UpdateProfileRequest request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.updateProfile(request),
    mapping: ProfileSummaryModel.toDomain,
  );

  @override
  Future<Either<Failure, Unit>> changePassword(
    ChangePasswordRequest request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.changePassword(request),
    mapping: (_) => unit,
  );

  @override
  Future<Either<Failure, List<ProfileSummary>>> searchMembers(String query) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.searchMembers(query),
        mapping: (models) =>
            models.map(ProfileSummaryModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, PublicProfile>> getPublicProfile(
    String usernameOrId,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.getPublicProfile(usernameOrId),
    mapping: PublicProfileModel.toDomain,
  );

  @override
  Future<Either<Failure, List<ProfileSummary>>> getFollowers(String id) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getFollowers(id),
        mapping: (models) =>
            models.map(ProfileSummaryModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, List<ProfileSummary>>> getFollowing(String id) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getFollowing(id),
        mapping: (models) =>
            models.map(ProfileSummaryModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, FollowStatus>> followUser(String id) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.followUser(id),
        mapping: FollowStatusModel.toDomain,
      );

  @override
  Future<Either<Failure, FollowStatus>> unfollowUser(String id) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.unfollowUser(id),
        mapping: FollowStatusModel.toDomain,
      );

  @override
  Future<Either<Failure, List<Subscription>>> getSubscriptions() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getSubscriptions(),
        mapping: (models) =>
            models.map(SubscriptionModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, SubscriptionStatus>> subscribe(
    SubscriptionActionRequest request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.subscribe(request),
    mapping: SubscriptionStatusModel.toDomain,
  );

  @override
  Future<Either<Failure, SubscriptionStatus>> unsubscribe(
    SubscriptionActionRequest request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.unsubscribe(request),
    mapping: SubscriptionStatusModel.toDomain,
  );
}
