import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_request.freezed.dart';
part 'auth_request.g.dart';

@freezed
abstract class RequestAuthRegister with _$RequestAuthRegister {
  factory RequestAuthRegister({
    required String name,
    required String email,
    required String password,
    @Default("") String phone,
    @Default("") String birthDate,
    @Default("") String city,
    @Default("") String country,
    @Default("") String churchId,
    @Default("") String conversionDate,
  }) = _RequestAuthRegister;

  factory RequestAuthRegister.fromJson(Map<String, dynamic> json) =>
      _$RequestAuthRegisterFromJson(json);
}
