import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_respons.freezed.dart';
part 'content_respons.g.dart';

/// Entité domaine d'un contenu du catalogue (schéma OpenAPI `Content`).
@freezed
abstract class Content with _$Content {
  factory Content({
    required String id,
    required String title,
    required String slug,
    required String type,
    String? description,
    String? body,
    ContentTranslations? translations,
    String? videoUrl,
    String? audioUrl,
    int? durationSeconds,
    String? thumbnailUrl,
    List<Subtitle>? subtitles,
    String? transcript,
    List<String>? sources,
    bool? isFeatured,
    bool? isKids,
    bool? isPublished,
    String? publishedAt,
    String? scheduledAt,
    int? viewsCount,
    Category? category,
    Intervenant? intervenant,
    List<Tag>? tags,
    Emission? emission,
    int? season,
    int? episodeNumber,
  }) = _Content;

  factory Content.fromJson(Map<String, dynamic> json) =>
      _$ContentFromJson(json);
}

@freezed
abstract class ContentTranslations with _$ContentTranslations {
  factory ContentTranslations({
    String? title,
    String? description,
    String? body,
  }) = _ContentTranslations;

  factory ContentTranslations.fromJson(Map<String, dynamic> json) =>
      _$ContentTranslationsFromJson(json);
}

@freezed
abstract class Subtitle with _$Subtitle {
  factory Subtitle({
    required String lang,
    required String label,
    required String url,
  }) = _Subtitle;

  factory Subtitle.fromJson(Map<String, dynamic> json) =>
      _$SubtitleFromJson(json);
}

@freezed
abstract class Category with _$Category {
  factory Category({
    required String id,
    required String name,
    required String slug,
    String? description,
    String? imageUrl,
    CategoryTranslations? translations,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

@freezed
abstract class CategoryTranslations with _$CategoryTranslations {
  factory CategoryTranslations({String? name, String? description}) =
      _CategoryTranslations;

  factory CategoryTranslations.fromJson(Map<String, dynamic> json) =>
      _$CategoryTranslationsFromJson(json);
}

@freezed
abstract class Intervenant with _$Intervenant {
  factory Intervenant({
    required String id,
    required String name,
    required String slug,
    String? title,
    List<String>? roles,
    String? bio,
    IntervenantTranslations? translations,
    String? photoUrl,
    String? coverUrl,
    String? email,
    String? phone,
    String? website,
    String? churchId,
    int? contentsCount,
    LibraryAuthor? libraryAuthor,
    IntervenantChurch? church,
    IntervenantSocials? socials,
  }) = _Intervenant;

  factory Intervenant.fromJson(Map<String, dynamic> json) =>
      _$IntervenantFromJson(json);
}

@freezed
abstract class IntervenantChurch with _$IntervenantChurch {
  factory IntervenantChurch({
    required String id,
    required String slug,
    required String name,
    String? description,
    String? address,
    String? city,
    String? country,
    String? pastorName,
    String? phone,
    String? email,
    String? website,
    double? latitude,
    double? longitude,
    String? photoUrl,
  }) = _IntervenantChurch;

  factory IntervenantChurch.fromJson(Map<String, dynamic> json) =>
      _$IntervenantChurchFromJson(json);
}

@freezed
abstract class IntervenantSocials with _$IntervenantSocials {
  factory IntervenantSocials({
    String? facebook,
    String? twitter,
    String? youtube,
    String? instagram,
  }) = _IntervenantSocials;

  factory IntervenantSocials.fromJson(Map<String, dynamic> json) =>
      _$IntervenantSocialsFromJson(json);
}

@freezed
abstract class IntervenantTranslations with _$IntervenantTranslations {
  factory IntervenantTranslations({String? name, String? title, String? bio}) =
      _IntervenantTranslations;

  factory IntervenantTranslations.fromJson(Map<String, dynamic> json) =>
      _$IntervenantTranslationsFromJson(json);
}

@freezed
abstract class LibraryAuthor with _$LibraryAuthor {
  factory LibraryAuthor({
    required String id,
    required String slug,
    required String name,
  }) = _LibraryAuthor;

  factory LibraryAuthor.fromJson(Map<String, dynamic> json) =>
      _$LibraryAuthorFromJson(json);
}

@freezed
abstract class Tag with _$Tag {
  factory Tag({
    required String id,
    required String name,
    required String slug,
  }) = _Tag;

  factory Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);
}

@freezed
abstract class Emission with _$Emission {
  factory Emission({
    required String id,
    required String slug,
    required String title,
    String? description,
    EmissionTranslations? translations,
    String? format,
    String? coverUrl,
    String? podcastImageUrl,
    Host? host,
    int? contentsCount,
    LibraryAuthor? libraryAuthor,
    bool? isActive,
    int? episodesCount,
    String? latestEpisodeDate,
    Category? category,
  }) = _Emission;

  factory Emission.fromJson(Map<String, dynamic> json) =>
      _$EmissionFromJson(json);
}

@freezed
abstract class EmissionTranslations with _$EmissionTranslations {
  factory EmissionTranslations({String? title, String? description}) =
      _EmissionTranslations;

  factory EmissionTranslations.fromJson(Map<String, dynamic> json) =>
      _$EmissionTranslationsFromJson(json);
}

@freezed
abstract class Host with _$Host {
  factory Host({
    required String id,
    required String name,
    required String slug,
    String? title,
    List<String>? roles,
    String? bio,
    HostTranslations? translations,
    String? photoUrl,
    String? coverUrl,
    String? email,
    String? phone,
    String? website,
    String? churchId,
    int? contentsCount,
    LibraryAuthor? libraryAuthor,
  }) = _Host;

  factory Host.fromJson(Map<String, dynamic> json) => _$HostFromJson(json);
}

@freezed
abstract class HostTranslations with _$HostTranslations {
  factory HostTranslations({String? name, String? title, String? bio}) =
      _HostTranslations;

  factory HostTranslations.fromJson(Map<String, dynamic> json) =>
      _$HostTranslationsFromJson(json);
}

/// Métadonnées de pagination retournées par `GET /contents`.
@freezed
abstract class PageMeta with _$PageMeta {
  factory PageMeta({
    required int total,
    required int page,
    required int perPage,
    required int lastPage,
  }) = _PageMeta;

  factory PageMeta.fromJson(Map<String, dynamic> json) =>
      _$PageMetaFromJson(json);
}

/// Résultat paginé de contenus.
@freezed
abstract class PageContent with _$PageContent {
  factory PageContent({required List<Content> data, required PageMeta meta}) =
      _PageContent;

  factory PageContent.fromJson(Map<String, dynamic> json) =>
      _$PageContentFromJson(json);
}

@freezed
abstract class HomeHeroSlide with _$HomeHeroSlide {
  factory HomeHeroSlide({
    required String id,
    required String title,
    required String description,
    required String image,
    required String video,
    required String cta1,
    required String cta2,
    required String ctaLink1,
    required String ctaLink2,
    required int durationSeconds,
    @Default(0) int order,
    @Default(true) bool isActive,
  }) = _HomeHeroSlide;

  factory HomeHeroSlide.fromJson(Map<String, dynamic> json) =>
      _$HomeHeroSlideFromJson(json);
}
