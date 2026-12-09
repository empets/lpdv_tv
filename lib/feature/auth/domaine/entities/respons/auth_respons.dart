import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_respons.freezed.dart';
part 'auth_respons.g.dart';

@freezed
abstract class AuthRegisterRespons with _$AuthRegisterRespons {
  factory AuthRegisterRespons({
    required String accessToken,
    required String refreshToken,
    required AuthRegisterUserRespons user,
  }) = _AuthRegisterRespons;

  factory AuthRegisterRespons.fromJson(Map<String, dynamic> json) =>
      _$AuthRegisterResponsFromJson(json);
}

@freezed
abstract class AuthRegisterUserRespons with _$AuthRegisterUserRespons {
  factory AuthRegisterUserRespons({
    required String id,
    required String name,
    required String email,
    required String username,
    required String avatarUrl,
    required List<String> roles,
  }) = _AuthRegisterUserRespons;

  factory AuthRegisterUserRespons.fromJson(Map<String, dynamic> json) =>
      _$AuthRegisterUserResponsFromJson(json);
}

@freezed
abstract class AuthLoginRespons with _$AuthLoginRespons {
  factory AuthLoginRespons({
    required String accessToken,
    required String refreshToken,
  }) = _AuthLoginRespons;

  factory AuthLoginRespons.fromJson(Map<String, dynamic> json) =>
      _$AuthLoginResponsFromJson(json);
}
