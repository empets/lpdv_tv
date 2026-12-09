import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';

part 'authen_model.freezed.dart';
part 'authen_model.g.dart';

@freezed
abstract class AuthRegisterResponsModel with _$AuthRegisterResponsModel {
  factory AuthRegisterResponsModel({
    required String? accessToken,
    required String? refreshToken,
    required AuthRegisterUserResponsModel user,
  }) = _AuthRegisterResponsModel;

  factory AuthRegisterResponsModel.fromJson(Map<String, dynamic> json) =>
      _$AuthRegisterResponsModelFromJson(json);

  static AuthRegisterRespons toDomain(AuthRegisterResponsModel model) {
    return AuthRegisterRespons(
      accessToken: model.accessToken.getOrEmpty(),
      refreshToken: model.refreshToken.getOrEmpty(),
      user: AuthRegisterUserResponsModel.toDomain(model.user),
    );
  }
}

@freezed
abstract class AuthRegisterUserResponsModel
    with _$AuthRegisterUserResponsModel {
  factory AuthRegisterUserResponsModel({
    required String? id,
    required String? name,
    required String? email,
    required String? username,
    required String? avatarUrl,
    required List<String>? roles,
  }) = _AuthRegisterUserResponsModel;

  factory AuthRegisterUserResponsModel.fromJson(Map<String, dynamic> json) =>
      _$AuthRegisterUserResponsModelFromJson(json);

  static AuthRegisterUserRespons toDomain(AuthRegisterUserResponsModel model) {
    return AuthRegisterUserRespons(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      email: model.email.getOrEmpty(),
      username: model.username.getOrEmpty(),
      avatarUrl: model.avatarUrl.getOrEmpty(),
      roles: model.roles ?? [],
    );
  }
}

/// Conversion vers les entités du domaine (hors classe `freezed` : une méthode
/// déclarée dans la classe abstraite devrait être réimplémentée par le code
/// généré).

@freezed
abstract class AuthLoginResponsModel with _$AuthLoginResponsModel {
  factory AuthLoginResponsModel({
    required String? accessToken,
    required String? refreshToken,
  }) = _AuthLoginResponsModel;

  factory AuthLoginResponsModel.fromJson(Map<String, dynamic> json) =>
      _$AuthLoginResponsModelFromJson(json);

  static AuthLoginRespons toDomain(AuthLoginResponsModel model) {
    return AuthLoginRespons(
      accessToken: model.accessToken.getOrEmpty(),
      refreshToken: model.refreshToken.getOrEmpty(),
    );
  }
}
