import 'package:freezed_annotation/freezed_annotation.dart';

part 'signed_download.freezed.dart';
part 'signed_download.g.dart';

/// Lien de téléchargement signé retourné par `GET /books/{id}/download`.
@freezed
abstract class SignedDownload with _$SignedDownload {
  factory SignedDownload({required String url, required int expiresIn}) =
      _SignedDownload;

  factory SignedDownload.fromJson(Map<String, dynamic> json) =>
      _$SignedDownloadFromJson(json);
}
