import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';

part 'bible_book_model.freezed.dart';
part 'bible_book_model.g.dart';

/// Modèle de données d'un livre biblique (OpenAPI `BibleBook`).
@freezed
abstract class BibleBookModel with _$BibleBookModel {
  factory BibleBookModel({
    String? book,
    int? bookOrder,
    int? versesCount,
    String? code,
    String? name,
    String? abbr,
    int? order,
    String? testament,
    String? section,
    String? sectionCode,
    int? chapters,
  }) = _BibleBookModel;

  factory BibleBookModel.fromJson(Map<String, dynamic> json) =>
      _$BibleBookModelFromJson(json);

  static BibleBook toDomain(BibleBookModel model) {
    return BibleBook(
      book: model.book.getOrEmpty(),
      bookOrder: model.bookOrder ?? 0,
      versesCount: model.versesCount ?? 0,
      code: model.code,
      name: model.name,
      abbr: model.abbr,
      order: model.order,
      testament: model.testament,
      section: model.section,
      sectionCode: model.sectionCode,
      chapters: model.chapters,
    );
  }
}
