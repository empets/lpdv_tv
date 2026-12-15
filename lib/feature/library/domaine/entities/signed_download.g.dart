// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signed_download.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignedDownload _$SignedDownloadFromJson(Map<String, dynamic> json) =>
    _SignedDownload(
      url: json['url'] as String,
      expiresIn: (json['expiresIn'] as num).toInt(),
    );

Map<String, dynamic> _$SignedDownloadToJson(_SignedDownload instance) =>
    <String, dynamic>{'url': instance.url, 'expiresIn': instance.expiresIn};
