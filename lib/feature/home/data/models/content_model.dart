import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

part 'content_model.freezed.dart';
part 'content_model.g.dart';

/// Modèle de données du catalogue (schéma OpenAPI `Content`).
@freezed
abstract class ContentModel with _$ContentModel {
  factory ContentModel({
    String? id,
    String? title,
    String? slug,
    String? type,
    String? description,
    String? body,
    ContentTranslationsModel? translations,
    String? videoUrl,
    String? audioUrl,
    int? durationSeconds,
    String? thumbnailUrl,
    List<SubtitleModel>? subtitles,
    String? transcript,
    List<String>? sources,
    bool? isFeatured,
    bool? isKids,
    bool? isPublished,
    String? publishedAt,
    String? scheduledAt,
    int? viewsCount,
    CategoryModel? category,
    IntervenantModel? intervenant,
    List<TagModel>? tags,
    EmissionModel? emission,
    int? season,
    int? episodeNumber,
  }) = _ContentModel;

  factory ContentModel.fromJson(Map<String, dynamic> json) =>
      _$ContentModelFromJson(json);

  /// Conversion vers l'entité de domaine.
  static Content toDomain(ContentModel model) {
    return Content(
      id: model.id.getOrEmpty(),
      title: model.title.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      type: model.type.getOrEmpty(),
      description: model.description,
      body: model.body,
      translations: model.translations != null
          ? ContentTranslationsModel.toDomain(model.translations!)
          : null,
      videoUrl: model.videoUrl,
      audioUrl: model.audioUrl,
      durationSeconds: model.durationSeconds,
      thumbnailUrl: model.thumbnailUrl,
      subtitles: model.subtitles
          ?.map((e) => SubtitleModel.toDomain(e))
          .toList(),
      transcript: model.transcript,
      sources: model.sources,
      isFeatured: model.isFeatured,
      isKids: model.isKids,
      isPublished: model.isPublished,
      publishedAt: model.publishedAt,
      scheduledAt: model.scheduledAt,
      viewsCount: model.viewsCount,
      category: model.category != null
          ? CategoryModel.toDomain(model.category!)
          : null,
      intervenant: model.intervenant != null
          ? IntervenantModel.toDomain(model.intervenant!)
          : null,
      tags: model.tags?.map((e) => TagModel.toDomain(e)).toList(),
      emission: model.emission != null
          ? EmissionModel.toDomain(model.emission!)
          : null,
      season: model.season,
      episodeNumber: model.episodeNumber,
    );
  }
}

@freezed
abstract class ContentTranslationsModel with _$ContentTranslationsModel {
  factory ContentTranslationsModel({
    String? title,
    String? description,
    String? body,
  }) = _ContentTranslationsModel;

  factory ContentTranslationsModel.fromJson(Map<String, dynamic> json) =>
      _$ContentTranslationsModelFromJson(json);

  static ContentTranslations toDomain(ContentTranslationsModel model) {
    return ContentTranslations(
      title: model.title,
      description: model.description,
      body: model.body,
    );
  }
}

@freezed
abstract class SubtitleModel with _$SubtitleModel {
  factory SubtitleModel({String? lang, String? label, String? url}) =
      _SubtitleModel;

  factory SubtitleModel.fromJson(Map<String, dynamic> json) =>
      _$SubtitleModelFromJson(json);

  static Subtitle toDomain(SubtitleModel model) {
    return Subtitle(
      lang: model.lang.getOrEmpty(),
      label: model.label.getOrEmpty(),
      url: model.url.getOrEmpty(),
    );
  }
}

