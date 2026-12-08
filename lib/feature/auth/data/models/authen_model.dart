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
}

/// Conversion vers les entités du domaine (hors classe `freezed` : une méthode
/// déclarée dans la classe abstraite devrait être réimplémentée par le code
/// généré).
extension AuthRegisterResponsModelExt on AuthRegisterResponsModel {
  AuthRegisterRespons toDomain() {
    return AuthRegisterRespons(
      accessToken: accessToken.getOrEmpty(),
      refreshToken: refreshToken.getOrEmpty(),
      user: user.toDomain(),
    );
  }
}

extension AuthRegisterUserResponsModelExt on AuthRegisterUserResponsModel {
  AuthRegisterUserRespons toDomain() {
    return AuthRegisterUserRespons(
      id: id.getOrEmpty(),
      name: name.getOrEmpty(),
      email: email.getOrEmpty(),
      username: username.getOrEmpty(),
      avatarUrl: avatarUrl.getOrEmpty(),
      roles: roles ?? [],
    );
  }
}
