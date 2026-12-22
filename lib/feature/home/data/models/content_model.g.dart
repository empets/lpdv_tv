// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContentModel _$ContentModelFromJson(Map<String, dynamic> json) =>
    _ContentModel(
      id: json['id'] as String?,
      title: json['title'] as String?,
      slug: json['slug'] as String?,
      type: json['type'] as String?,
      description: json['description'] as String?,
      body: json['body'] as String?,
      translations: json['translations'] == null
          ? null
          : ContentTranslationsModel.fromJson(
              json['translations'] as Map<String, dynamic>,
            ),
      videoUrl: json['videoUrl'] as String?,
      audioUrl: json['audioUrl'] as String?,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      subtitles: (json['subtitles'] as List<dynamic>?)
          ?.map((e) => SubtitleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      transcript: json['transcript'] as String?,
      sources: (json['sources'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isFeatured: json['isFeatured'] as bool?,
      isKids: json['isKids'] as bool?,
      isPublished: json['isPublished'] as bool?,
      publishedAt: json['publishedAt'] as String?,
      scheduledAt: json['scheduledAt'] as String?,
      viewsCount: (json['viewsCount'] as num?)?.toInt(),
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      intervenant: json['intervenant'] == null
          ? null
          : IntervenantModel.fromJson(
              json['intervenant'] as Map<String, dynamic>,
            ),
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      emission: json['emission'] == null
          ? null
          : EmissionModel.fromJson(json['emission'] as Map<String, dynamic>),
      season: (json['season'] as num?)?.toInt(),
      episodeNumber: (json['episodeNumber'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ContentModelToJson(_ContentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'type': instance.type,
      'description': instance.description,
      'body': instance.body,
      'translations': instance.translations,
      'videoUrl': instance.videoUrl,
      'audioUrl': instance.audioUrl,
      'durationSeconds': instance.durationSeconds,
      'thumbnailUrl': instance.thumbnailUrl,
      'subtitles': instance.subtitles,
      'transcript': instance.transcript,
      'sources': instance.sources,
      'isFeatured': instance.isFeatured,
      'isKids': instance.isKids,
      'isPublished': instance.isPublished,
      'publishedAt': instance.publishedAt,
      'scheduledAt': instance.scheduledAt,
      'viewsCount': instance.viewsCount,
      'category': instance.category,
      'intervenant': instance.intervenant,
      'tags': instance.tags,
      'emission': instance.emission,
      'season': instance.season,
      'episodeNumber': instance.episodeNumber,
    };

_ContentTranslationsModel _$ContentTranslationsModelFromJson(
  Map<String, dynamic> json,
) => _ContentTranslationsModel(
  title: json['title'] as String?,
  description: json['description'] as String?,
  body: json['body'] as String?,
);

Map<String, dynamic> _$ContentTranslationsModelToJson(
  _ContentTranslationsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'body': instance.body,
};

_SubtitleModel _$SubtitleModelFromJson(Map<String, dynamic> json) =>
    _SubtitleModel(
      lang: json['lang'] as String?,
      label: json['label'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$SubtitleModelToJson(_SubtitleModel instance) =>
    <String, dynamic>{
      'lang': instance.lang,
      'label': instance.label,
      'url': instance.url,
    };

_CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    _CategoryModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      translations: json['translations'] == null
          ? null
          : CategoryTranslationsModel.fromJson(
              json['translations'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$CategoryModelToJson(_CategoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'translations': instance.translations,
    };

_CategoryTranslationsModel _$CategoryTranslationsModelFromJson(
  Map<String, dynamic> json,
) => _CategoryTranslationsModel(
  name: json['name'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$CategoryTranslationsModelToJson(
  _CategoryTranslationsModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_IntervenantModel _$IntervenantModelFromJson(
  Map<String, dynamic> json,
) => _IntervenantModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  title: json['title'] as String?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
  bio: json['bio'] as String?,
  translations: json['translations'] == null
      ? null
      : IntervenantTranslationsModel.fromJson(
          json['translations'] as Map<String, dynamic>,
        ),
  photoUrl: json['photoUrl'] as String?,
  coverUrl: json['coverUrl'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  website: json['website'] as String?,
  churchId: json['churchId'] as String?,
  contentsCount: (json['contentsCount'] as num?)?.toInt(),
  libraryAuthor: json['libraryAuthor'] == null
      ? null
      : LibraryAuthorModel.fromJson(
          json['libraryAuthor'] as Map<String, dynamic>,
        ),
  church: json['church'] == null
      ? null
      : IntervenantChurchModel.fromJson(json['church'] as Map<String, dynamic>),
  socials: json['socials'] == null
      ? null
      : IntervenantSocialsModel.fromJson(
          json['socials'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$IntervenantModelToJson(_IntervenantModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'title': instance.title,
      'roles': instance.roles,
      'bio': instance.bio,
      'translations': instance.translations,
      'photoUrl': instance.photoUrl,
      'coverUrl': instance.coverUrl,
      'email': instance.email,
      'phone': instance.phone,
      'website': instance.website,
      'churchId': instance.churchId,
      'contentsCount': instance.contentsCount,
      'libraryAuthor': instance.libraryAuthor,
      'church': instance.church,
      'socials': instance.socials,
    };

_IntervenantChurchModel _$IntervenantChurchModelFromJson(
  Map<String, dynamic> json,
) => _IntervenantChurchModel(
  id: json['id'] as String?,
  slug: json['slug'] as String?,
  name: json['name'] as String?,
  description: json['description'] as String?,
  address: json['address'] as String?,
  city: json['city'] as String?,
  country: json['country'] as String?,
  pastorName: json['pastorName'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  website: json['website'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  photoUrl: json['photoUrl'] as String?,
);

Map<String, dynamic> _$IntervenantChurchModelToJson(
  _IntervenantChurchModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'name': instance.name,
  'description': instance.description,
  'address': instance.address,
  'city': instance.city,
  'country': instance.country,
  'pastorName': instance.pastorName,
  'phone': instance.phone,
  'email': instance.email,
  'website': instance.website,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'photoUrl': instance.photoUrl,
};

_IntervenantSocialsModel _$IntervenantSocialsModelFromJson(
  Map<String, dynamic> json,
) => _IntervenantSocialsModel(
  facebook: json['facebook'] as String?,
  twitter: json['twitter'] as String?,
  youtube: json['youtube'] as String?,
  instagram: json['instagram'] as String?,
);

Map<String, dynamic> _$IntervenantSocialsModelToJson(
  _IntervenantSocialsModel instance,
) => <String, dynamic>{
  'facebook': instance.facebook,
  'twitter': instance.twitter,
  'youtube': instance.youtube,
  'instagram': instance.instagram,
};

_IntervenantTranslationsModel _$IntervenantTranslationsModelFromJson(
  Map<String, dynamic> json,
) => _IntervenantTranslationsModel(
  name: json['name'] as String?,
  title: json['title'] as String?,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$IntervenantTranslationsModelToJson(
  _IntervenantTranslationsModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'title': instance.title,
  'bio': instance.bio,
};

_LibraryAuthorModel _$LibraryAuthorModelFromJson(Map<String, dynamic> json) =>
    _LibraryAuthorModel(
      id: json['id'] as String?,
      slug: json['slug'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$LibraryAuthorModelToJson(_LibraryAuthorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
    };

_TagModel _$TagModelFromJson(Map<String, dynamic> json) => _TagModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
);

Map<String, dynamic> _$TagModelToJson(_TagModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
};

_EmissionModel _$EmissionModelFromJson(Map<String, dynamic> json) =>
    _EmissionModel(
      id: json['id'] as String?,
      slug: json['slug'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      translations: json['translations'] == null
          ? null
          : EmissionTranslationsModel.fromJson(
              json['translations'] as Map<String, dynamic>,
            ),
      format: json['format'] as String?,
      coverUrl: json['coverUrl'] as String?,
      podcastImageUrl: json['podcastImageUrl'] as String?,
      host: json['host'] == null
          ? null
          : HostModel.fromJson(json['host'] as Map<String, dynamic>),
      contentsCount: (json['contentsCount'] as num?)?.toInt(),
      libraryAuthor: json['libraryAuthor'] == null
          ? null
          : LibraryAuthorModel.fromJson(
              json['libraryAuthor'] as Map<String, dynamic>,
            ),
      isActive: json['isActive'] as bool?,
      episodesCount: (json['episodesCount'] as num?)?.toInt(),
      latestEpisodeDate: json['latestEpisodeDate'] as String?,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EmissionModelToJson(_EmissionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'description': instance.description,
      'translations': instance.translations,
      'format': instance.format,
      'coverUrl': instance.coverUrl,
      'podcastImageUrl': instance.podcastImageUrl,
      'host': instance.host,
      'contentsCount': instance.contentsCount,
      'libraryAuthor': instance.libraryAuthor,
      'isActive': instance.isActive,
      'episodesCount': instance.episodesCount,
      'latestEpisodeDate': instance.latestEpisodeDate,
      'category': instance.category,
    };

_EmissionTranslationsModel _$EmissionTranslationsModelFromJson(
  Map<String, dynamic> json,
) => _EmissionTranslationsModel(
  title: json['title'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$EmissionTranslationsModelToJson(
  _EmissionTranslationsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
};

_HostModel _$HostModelFromJson(Map<String, dynamic> json) => _HostModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  title: json['title'] as String?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
  bio: json['bio'] as String?,
  translations: json['translations'] == null
      ? null
      : HostTranslationsModel.fromJson(
          json['translations'] as Map<String, dynamic>,
        ),
  photoUrl: json['photoUrl'] as String?,
  coverUrl: json['coverUrl'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  website: json['website'] as String?,
  churchId: json['churchId'] as String?,
  contentsCount: (json['contentsCount'] as num?)?.toInt(),
  libraryAuthor: json['libraryAuthor'] == null
      ? null
      : LibraryAuthorModel.fromJson(
          json['libraryAuthor'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$HostModelToJson(_HostModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'title': instance.title,
      'roles': instance.roles,
      'bio': instance.bio,
      'translations': instance.translations,
      'photoUrl': instance.photoUrl,
      'coverUrl': instance.coverUrl,
      'email': instance.email,
      'phone': instance.phone,
      'website': instance.website,
      'churchId': instance.churchId,
      'contentsCount': instance.contentsCount,
      'libraryAuthor': instance.libraryAuthor,
    };

_HostTranslationsModel _$HostTranslationsModelFromJson(
  Map<String, dynamic> json,
) => _HostTranslationsModel(
  name: json['name'] as String?,
  title: json['title'] as String?,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$HostTranslationsModelToJson(
  _HostTranslationsModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'title': instance.title,
  'bio': instance.bio,
};

_PageMetaModel _$PageMetaModelFromJson(Map<String, dynamic> json) =>
    _PageMetaModel(
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      perPage: (json['perPage'] as num).toInt(),
      lastPage: (json['lastPage'] as num).toInt(),
    );

Map<String, dynamic> _$PageMetaModelToJson(_PageMetaModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'perPage': instance.perPage,
      'lastPage': instance.lastPage,
    };

_PageContentModel _$PageContentModelFromJson(Map<String, dynamic> json) =>
    _PageContentModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PageMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PageContentModelToJson(_PageContentModel instance) =>
    <String, dynamic>{'data': instance.data, 'meta': instance.meta};

_HomeHeroSlideModel _$HomeHeroSlideModelFromJson(Map<String, dynamic> json) =>
    _HomeHeroSlideModel(
      id: json['id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      image: json['imageUrl'] as String?,
      video: json['videoUrl'] as String?,
      cta1: json['cta1Label'] as String?,
      cta2: json['cta2Label'] as String?,
      ctaLink1: json['cta1Link'] as String?,
      ctaLink2: json['cta2Link'] as String?,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
      order: (json['order'] as num?)?.toInt(),
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$HomeHeroSlideModelToJson(_HomeHeroSlideModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.image,
      'videoUrl': instance.video,
      'cta1Label': instance.cta1,
      'cta2Label': instance.cta2,
      'cta1Link': instance.ctaLink1,
      'cta2Link': instance.ctaLink2,
      'durationSeconds': instance.durationSeconds,
      'order': instance.order,
      'isActive': instance.isActive,
    };