@freezed
abstract class CategoryModel with _$CategoryModel {
  factory CategoryModel({
    String? id,
    String? name,
    String? slug,
    String? description,
    String? imageUrl,
    CategoryTranslationsModel? translations,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  static Category toDomain(CategoryModel model) {
    return Category(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      description: model.description,
      imageUrl: model.imageUrl,
      translations: model.translations != null
          ? CategoryTranslationsModel.toDomain(model.translations!)
          : null,
    );
  }
}

@freezed
abstract class CategoryTranslationsModel with _$CategoryTranslationsModel {
  factory CategoryTranslationsModel({String? name, String? description}) =
      _CategoryTranslationsModel;

  factory CategoryTranslationsModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryTranslationsModelFromJson(json);

  static CategoryTranslations toDomain(CategoryTranslationsModel model) {
    return CategoryTranslations(
      name: model.name,
      description: model.description,
    );
  }
}

@freezed
abstract class IntervenantModel with _$IntervenantModel {
  factory IntervenantModel({
    String? id,
    String? name,
    String? slug,
    String? title,
    List<String>? roles,
    String? bio,
    IntervenantTranslationsModel? translations,
    String? photoUrl,
    String? coverUrl,
    String? email,
    String? phone,
    String? website,
    String? churchId,
    int? contentsCount,
    LibraryAuthorModel? libraryAuthor,
    IntervenantChurchModel? church,
    IntervenantSocialsModel? socials,
  }) = _IntervenantModel;

  factory IntervenantModel.fromJson(Map<String, dynamic> json) =>
      _$IntervenantModelFromJson(json);

  static Intervenant toDomain(IntervenantModel model) {
    return Intervenant(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title,
      roles: model.roles,
      bio: model.bio,
      translations: model.translations != null
          ? IntervenantTranslationsModel.toDomain(model.translations!)
          : null,
      photoUrl: model.photoUrl,
      coverUrl: model.coverUrl,
      email: model.email,
      phone: model.phone,
      website: model.website,
      churchId: model.churchId,
      contentsCount: model.contentsCount,
      libraryAuthor: model.libraryAuthor != null
          ? LibraryAuthorModel.toDomain(model.libraryAuthor!)
          : null,
      church: model.church != null
          ? IntervenantChurchModel.toDomain(model.church!)
          : null,
      socials: model.socials != null
          ? IntervenantSocialsModel.toDomain(model.socials!)
          : null,
    );
  }
}

@freezed
abstract class IntervenantChurchModel with _$IntervenantChurchModel {
  factory IntervenantChurchModel({
    String? id,
    String? slug,
    String? name,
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
  }) = _IntervenantChurchModel;

  factory IntervenantChurchModel.fromJson(Map<String, dynamic> json) =>
      _$IntervenantChurchModelFromJson(json);

  static IntervenantChurch toDomain(IntervenantChurchModel model) {
    return IntervenantChurch(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      name: model.name.getOrEmpty(),
      description: model.description,
      address: model.address,
      city: model.city,
      country: model.country,
      pastorName: model.pastorName,
      phone: model.phone,
      email: model.email,
      website: model.website,
      latitude: model.latitude,
      longitude: model.longitude,
      photoUrl: model.photoUrl,
    );
  }
}

@freezed
abstract class IntervenantSocialsModel with _$IntervenantSocialsModel {
  factory IntervenantSocialsModel({
    String? facebook,
    String? twitter,
    String? youtube,
    String? instagram,
  }) = _IntervenantSocialsModel;

  factory IntervenantSocialsModel.fromJson(Map<String, dynamic> json) =>
      _$IntervenantSocialsModelFromJson(json);

  static IntervenantSocials toDomain(IntervenantSocialsModel model) {
    return IntervenantSocials(
      facebook: model.facebook,
      twitter: model.twitter,
      youtube: model.youtube,
      instagram: model.instagram,
    );
  }
}

@freezed
abstract class IntervenantTranslationsModel
    with _$IntervenantTranslationsModel {
  factory IntervenantTranslationsModel({
    String? name,
    String? title,
    String? bio,
  }) = _IntervenantTranslationsModel;

  factory IntervenantTranslationsModel.fromJson(Map<String, dynamic> json) =>
      _$IntervenantTranslationsModelFromJson(json);

  static IntervenantTranslations toDomain(IntervenantTranslationsModel model) {
    return IntervenantTranslations(
      name: model.name,
      title: model.title,
      bio: model.bio,
    );
  }
}

@freezed
abstract class LibraryAuthorModel with _$LibraryAuthorModel {
  factory LibraryAuthorModel({String? id, String? slug, String? name}) =
      _LibraryAuthorModel;

  factory LibraryAuthorModel.fromJson(Map<String, dynamic> json) =>
      _$LibraryAuthorModelFromJson(json);

  static LibraryAuthor toDomain(LibraryAuthorModel model) {
    return LibraryAuthor(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      name: model.name.getOrEmpty(),
    );
  }
}

@freezed
abstract class TagModel with _$TagModel {
  factory TagModel({String? id, String? name, String? slug}) = _TagModel;

  factory TagModel.fromJson(Map<String, dynamic> json) =>
      _$TagModelFromJson(json);

  static Tag toDomain(TagModel model) {
    return Tag(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
    );
  }
}

@freezed
abstract class EmissionModel with _$EmissionModel {
  factory EmissionModel({
    String? id,
    String? slug,
    String? title,
    String? description,
    EmissionTranslationsModel? translations,
    String? format,
    String? coverUrl,
    String? podcastImageUrl,
    HostModel? host,
    int? contentsCount,
    LibraryAuthorModel? libraryAuthor,
    bool? isActive,
    int? episodesCount,
    String? latestEpisodeDate,
    CategoryModel? category,
  }) = _EmissionModel;

  factory EmissionModel.fromJson(Map<String, dynamic> json) =>
      _$EmissionModelFromJson(json);

  static Emission toDomain(EmissionModel model) {
    return Emission(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title.getOrEmpty(),
      description: model.description,
      translations: model.translations != null
          ? EmissionTranslationsModel.toDomain(model.translations!)
          : null,
      format: model.format,
      coverUrl: model.coverUrl,
      podcastImageUrl: model.podcastImageUrl,
      host: model.host != null ? HostModel.toDomain(model.host!) : null,
      contentsCount: model.contentsCount,
      libraryAuthor: model.libraryAuthor != null
          ? LibraryAuthorModel.toDomain(model.libraryAuthor!)
          : null,
      isActive: model.isActive,
      episodesCount: model.episodesCount,
      latestEpisodeDate: model.latestEpisodeDate,
      category: model.category != null
          ? CategoryModel.toDomain(model.category!)
          : null,
    );
  }
}

@freezed
abstract class EmissionTranslationsModel with _$EmissionTranslationsModel {
  factory EmissionTranslationsModel({String? title, String? description}) =
      _EmissionTranslationsModel;

  factory EmissionTranslationsModel.fromJson(Map<String, dynamic> json) =>
      _$EmissionTranslationsModelFromJson(json);

  static EmissionTranslations toDomain(EmissionTranslationsModel model) {
    return EmissionTranslations(
      title: model.title,
      description: model.description,
    );
  }
}

@freezed
abstract class HostModel with _$HostModel {
  factory HostModel({
    String? id,
    String? name,
    String? slug,
    String? title,
    List<String>? roles,
    String? bio,
    HostTranslationsModel? translations,
    String? photoUrl,
    String? coverUrl,
    String? email,
    String? phone,
    String? website,
    String? churchId,
    int? contentsCount,
    LibraryAuthorModel? libraryAuthor,
  }) = _HostModel;

  factory HostModel.fromJson(Map<String, dynamic> json) =>
      _$HostModelFromJson(json);

  static Host toDomain(HostModel model) {
    return Host(
      id: model.id.getOrEmpty(),
      name: model.name.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title,
      roles: model.roles,
      bio: model.bio,
      translations: model.translations != null
          ? HostTranslationsModel.toDomain(model.translations!)
          : null,
      photoUrl: model.photoUrl,
      coverUrl: model.coverUrl,
      email: model.email,
      phone: model.phone,
      website: model.website,
      churchId: model.churchId,
      contentsCount: model.contentsCount,
      libraryAuthor: model.libraryAuthor != null
          ? LibraryAuthorModel.toDomain(model.libraryAuthor!)
          : null,
    );
  }
}

@freezed
abstract class HostTranslationsModel with _$HostTranslationsModel {
  factory HostTranslationsModel({String? name, String? title, String? bio}) =
      _HostTranslationsModel;

  factory HostTranslationsModel.fromJson(Map<String, dynamic> json) =>
      _$HostTranslationsModelFromJson(json);

  static HostTranslations toDomain(HostTranslationsModel model) {
    return HostTranslations(
      name: model.name,
      title: model.title,
      bio: model.bio,
    );
  }
}

@freezed
abstract class PageMetaModel with _$PageMetaModel {
  factory PageMetaModel({
    required int total,
    required int page,
    required int perPage,
    required int lastPage,
  }) = _PageMetaModel;

  factory PageMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PageMetaModelFromJson(json);

  static PageMeta toDomain(PageMetaModel model) {
    return PageMeta(
      total: model.total,
      page: model.page,
      perPage: model.perPage,
      lastPage: model.lastPage,
    );
  }
}

@freezed
abstract class PageContentModel with _$PageContentModel {
  factory PageContentModel({
    required List<ContentModel> data,
    required PageMetaModel meta,
  }) = _PageContentModel;

  factory PageContentModel.fromJson(Map<String, dynamic> json) =>
      _$PageContentModelFromJson(json);

  static PageContent toDomain(PageContentModel model) {
    return PageContent(
      data: model.data.map((e) => ContentModel.toDomain(e)).toList(),
      meta: PageMetaModel.toDomain(model.meta),
    );
  }
}

@freezed
abstract class HomeHeroSlideModel with _$HomeHeroSlideModel {
  factory HomeHeroSlideModel({
    required String? id,
    required String? title,
    required String? description,
    @JsonKey(name: 'imageUrl') required String? image,
    @JsonKey(name: 'videoUrl') required String? video,
    @JsonKey(name: 'cta1Label') required String? cta1,
    @JsonKey(name: 'cta2Label') required String? cta2,
    @JsonKey(name: 'cta1Link') required String? ctaLink1,
    @JsonKey(name: 'cta2Link') required String? ctaLink2,
    required int? durationSeconds,
    required int? order,
    required bool? isActive,
  }) = _HomeHeroSlideModel;

  factory HomeHeroSlideModel.fromJson(Map<String, dynamic> json) =>
      _$HomeHeroSlideModelFromJson(json);

  static HomeHeroSlide toDomain(HomeHeroSlideModel model) {
    return HomeHeroSlide(
      id: model.id.getOrEmpty(),
      title: model.title.getOrEmpty(),
      description: model.description.getOrEmpty(),
      image: model.image.getOrEmpty(),
      video: model.video.getOrEmpty(),
      cta1: model.cta1.getOrEmpty(),
      cta2: model.cta2.getOrEmpty(),
      ctaLink1: model.ctaLink1.getOrEmpty(),
      ctaLink2: model.ctaLink2.getOrEmpty(),
      durationSeconds: model.durationSeconds.getOrEmpty(),
      order: model.order ?? 0,
      isActive: model.isActive ?? true,
    );
  }
}
