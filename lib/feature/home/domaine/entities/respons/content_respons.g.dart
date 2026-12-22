// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_respons.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Content _$ContentFromJson(Map<String, dynamic> json) => _Content(
  id: json['id'] as String,
  title: json['title'] as String,
  slug: json['slug'] as String,
  type: json['type'] as String,
  description: json['description'] as String?,
  body: json['body'] as String?,
  translations: json['translations'] == null
      ? null
      : ContentTranslations.fromJson(
          json['translations'] as Map<String, dynamic>,
        ),
  videoUrl: json['videoUrl'] as String?,
  audioUrl: json['audioUrl'] as String?,
  durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
  thumbnailUrl: json['thumbnailUrl'] as String?,
  subtitles: (json['subtitles'] as List<dynamic>?)
      ?.map((e) => Subtitle.fromJson(e as Map<String, dynamic>))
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
      : Category.fromJson(json['category'] as Map<String, dynamic>),
  intervenant: json['intervenant'] == null
      ? null
      : Intervenant.fromJson(json['intervenant'] as Map<String, dynamic>),
  tags: (json['tags'] as List<dynamic>?)
      ?.map((e) => Tag.fromJson(e as Map<String, dynamic>))
      .toList(),
  emission: json['emission'] == null
      ? null
      : Emission.fromJson(json['emission'] as Map<String, dynamic>),
  season: (json['season'] as num?)?.toInt(),
  episodeNumber: (json['episodeNumber'] as num?)?.toInt(),
);

