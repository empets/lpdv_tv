import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/signed_download.dart';

part 'signed_download_model.freezed.dart';
part 'signed_download_model.g.dart';

/// Modèle d'un lien de téléchargement signé (schéma `SignedDownload`).
@freezed
abstract class SignedDownloadModel with _$SignedDownloadModel {
  factory SignedDownloadModel({String? url, num? expiresIn}) =
      _SignedDownloadModel;

  factory SignedDownloadModel.fromJson(Map<String, dynamic> json) =>
      _$SignedDownloadModelFromJson(json);

  static SignedDownload toDomain(SignedDownloadModel model) {
    return SignedDownload(
      url: model.url.getOrEmpty(),
      expiresIn: model.expiresIn?.toInt() ?? 0,
    );
  }
}
