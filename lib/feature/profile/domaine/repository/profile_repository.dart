import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/profile.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/subscription.dart';

/// Contrat du repository profil et social.
abstract class ProfileRepository {
  /// Profil de l'utilisateur connecté (`GET /profile`).
  Future<Either<Failure, MyProfile>> getMyProfile();

  /// Mise à jour partielle du profil connecté (`PATCH /profile`).
  Future<Either<Failure, ProfileSummary>> updateProfile(
    UpdateProfileRequest request,
  );

  /// Changement du mot de passe connecté (`POST /profile/change-password`).
  Future<Either<Failure, Unit>> changePassword(ChangePasswordRequest request);

  /// Recherche de membres (`GET /members?q=...`).
  Future<Either<Failure, List<ProfileSummary>>> searchMembers(String query);

  /// Profil public d'un utilisateur (`GET /users/{usernameOrId}`).
  Future<Either<Failure, PublicProfile>> getPublicProfile(String usernameOrId);

  /// Abonnés d'un utilisateur (`GET /users/{id}/followers`).
  Future<Either<Failure, List<ProfileSummary>>> getFollowers(String id);

  /// Abonnements d'un utilisateur (`GET /users/{id}/following`).
  Future<Either<Failure, List<ProfileSummary>>> getFollowing(String id);

  /// Suivre un utilisateur (`POST /users/{id}/follow`).
  Future<Either<Failure, FollowStatus>> followUser(String id);

  /// Ne plus suivre un utilisateur (`DELETE /users/{id}/follow`).
  Future<Either<Failure, FollowStatus>> unfollowUser(String id);

  /// Abonnements de l'utilisateur connecté (`GET /subscriptions`).
  Future<Either<Failure, List<Subscription>>> getSubscriptions();

  /// S'abonner à une cible (`POST /subscriptions`).
  Future<Either<Failure, SubscriptionStatus>> subscribe(
    SubscriptionActionRequest request,
  );

  /// Se désabonner d'une cible (`DELETE /subscriptions`).
  Future<Either<Failure, SubscriptionStatus>> unsubscribe(
    SubscriptionActionRequest request,
  );
}