Map<String, dynamic> _$ContentToJson(_Content instance) => <String, dynamic>{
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

_ContentTranslations _$ContentTranslationsFromJson(Map<String, dynamic> json) =>
    _ContentTranslations(
      title: json['title'] as String?,
      description: json['description'] as String?,
      body: json['body'] as String?,
    );

Map<String, dynamic> _$ContentTranslationsToJson(
  _ContentTranslations instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'body': instance.body,
};

_Subtitle _$SubtitleFromJson(Map<String, dynamic> json) => _Subtitle(
  lang: json['lang'] as String,
  label: json['label'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$SubtitleToJson(_Subtitle instance) => <String, dynamic>{
  'lang': instance.lang,
  'label': instance.label,
  'url': instance.url,
};

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  description: json['description'] as String?,
  imageUrl: json['imageUrl'] as String?,
  translations: json['translations'] == null
      ? null
      : CategoryTranslations.fromJson(
          json['translations'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'description': instance.description,
  'imageUrl': instance.imageUrl,
  'translations': instance.translations,
};

_CategoryTranslations _$CategoryTranslationsFromJson(
  Map<String, dynamic> json,
) => _CategoryTranslations(
  name: json['name'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$CategoryTranslationsToJson(
  _CategoryTranslations instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};

_Intervenant _$IntervenantFromJson(Map<String, dynamic> json) => _Intervenant(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
  bio: json['bio'] as String?,
  translations: json['translations'] == null
      ? null
      : IntervenantTranslations.fromJson(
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
      : LibraryAuthor.fromJson(json['libraryAuthor'] as Map<String, dynamic>),
  church: json['church'] == null
      ? null
      : IntervenantChurch.fromJson(json['church'] as Map<String, dynamic>),
  socials: json['socials'] == null
      ? null
      : IntervenantSocials.fromJson(json['socials'] as Map<String, dynamic>),
);

Map<String, dynamic> _$IntervenantToJson(_Intervenant instance) =>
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

_IntervenantChurch _$IntervenantChurchFromJson(Map<String, dynamic> json) =>
    _IntervenantChurch(
      id: json['id'] as String,
      slug: json['slug'] as String,
      name: json['name'] as String,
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

Map<String, dynamic> _$IntervenantChurchToJson(_IntervenantChurch instance) =>
    <String, dynamic>{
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

_IntervenantSocials _$IntervenantSocialsFromJson(Map<String, dynamic> json) =>
    _IntervenantSocials(
      facebook: json['facebook'] as String?,
      twitter: json['twitter'] as String?,
      youtube: json['youtube'] as String?,
      instagram: json['instagram'] as String?,
    );

Map<String, dynamic> _$IntervenantSocialsToJson(_IntervenantSocials instance) =>
    <String, dynamic>{
      'facebook': instance.facebook,
      'twitter': instance.twitter,
      'youtube': instance.youtube,
      'instagram': instance.instagram,
    };

_IntervenantTranslations _$IntervenantTranslationsFromJson(
  Map<String, dynamic> json,
) => _IntervenantTranslations(
  name: json['name'] as String?,
  title: json['title'] as String?,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$IntervenantTranslationsToJson(
  _IntervenantTranslations instance,
) => <String, dynamic>{
  'name': instance.name,
  'title': instance.title,
  'bio': instance.bio,
};

_LibraryAuthor _$LibraryAuthorFromJson(Map<String, dynamic> json) =>
    _LibraryAuthor(
      id: json['id'] as String,
      slug: json['slug'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$LibraryAuthorToJson(_LibraryAuthor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
    };

_Tag _$TagFromJson(Map<String, dynamic> json) => _Tag(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
);

Map<String, dynamic> _$TagToJson(_Tag instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
};

_Emission _$EmissionFromJson(Map<String, dynamic> json) => _Emission(
  id: json['id'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  translations: json['translations'] == null
      ? null
      : EmissionTranslations.fromJson(
          json['translations'] as Map<String, dynamic>,
        ),
  format: json['format'] as String?,
  coverUrl: json['coverUrl'] as String?,
  podcastImageUrl: json['podcastImageUrl'] as String?,
  host: json['host'] == null
      ? null
      : Host.fromJson(json['host'] as Map<String, dynamic>),
  contentsCount: (json['contentsCount'] as num?)?.toInt(),
  libraryAuthor: json['libraryAuthor'] == null
      ? null
      : LibraryAuthor.fromJson(json['libraryAuthor'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  episodesCount: (json['episodesCount'] as num?)?.toInt(),
  latestEpisodeDate: json['latestEpisodeDate'] as String?,
  category: json['category'] == null
      ? null
      : Category.fromJson(json['category'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EmissionToJson(_Emission instance) => <String, dynamic>{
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

_EmissionTranslations _$EmissionTranslationsFromJson(
  Map<String, dynamic> json,
) => _EmissionTranslations(
  title: json['title'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$EmissionTranslationsToJson(
  _EmissionTranslations instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
};

_Host _$HostFromJson(Map<String, dynamic> json) => _Host(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
  bio: json['bio'] as String?,
  translations: json['translations'] == null
      ? null
      : HostTranslations.fromJson(json['translations'] as Map<String, dynamic>),
  photoUrl: json['photoUrl'] as String?,
  coverUrl: json['coverUrl'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  website: json['website'] as String?,
  churchId: json['churchId'] as String?,
  contentsCount: (json['contentsCount'] as num?)?.toInt(),
  libraryAuthor: json['libraryAuthor'] == null
      ? null
      : LibraryAuthor.fromJson(json['libraryAuthor'] as Map<String, dynamic>),
);

Map<String, dynamic> _$HostToJson(_Host instance) => <String, dynamic>{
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

_HostTranslations _$HostTranslationsFromJson(Map<String, dynamic> json) =>
    _HostTranslations(
      name: json['name'] as String?,
      title: json['title'] as String?,
      bio: json['bio'] as String?,
    );

Map<String, dynamic> _$HostTranslationsToJson(_HostTranslations instance) =>
    <String, dynamic>{
      'name': instance.name,
      'title': instance.title,
      'bio': instance.bio,
    };

_PageMeta _$PageMetaFromJson(Map<String, dynamic> json) => _PageMeta(
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  perPage: (json['perPage'] as num).toInt(),
  lastPage: (json['lastPage'] as num).toInt(),
);

Map<String, dynamic> _$PageMetaToJson(_PageMeta instance) => <String, dynamic>{
  'total': instance.total,
  'page': instance.page,
  'perPage': instance.perPage,
  'lastPage': instance.lastPage,
};

_PageContent _$PageContentFromJson(Map<String, dynamic> json) => _PageContent(
  data: (json['data'] as List<dynamic>)
      .map((e) => Content.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PageMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PageContentToJson(_PageContent instance) =>
    <String, dynamic>{'data': instance.data, 'meta': instance.meta};

_HomeHeroSlide _$HomeHeroSlideFromJson(Map<String, dynamic> json) =>
    _HomeHeroSlide(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      video: json['video'] as String,
      cta1: json['cta1'] as String,
      cta2: json['cta2'] as String,
      ctaLink1: json['ctaLink1'] as String,
      ctaLink2: json['ctaLink2'] as String,
      durationSeconds: (json['durationSeconds'] as num).toInt(),
      order: (json['order'] as num?)?.toInt() ?? 0,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$HomeHeroSlideToJson(_HomeHeroSlide instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'video': instance.video,
      'cta1': instance.cta1,
      'cta2': instance.cta2,
      'ctaLink1': instance.ctaLink1,
      'ctaLink2': instance.ctaLink2,
      'durationSeconds': instance.durationSeconds,
      'order': instance.order,
      'isActive': instance.isActive,
    };
