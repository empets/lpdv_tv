// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signed_download_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignedDownloadModel _$SignedDownloadModelFromJson(Map<String, dynamic> json) =>
    _SignedDownloadModel(
      url: json['url'] as String?,
      expiresIn: json['expiresIn'] as num?,
    );

Map<String, dynamic> _$SignedDownloadModelToJson(
  _SignedDownloadModel instance,
) => <String, dynamic>{'url': instance.url, 'expiresIn': instance.expiresIn};
