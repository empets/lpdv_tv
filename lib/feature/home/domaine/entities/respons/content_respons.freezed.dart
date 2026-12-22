// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_respons.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Content {

 String get id; String get title; String get slug; String get type; String? get description; String? get body; ContentTranslations? get translations; String? get videoUrl; String? get audioUrl; int? get durationSeconds; String? get thumbnailUrl; List<Subtitle>? get subtitles; String? get transcript; List<String>? get sources; bool? get isFeatured; bool? get isKids; bool? get isPublished; String? get publishedAt; String? get scheduledAt; int? get viewsCount; Category? get category; Intervenant? get intervenant; List<Tag>? get tags; Emission? get emission; int? get season; int? get episodeNumber;
/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentCopyWith<Content> get copyWith => _$ContentCopyWithImpl<Content>(this as Content, _$identity);

  /// Serializes this Content to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Content&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other.subtitles, subtitles)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other.sources, sources)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&(identical(other.isKids, isKids) || other.isKids == isKids)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.category, category) || other.category == category)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.emission, emission) || other.emission == emission)&&(identical(other.season, season) || other.season == season)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,slug,type,description,body,translations,videoUrl,audioUrl,durationSeconds,thumbnailUrl,const DeepCollectionEquality().hash(subtitles),transcript,const DeepCollectionEquality().hash(sources),isFeatured,isKids,isPublished,publishedAt,scheduledAt,viewsCount,category,intervenant,const DeepCollectionEquality().hash(tags),emission,season,episodeNumber]);

@override
String toString() {
  return 'Content(id: $id, title: $title, slug: $slug, type: $type, description: $description, body: $body, translations: $translations, videoUrl: $videoUrl, audioUrl: $audioUrl, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl, subtitles: $subtitles, transcript: $transcript, sources: $sources, isFeatured: $isFeatured, isKids: $isKids, isPublished: $isPublished, publishedAt: $publishedAt, scheduledAt: $scheduledAt, viewsCount: $viewsCount, category: $category, intervenant: $intervenant, tags: $tags, emission: $emission, season: $season, episodeNumber: $episodeNumber)';
}


}

/// @nodoc
abstract mixin class $ContentCopyWith<$Res>  {
  factory $ContentCopyWith(Content value, $Res Function(Content) _then) = _$ContentCopyWithImpl;
@useResult
$Res call({
 String id, String title, String slug, String type, String? description, String? body, ContentTranslations? translations, String? videoUrl, String? audioUrl, int? durationSeconds, String? thumbnailUrl, List<Subtitle>? subtitles, String? transcript, List<String>? sources, bool? isFeatured, bool? isKids, bool? isPublished, String? publishedAt, String? scheduledAt, int? viewsCount, Category? category, Intervenant? intervenant, List<Tag>? tags, Emission? emission, int? season, int? episodeNumber
});


$ContentTranslationsCopyWith<$Res>? get translations;$CategoryCopyWith<$Res>? get category;$IntervenantCopyWith<$Res>? get intervenant;$EmissionCopyWith<$Res>? get emission;

}
/// @nodoc
class _$ContentCopyWithImpl<$Res>
    implements $ContentCopyWith<$Res> {
  _$ContentCopyWithImpl(this._self, this._then);

  final Content _self;
  final $Res Function(Content) _then;

/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? type = null,Object? description = freezed,Object? body = freezed,Object? translations = freezed,Object? videoUrl = freezed,Object? audioUrl = freezed,Object? durationSeconds = freezed,Object? thumbnailUrl = freezed,Object? subtitles = freezed,Object? transcript = freezed,Object? sources = freezed,Object? isFeatured = freezed,Object? isKids = freezed,Object? isPublished = freezed,Object? publishedAt = freezed,Object? scheduledAt = freezed,Object? viewsCount = freezed,Object? category = freezed,Object? intervenant = freezed,Object? tags = freezed,Object? emission = freezed,Object? season = freezed,Object? episodeNumber = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as ContentTranslations?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,subtitles: freezed == subtitles ? _self.subtitles : subtitles // ignore: cast_nullable_to_non_nullable
as List<Subtitle>?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>?,isFeatured: freezed == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool?,isKids: freezed == isKids ? _self.isKids : isKids // ignore: cast_nullable_to_non_nullable
as bool?,isPublished: freezed == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,viewsCount: freezed == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as Intervenant?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,emission: freezed == emission ? _self.emission : emission // ignore: cast_nullable_to_non_nullable
as Emission?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContentTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $ContentTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $IntervenantCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionCopyWith<$Res>? get emission {
    if (_self.emission == null) {
    return null;
  }

  return $EmissionCopyWith<$Res>(_self.emission!, (value) {
    return _then(_self.copyWith(emission: value));
  });
}
}


/// Adds pattern-matching-related methods to [Content].
extension ContentPatterns on Content {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Content value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Content() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Content value)  $default,){
final _that = this;
switch (_that) {
case _Content():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Content value)?  $default,){
final _that = this;
switch (_that) {
case _Content() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String slug,  String type,  String? description,  String? body,  ContentTranslations? translations,  String? videoUrl,  String? audioUrl,  int? durationSeconds,  String? thumbnailUrl,  List<Subtitle>? subtitles,  String? transcript,  List<String>? sources,  bool? isFeatured,  bool? isKids,  bool? isPublished,  String? publishedAt,  String? scheduledAt,  int? viewsCount,  Category? category,  Intervenant? intervenant,  List<Tag>? tags,  Emission? emission,  int? season,  int? episodeNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Content() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.type,_that.description,_that.body,_that.translations,_that.videoUrl,_that.audioUrl,_that.durationSeconds,_that.thumbnailUrl,_that.subtitles,_that.transcript,_that.sources,_that.isFeatured,_that.isKids,_that.isPublished,_that.publishedAt,_that.scheduledAt,_that.viewsCount,_that.category,_that.intervenant,_that.tags,_that.emission,_that.season,_that.episodeNumber);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String slug,  String type,  String? description,  String? body,  ContentTranslations? translations,  String? videoUrl,  String? audioUrl,  int? durationSeconds,  String? thumbnailUrl,  List<Subtitle>? subtitles,  String? transcript,  List<String>? sources,  bool? isFeatured,  bool? isKids,  bool? isPublished,  String? publishedAt,  String? scheduledAt,  int? viewsCount,  Category? category,  Intervenant? intervenant,  List<Tag>? tags,  Emission? emission,  int? season,  int? episodeNumber)  $default,) {final _that = this;
switch (_that) {
case _Content():
return $default(_that.id,_that.title,_that.slug,_that.type,_that.description,_that.body,_that.translations,_that.videoUrl,_that.audioUrl,_that.durationSeconds,_that.thumbnailUrl,_that.subtitles,_that.transcript,_that.sources,_that.isFeatured,_that.isKids,_that.isPublished,_that.publishedAt,_that.scheduledAt,_that.viewsCount,_that.category,_that.intervenant,_that.tags,_that.emission,_that.season,_that.episodeNumber);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String slug,  String type,  String? description,  String? body,  ContentTranslations? translations,  String? videoUrl,  String? audioUrl,  int? durationSeconds,  String? thumbnailUrl,  List<Subtitle>? subtitles,  String? transcript,  List<String>? sources,  bool? isFeatured,  bool? isKids,  bool? isPublished,  String? publishedAt,  String? scheduledAt,  int? viewsCount,  Category? category,  Intervenant? intervenant,  List<Tag>? tags,  Emission? emission,  int? season,  int? episodeNumber)?  $default,) {final _that = this;
switch (_that) {
case _Content() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.type,_that.description,_that.body,_that.translations,_that.videoUrl,_that.audioUrl,_that.durationSeconds,_that.thumbnailUrl,_that.subtitles,_that.transcript,_that.sources,_that.isFeatured,_that.isKids,_that.isPublished,_that.publishedAt,_that.scheduledAt,_that.viewsCount,_that.category,_that.intervenant,_that.tags,_that.emission,_that.season,_that.episodeNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Content implements Content {
   _Content({required this.id, required this.title, required this.slug, required this.type, this.description, this.body, this.translations, this.videoUrl, this.audioUrl, this.durationSeconds, this.thumbnailUrl, final  List<Subtitle>? subtitles, this.transcript, final  List<String>? sources, this.isFeatured, this.isKids, this.isPublished, this.publishedAt, this.scheduledAt, this.viewsCount, this.category, this.intervenant, final  List<Tag>? tags, this.emission, this.season, this.episodeNumber}): _subtitles = subtitles,_sources = sources,_tags = tags;
  factory _Content.fromJson(Map<String, dynamic> json) => _$ContentFromJson(json);

@override final  String id;
@override final  String title;
@override final  String slug;
@override final  String type;
@override final  String? description;
@override final  String? body;
@override final  ContentTranslations? translations;
@override final  String? videoUrl;
@override final  String? audioUrl;
@override final  int? durationSeconds;
@override final  String? thumbnailUrl;
 final  List<Subtitle>? _subtitles;
@override List<Subtitle>? get subtitles {
  final value = _subtitles;
  if (value == null) return null;
  if (_subtitles is EqualUnmodifiableListView) return _subtitles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? transcript;
 final  List<String>? _sources;
@override List<String>? get sources {
  final value = _sources;
  if (value == null) return null;
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? isFeatured;
@override final  bool? isKids;
@override final  bool? isPublished;
@override final  String? publishedAt;
@override final  String? scheduledAt;
@override final  int? viewsCount;
@override final  Category? category;
@override final  Intervenant? intervenant;
 final  List<Tag>? _tags;
@override List<Tag>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  Emission? emission;
@override final  int? season;
@override final  int? episodeNumber;

/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentCopyWith<_Content> get copyWith => __$ContentCopyWithImpl<_Content>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Content&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other._subtitles, _subtitles)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other._sources, _sources)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&(identical(other.isKids, isKids) || other.isKids == isKids)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.category, category) || other.category == category)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.emission, emission) || other.emission == emission)&&(identical(other.season, season) || other.season == season)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,slug,type,description,body,translations,videoUrl,audioUrl,durationSeconds,thumbnailUrl,const DeepCollectionEquality().hash(_subtitles),transcript,const DeepCollectionEquality().hash(_sources),isFeatured,isKids,isPublished,publishedAt,scheduledAt,viewsCount,category,intervenant,const DeepCollectionEquality().hash(_tags),emission,season,episodeNumber]);

@override
String toString() {
  return 'Content(id: $id, title: $title, slug: $slug, type: $type, description: $description, body: $body, translations: $translations, videoUrl: $videoUrl, audioUrl: $audioUrl, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl, subtitles: $subtitles, transcript: $transcript, sources: $sources, isFeatured: $isFeatured, isKids: $isKids, isPublished: $isPublished, publishedAt: $publishedAt, scheduledAt: $scheduledAt, viewsCount: $viewsCount, category: $category, intervenant: $intervenant, tags: $tags, emission: $emission, season: $season, episodeNumber: $episodeNumber)';
}


}

/// @nodoc
abstract mixin class _$ContentCopyWith<$Res> implements $ContentCopyWith<$Res> {
  factory _$ContentCopyWith(_Content value, $Res Function(_Content) _then) = __$ContentCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String slug, String type, String? description, String? body, ContentTranslations? translations, String? videoUrl, String? audioUrl, int? durationSeconds, String? thumbnailUrl, List<Subtitle>? subtitles, String? transcript, List<String>? sources, bool? isFeatured, bool? isKids, bool? isPublished, String? publishedAt, String? scheduledAt, int? viewsCount, Category? category, Intervenant? intervenant, List<Tag>? tags, Emission? emission, int? season, int? episodeNumber
});


@override $ContentTranslationsCopyWith<$Res>? get translations;@override $CategoryCopyWith<$Res>? get category;@override $IntervenantCopyWith<$Res>? get intervenant;@override $EmissionCopyWith<$Res>? get emission;

}
/// @nodoc
class __$ContentCopyWithImpl<$Res>
    implements _$ContentCopyWith<$Res> {
  __$ContentCopyWithImpl(this._self, this._then);

  final _Content _self;
  final $Res Function(_Content) _then;

/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? type = null,Object? description = freezed,Object? body = freezed,Object? translations = freezed,Object? videoUrl = freezed,Object? audioUrl = freezed,Object? durationSeconds = freezed,Object? thumbnailUrl = freezed,Object? subtitles = freezed,Object? transcript = freezed,Object? sources = freezed,Object? isFeatured = freezed,Object? isKids = freezed,Object? isPublished = freezed,Object? publishedAt = freezed,Object? scheduledAt = freezed,Object? viewsCount = freezed,Object? category = freezed,Object? intervenant = freezed,Object? tags = freezed,Object? emission = freezed,Object? season = freezed,Object? episodeNumber = freezed,}) {
  return _then(_Content(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as ContentTranslations?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,subtitles: freezed == subtitles ? _self._subtitles : subtitles // ignore: cast_nullable_to_non_nullable
as List<Subtitle>?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,sources: freezed == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>?,isFeatured: freezed == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool?,isKids: freezed == isKids ? _self.isKids : isKids // ignore: cast_nullable_to_non_nullable
as bool?,isPublished: freezed == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,viewsCount: freezed == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as Intervenant?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,emission: freezed == emission ? _self.emission : emission // ignore: cast_nullable_to_non_nullable
as Emission?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContentTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $ContentTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $IntervenantCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}/// Create a copy of Content
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionCopyWith<$Res>? get emission {
    if (_self.emission == null) {
    return null;
  }

  return $EmissionCopyWith<$Res>(_self.emission!, (value) {
    return _then(_self.copyWith(emission: value));
  });
}
}


/// @nodoc
mixin _$ContentTranslations {

 String? get title; String? get description; String? get body;
/// Create a copy of ContentTranslations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentTranslationsCopyWith<ContentTranslations> get copyWith => _$ContentTranslationsCopyWithImpl<ContentTranslations>(this as ContentTranslations, _$identity);

  /// Serializes this ContentTranslations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentTranslations&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,body);

@override
String toString() {
  return 'ContentTranslations(title: $title, description: $description, body: $body)';
}


}

/// @nodoc
abstract mixin class $ContentTranslationsCopyWith<$Res>  {
  factory $ContentTranslationsCopyWith(ContentTranslations value, $Res Function(ContentTranslations) _then) = _$ContentTranslationsCopyWithImpl;
@useResult
$Res call({
 String? title, String? description, String? body
});




}
/// @nodoc
class _$ContentTranslationsCopyWithImpl<$Res>
    implements $ContentTranslationsCopyWith<$Res> {
  _$ContentTranslationsCopyWithImpl(this._self, this._then);

  final ContentTranslations _self;
  final $Res Function(ContentTranslations) _then;

/// Create a copy of ContentTranslations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,Object? body = freezed,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentTranslations].
extension ContentTranslationsPatterns on ContentTranslations {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentTranslations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentTranslations() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentTranslations value)  $default,){
final _that = this;
switch (_that) {
case _ContentTranslations():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentTranslations value)?  $default,){
final _that = this;
switch (_that) {
case _ContentTranslations() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? description,  String? body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentTranslations() when $default != null:
return $default(_that.title,_that.description,_that.body);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? description,  String? body)  $default,) {final _that = this;
switch (_that) {
case _ContentTranslations():
return $default(_that.title,_that.description,_that.body);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? description,  String? body)?  $default,) {final _that = this;
switch (_that) {
case _ContentTranslations() when $default != null:
return $default(_that.title,_that.description,_that.body);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentTranslations implements ContentTranslations {
   _ContentTranslations({this.title, this.description, this.body});
  factory _ContentTranslations.fromJson(Map<String, dynamic> json) => _$ContentTranslationsFromJson(json);

@override final  String? title;
@override final  String? description;
@override final  String? body;

/// Create a copy of ContentTranslations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentTranslationsCopyWith<_ContentTranslations> get copyWith => __$ContentTranslationsCopyWithImpl<_ContentTranslations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentTranslationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentTranslations&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,body);

@override
String toString() {
  return 'ContentTranslations(title: $title, description: $description, body: $body)';
}


}

/// @nodoc
abstract mixin class _$ContentTranslationsCopyWith<$Res> implements $ContentTranslationsCopyWith<$Res> {
  factory _$ContentTranslationsCopyWith(_ContentTranslations value, $Res Function(_ContentTranslations) _then) = __$ContentTranslationsCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description, String? body
});




}
/// @nodoc
class __$ContentTranslationsCopyWithImpl<$Res>
    implements _$ContentTranslationsCopyWith<$Res> {
  __$ContentTranslationsCopyWithImpl(this._self, this._then);

  final _ContentTranslations _self;
  final $Res Function(_ContentTranslations) _then;

/// Create a copy of ContentTranslations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,Object? body = freezed,}) {
  return _then(_ContentTranslations(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Subtitle {

 String get lang; String get label; String get url;
/// Create a copy of Subtitle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubtitleCopyWith<Subtitle> get copyWith => _$SubtitleCopyWithImpl<Subtitle>(this as Subtitle, _$identity);

  /// Serializes this Subtitle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Subtitle&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lang,label,url);

@override
String toString() {
  return 'Subtitle(lang: $lang, label: $label, url: $url)';
}


}

/// @nodoc
abstract mixin class $SubtitleCopyWith<$Res>  {
  factory $SubtitleCopyWith(Subtitle value, $Res Function(Subtitle) _then) = _$SubtitleCopyWithImpl;
@useResult
$Res call({
 String lang, String label, String url
});




}
/// @nodoc
class _$SubtitleCopyWithImpl<$Res>
    implements $SubtitleCopyWith<$Res> {
  _$SubtitleCopyWithImpl(this._self, this._then);

  final Subtitle _self;
  final $Res Function(Subtitle) _then;

/// Create a copy of Subtitle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lang = null,Object? label = null,Object? url = null,}) {
  return _then(_self.copyWith(
lang: null == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Subtitle].
extension SubtitlePatterns on Subtitle {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Subtitle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Subtitle() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Subtitle value)  $default,){
final _that = this;
switch (_that) {
case _Subtitle():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Subtitle value)?  $default,){
final _that = this;
switch (_that) {
case _Subtitle() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lang,  String label,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Subtitle() when $default != null:
return $default(_that.lang,_that.label,_that.url);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lang,  String label,  String url)  $default,) {final _that = this;
switch (_that) {
case _Subtitle():
return $default(_that.lang,_that.label,_that.url);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lang,  String label,  String url)?  $default,) {final _that = this;
switch (_that) {
case _Subtitle() when $default != null:
return $default(_that.lang,_that.label,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Subtitle implements Subtitle {
   _Subtitle({required this.lang, required this.label, required this.url});
  factory _Subtitle.fromJson(Map<String, dynamic> json) => _$SubtitleFromJson(json);

@override final  String lang;
@override final  String label;
@override final  String url;

/// Create a copy of Subtitle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubtitleCopyWith<_Subtitle> get copyWith => __$SubtitleCopyWithImpl<_Subtitle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubtitleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Subtitle&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lang,label,url);

@override
String toString() {
  return 'Subtitle(lang: $lang, label: $label, url: $url)';
}


}

/// @nodoc
abstract mixin class _$SubtitleCopyWith<$Res> implements $SubtitleCopyWith<$Res> {
  factory _$SubtitleCopyWith(_Subtitle value, $Res Function(_Subtitle) _then) = __$SubtitleCopyWithImpl;
@override @useResult
$Res call({
 String lang, String label, String url
});




}
/// @nodoc
class __$SubtitleCopyWithImpl<$Res>
    implements _$SubtitleCopyWith<$Res> {
  __$SubtitleCopyWithImpl(this._self, this._then);

  final _Subtitle _self;
  final $Res Function(_Subtitle) _then;

/// Create a copy of Subtitle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lang = null,Object? label = null,Object? url = null,}) {
  return _then(_Subtitle(
lang: null == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Category {

 String get id; String get name; String get slug; String? get description; String? get imageUrl; CategoryTranslations? get translations;
/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCopyWith<Category> get copyWith => _$CategoryCopyWithImpl<Category>(this as Category, _$identity);

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Category&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.translations, translations) || other.translations == translations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,description,imageUrl,translations);

@override
String toString() {
  return 'Category(id: $id, name: $name, slug: $slug, description: $description, imageUrl: $imageUrl, translations: $translations)';
}


}

/// @nodoc
abstract mixin class $CategoryCopyWith<$Res>  {
  factory $CategoryCopyWith(Category value, $Res Function(Category) _then) = _$CategoryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug, String? description, String? imageUrl, CategoryTranslations? translations
});


$CategoryTranslationsCopyWith<$Res>? get translations;

}
/// @nodoc
class _$CategoryCopyWithImpl<$Res>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._self, this._then);

  final Category _self;
  final $Res Function(Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? description = freezed,Object? imageUrl = freezed,Object? translations = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as CategoryTranslations?,
  ));
}
/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $CategoryTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}
}


/// Adds pattern-matching-related methods to [Category].
extension CategoryPatterns on Category {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Category value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Category value)  $default,){
final _that = this;
switch (_that) {
case _Category():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Category value)?  $default,){
final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String? description,  String? imageUrl,  CategoryTranslations? translations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.imageUrl,_that.translations);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String? description,  String? imageUrl,  CategoryTranslations? translations)  $default,) {final _that = this;
switch (_that) {
case _Category():
return $default(_that.id,_that.name,_that.slug,_that.description,_that.imageUrl,_that.translations);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug,  String? description,  String? imageUrl,  CategoryTranslations? translations)?  $default,) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.imageUrl,_that.translations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Category implements Category {
   _Category({required this.id, required this.name, required this.slug, this.description, this.imageUrl, this.translations});
  factory _Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String slug;
@override final  String? description;
@override final  String? imageUrl;
@override final  CategoryTranslations? translations;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryCopyWith<_Category> get copyWith => __$CategoryCopyWithImpl<_Category>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Category&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.translations, translations) || other.translations == translations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,description,imageUrl,translations);

@override
String toString() {
  return 'Category(id: $id, name: $name, slug: $slug, description: $description, imageUrl: $imageUrl, translations: $translations)';
}


}

/// @nodoc
abstract mixin class _$CategoryCopyWith<$Res> implements $CategoryCopyWith<$Res> {
  factory _$CategoryCopyWith(_Category value, $Res Function(_Category) _then) = __$CategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug, String? description, String? imageUrl, CategoryTranslations? translations
});


@override $CategoryTranslationsCopyWith<$Res>? get translations;

}
/// @nodoc
class __$CategoryCopyWithImpl<$Res>
    implements _$CategoryCopyWith<$Res> {
  __$CategoryCopyWithImpl(this._self, this._then);

  final _Category _self;
  final $Res Function(_Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? description = freezed,Object? imageUrl = freezed,Object? translations = freezed,}) {
  return _then(_Category(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as CategoryTranslations?,
  ));
}

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $CategoryTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}
}


/// @nodoc
mixin _$CategoryTranslations {

 String? get name; String? get description;
/// Create a copy of CategoryTranslations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTranslationsCopyWith<CategoryTranslations> get copyWith => _$CategoryTranslationsCopyWithImpl<CategoryTranslations>(this as CategoryTranslations, _$identity);

  /// Serializes this CategoryTranslations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTranslations&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'CategoryTranslations(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class $CategoryTranslationsCopyWith<$Res>  {
  factory $CategoryTranslationsCopyWith(CategoryTranslations value, $Res Function(CategoryTranslations) _then) = _$CategoryTranslationsCopyWithImpl;
@useResult
$Res call({
 String? name, String? description
});




}
/// @nodoc
class _$CategoryTranslationsCopyWithImpl<$Res>
    implements $CategoryTranslationsCopyWith<$Res> {
  _$CategoryTranslationsCopyWithImpl(this._self, this._then);

  final CategoryTranslations _self;
  final $Res Function(CategoryTranslations) _then;

/// Create a copy of CategoryTranslations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTranslations].
extension CategoryTranslationsPatterns on CategoryTranslations {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTranslations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTranslations() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTranslations value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTranslations():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTranslations value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTranslations() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTranslations() when $default != null:
return $default(_that.name,_that.description);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? description)  $default,) {final _that = this;
switch (_that) {
case _CategoryTranslations():
return $default(_that.name,_that.description);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTranslations() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryTranslations implements CategoryTranslations {
   _CategoryTranslations({this.name, this.description});
  factory _CategoryTranslations.fromJson(Map<String, dynamic> json) => _$CategoryTranslationsFromJson(json);

@override final  String? name;
@override final  String? description;

/// Create a copy of CategoryTranslations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTranslationsCopyWith<_CategoryTranslations> get copyWith => __$CategoryTranslationsCopyWithImpl<_CategoryTranslations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryTranslationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTranslations&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'CategoryTranslations(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$CategoryTranslationsCopyWith<$Res> implements $CategoryTranslationsCopyWith<$Res> {
  factory _$CategoryTranslationsCopyWith(_CategoryTranslations value, $Res Function(_CategoryTranslations) _then) = __$CategoryTranslationsCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? description
});




}
/// @nodoc
class __$CategoryTranslationsCopyWithImpl<$Res>
    implements _$CategoryTranslationsCopyWith<$Res> {
  __$CategoryTranslationsCopyWithImpl(this._self, this._then);

  final _CategoryTranslations _self;
  final $Res Function(_CategoryTranslations) _then;

/// Create a copy of CategoryTranslations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? description = freezed,}) {
  return _then(_CategoryTranslations(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Intervenant {

 String get id; String get name; String get slug; String? get title; List<String>? get roles; String? get bio; IntervenantTranslations? get translations; String? get photoUrl; String? get coverUrl; String? get email; String? get phone; String? get website; String? get churchId; int? get contentsCount; LibraryAuthor? get libraryAuthor; IntervenantChurch? get church; IntervenantSocials? get socials;
/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantCopyWith<Intervenant> get copyWith => _$IntervenantCopyWithImpl<Intervenant>(this as Intervenant, _$identity);

  /// Serializes this Intervenant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Intervenant&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.church, church) || other.church == church)&&(identical(other.socials, socials) || other.socials == socials));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor,church,socials);

@override
String toString() {
  return 'Intervenant(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, church: $church, socials: $socials)';
}


}

/// @nodoc
abstract mixin class $IntervenantCopyWith<$Res>  {
  factory $IntervenantCopyWith(Intervenant value, $Res Function(Intervenant) _then) = _$IntervenantCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug, String? title, List<String>? roles, String? bio, IntervenantTranslations? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthor? libraryAuthor, IntervenantChurch? church, IntervenantSocials? socials
});


$IntervenantTranslationsCopyWith<$Res>? get translations;$LibraryAuthorCopyWith<$Res>? get libraryAuthor;$IntervenantChurchCopyWith<$Res>? get church;$IntervenantSocialsCopyWith<$Res>? get socials;

}
/// @nodoc
class _$IntervenantCopyWithImpl<$Res>
    implements $IntervenantCopyWith<$Res> {
  _$IntervenantCopyWithImpl(this._self, this._then);

  final Intervenant _self;
  final $Res Function(Intervenant) _then;

/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? church = freezed,Object? socials = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as IntervenantTranslations?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthor?,church: freezed == church ? _self.church : church // ignore: cast_nullable_to_non_nullable
as IntervenantChurch?,socials: freezed == socials ? _self.socials : socials // ignore: cast_nullable_to_non_nullable
as IntervenantSocials?,
  ));
}
/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $IntervenantTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantChurchCopyWith<$Res>? get church {
    if (_self.church == null) {
    return null;
  }

  return $IntervenantChurchCopyWith<$Res>(_self.church!, (value) {
    return _then(_self.copyWith(church: value));
  });
}/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantSocialsCopyWith<$Res>? get socials {
    if (_self.socials == null) {
    return null;
  }

  return $IntervenantSocialsCopyWith<$Res>(_self.socials!, (value) {
    return _then(_self.copyWith(socials: value));
  });
}
}


/// Adds pattern-matching-related methods to [Intervenant].
extension IntervenantPatterns on Intervenant {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Intervenant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Intervenant() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Intervenant value)  $default,){
final _that = this;
switch (_that) {
case _Intervenant():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Intervenant value)?  $default,){
final _that = this;
switch (_that) {
case _Intervenant() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String? title,  List<String>? roles,  String? bio,  IntervenantTranslations? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthor? libraryAuthor,  IntervenantChurch? church,  IntervenantSocials? socials)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Intervenant() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor,_that.church,_that.socials);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String? title,  List<String>? roles,  String? bio,  IntervenantTranslations? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthor? libraryAuthor,  IntervenantChurch? church,  IntervenantSocials? socials)  $default,) {final _that = this;
switch (_that) {
case _Intervenant():
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor,_that.church,_that.socials);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug,  String? title,  List<String>? roles,  String? bio,  IntervenantTranslations? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthor? libraryAuthor,  IntervenantChurch? church,  IntervenantSocials? socials)?  $default,) {final _that = this;
switch (_that) {
case _Intervenant() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor,_that.church,_that.socials);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Intervenant implements Intervenant {
   _Intervenant({required this.id, required this.name, required this.slug, this.title, final  List<String>? roles, this.bio, this.translations, this.photoUrl, this.coverUrl, this.email, this.phone, this.website, this.churchId, this.contentsCount, this.libraryAuthor, this.church, this.socials}): _roles = roles;
  factory _Intervenant.fromJson(Map<String, dynamic> json) => _$IntervenantFromJson(json);

@override final  String id;
@override final  String name;
@override final  String slug;
@override final  String? title;
 final  List<String>? _roles;
@override List<String>? get roles {
  final value = _roles;
  if (value == null) return null;
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? bio;
@override final  IntervenantTranslations? translations;
@override final  String? photoUrl;
@override final  String? coverUrl;
@override final  String? email;
@override final  String? phone;
@override final  String? website;
@override final  String? churchId;
@override final  int? contentsCount;
@override final  LibraryAuthor? libraryAuthor;
@override final  IntervenantChurch? church;
@override final  IntervenantSocials? socials;

/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantCopyWith<_Intervenant> get copyWith => __$IntervenantCopyWithImpl<_Intervenant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Intervenant&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.church, church) || other.church == church)&&(identical(other.socials, socials) || other.socials == socials));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(_roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor,church,socials);

@override
String toString() {
  return 'Intervenant(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, church: $church, socials: $socials)';
}


}

/// @nodoc
abstract mixin class _$IntervenantCopyWith<$Res> implements $IntervenantCopyWith<$Res> {
  factory _$IntervenantCopyWith(_Intervenant value, $Res Function(_Intervenant) _then) = __$IntervenantCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug, String? title, List<String>? roles, String? bio, IntervenantTranslations? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthor? libraryAuthor, IntervenantChurch? church, IntervenantSocials? socials
});


@override $IntervenantTranslationsCopyWith<$Res>? get translations;@override $LibraryAuthorCopyWith<$Res>? get libraryAuthor;@override $IntervenantChurchCopyWith<$Res>? get church;@override $IntervenantSocialsCopyWith<$Res>? get socials;

}
/// @nodoc
class __$IntervenantCopyWithImpl<$Res>
    implements _$IntervenantCopyWith<$Res> {
  __$IntervenantCopyWithImpl(this._self, this._then);

  final _Intervenant _self;
  final $Res Function(_Intervenant) _then;

/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? church = freezed,Object? socials = freezed,}) {
  return _then(_Intervenant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as IntervenantTranslations?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthor?,church: freezed == church ? _self.church : church // ignore: cast_nullable_to_non_nullable
as IntervenantChurch?,socials: freezed == socials ? _self.socials : socials // ignore: cast_nullable_to_non_nullable
as IntervenantSocials?,
  ));
}

/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $IntervenantTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantChurchCopyWith<$Res>? get church {
    if (_self.church == null) {
    return null;
  }

  return $IntervenantChurchCopyWith<$Res>(_self.church!, (value) {
    return _then(_self.copyWith(church: value));
  });
}/// Create a copy of Intervenant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantSocialsCopyWith<$Res>? get socials {
    if (_self.socials == null) {
    return null;
  }

  return $IntervenantSocialsCopyWith<$Res>(_self.socials!, (value) {
    return _then(_self.copyWith(socials: value));
  });
}
}


/// @nodoc
mixin _$IntervenantChurch {

 String get id; String get slug; String get name; String? get description; String? get address; String? get city; String? get country; String? get pastorName; String? get phone; String? get email; String? get website; double? get latitude; double? get longitude; String? get photoUrl;
/// Create a copy of IntervenantChurch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantChurchCopyWith<IntervenantChurch> get copyWith => _$IntervenantChurchCopyWithImpl<IntervenantChurch>(this as IntervenantChurch, _$identity);

  /// Serializes this IntervenantChurch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantChurch&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.pastorName, pastorName) || other.pastorName == pastorName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.website, website) || other.website == website)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name,description,address,city,country,pastorName,phone,email,website,latitude,longitude,photoUrl);

@override
String toString() {
  return 'IntervenantChurch(id: $id, slug: $slug, name: $name, description: $description, address: $address, city: $city, country: $country, pastorName: $pastorName, phone: $phone, email: $email, website: $website, latitude: $latitude, longitude: $longitude, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class $IntervenantChurchCopyWith<$Res>  {
  factory $IntervenantChurchCopyWith(IntervenantChurch value, $Res Function(IntervenantChurch) _then) = _$IntervenantChurchCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String name, String? description, String? address, String? city, String? country, String? pastorName, String? phone, String? email, String? website, double? latitude, double? longitude, String? photoUrl
});




}
/// @nodoc
class _$IntervenantChurchCopyWithImpl<$Res>
    implements $IntervenantChurchCopyWith<$Res> {
  _$IntervenantChurchCopyWithImpl(this._self, this._then);

  final IntervenantChurch _self;
  final $Res Function(IntervenantChurch) _then;

/// Create a copy of IntervenantChurch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? description = freezed,Object? address = freezed,Object? city = freezed,Object? country = freezed,Object? pastorName = freezed,Object? phone = freezed,Object? email = freezed,Object? website = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? photoUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,pastorName: freezed == pastorName ? _self.pastorName : pastorName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IntervenantChurch].
extension IntervenantChurchPatterns on IntervenantChurch {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantChurch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantChurch() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantChurch value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantChurch():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantChurch value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantChurch() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String? description,  String? address,  String? city,  String? country,  String? pastorName,  String? phone,  String? email,  String? website,  double? latitude,  double? longitude,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntervenantChurch() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.country,_that.pastorName,_that.phone,_that.email,_that.website,_that.latitude,_that.longitude,_that.photoUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String? description,  String? address,  String? city,  String? country,  String? pastorName,  String? phone,  String? email,  String? website,  double? latitude,  double? longitude,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _IntervenantChurch():
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.country,_that.pastorName,_that.phone,_that.email,_that.website,_that.latitude,_that.longitude,_that.photoUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String name,  String? description,  String? address,  String? city,  String? country,  String? pastorName,  String? phone,  String? email,  String? website,  double? latitude,  double? longitude,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _IntervenantChurch() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.country,_that.pastorName,_that.phone,_that.email,_that.website,_that.latitude,_that.longitude,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantChurch implements IntervenantChurch {
   _IntervenantChurch({required this.id, required this.slug, required this.name, this.description, this.address, this.city, this.country, this.pastorName, this.phone, this.email, this.website, this.latitude, this.longitude, this.photoUrl});
  factory _IntervenantChurch.fromJson(Map<String, dynamic> json) => _$IntervenantChurchFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String name;
@override final  String? description;
@override final  String? address;
@override final  String? city;
@override final  String? country;
@override final  String? pastorName;
@override final  String? phone;
@override final  String? email;
@override final  String? website;
@override final  double? latitude;
@override final  double? longitude;
@override final  String? photoUrl;

/// Create a copy of IntervenantChurch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantChurchCopyWith<_IntervenantChurch> get copyWith => __$IntervenantChurchCopyWithImpl<_IntervenantChurch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantChurchToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantChurch&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.pastorName, pastorName) || other.pastorName == pastorName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.website, website) || other.website == website)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name,description,address,city,country,pastorName,phone,email,website,latitude,longitude,photoUrl);

@override
String toString() {
  return 'IntervenantChurch(id: $id, slug: $slug, name: $name, description: $description, address: $address, city: $city, country: $country, pastorName: $pastorName, phone: $phone, email: $email, website: $website, latitude: $latitude, longitude: $longitude, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$IntervenantChurchCopyWith<$Res> implements $IntervenantChurchCopyWith<$Res> {
  factory _$IntervenantChurchCopyWith(_IntervenantChurch value, $Res Function(_IntervenantChurch) _then) = __$IntervenantChurchCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String name, String? description, String? address, String? city, String? country, String? pastorName, String? phone, String? email, String? website, double? latitude, double? longitude, String? photoUrl
});




}
/// @nodoc
class __$IntervenantChurchCopyWithImpl<$Res>
    implements _$IntervenantChurchCopyWith<$Res> {
  __$IntervenantChurchCopyWithImpl(this._self, this._then);

  final _IntervenantChurch _self;
  final $Res Function(_IntervenantChurch) _then;

/// Create a copy of IntervenantChurch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? description = freezed,Object? address = freezed,Object? city = freezed,Object? country = freezed,Object? pastorName = freezed,Object? phone = freezed,Object? email = freezed,Object? website = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? photoUrl = freezed,}) {
  return _then(_IntervenantChurch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,pastorName: freezed == pastorName ? _self.pastorName : pastorName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IntervenantSocials {

 String? get facebook; String? get twitter; String? get youtube; String? get instagram;
/// Create a copy of IntervenantSocials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantSocialsCopyWith<IntervenantSocials> get copyWith => _$IntervenantSocialsCopyWithImpl<IntervenantSocials>(this as IntervenantSocials, _$identity);

  /// Serializes this IntervenantSocials to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantSocials&&(identical(other.facebook, facebook) || other.facebook == facebook)&&(identical(other.twitter, twitter) || other.twitter == twitter)&&(identical(other.youtube, youtube) || other.youtube == youtube)&&(identical(other.instagram, instagram) || other.instagram == instagram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,facebook,twitter,youtube,instagram);

@override
String toString() {
  return 'IntervenantSocials(facebook: $facebook, twitter: $twitter, youtube: $youtube, instagram: $instagram)';
}


}

/// @nodoc
abstract mixin class $IntervenantSocialsCopyWith<$Res>  {
  factory $IntervenantSocialsCopyWith(IntervenantSocials value, $Res Function(IntervenantSocials) _then) = _$IntervenantSocialsCopyWithImpl;
@useResult
$Res call({
 String? facebook, String? twitter, String? youtube, String? instagram
});




}
/// @nodoc
class _$IntervenantSocialsCopyWithImpl<$Res>
    implements $IntervenantSocialsCopyWith<$Res> {
  _$IntervenantSocialsCopyWithImpl(this._self, this._then);

  final IntervenantSocials _self;
  final $Res Function(IntervenantSocials) _then;

/// Create a copy of IntervenantSocials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facebook = freezed,Object? twitter = freezed,Object? youtube = freezed,Object? instagram = freezed,}) {
  return _then(_self.copyWith(
facebook: freezed == facebook ? _self.facebook : facebook // ignore: cast_nullable_to_non_nullable
as String?,twitter: freezed == twitter ? _self.twitter : twitter // ignore: cast_nullable_to_non_nullable
as String?,youtube: freezed == youtube ? _self.youtube : youtube // ignore: cast_nullable_to_non_nullable
as String?,instagram: freezed == instagram ? _self.instagram : instagram // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IntervenantSocials].
extension IntervenantSocialsPatterns on IntervenantSocials {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantSocials value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantSocials() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantSocials value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantSocials():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantSocials value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantSocials() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? facebook,  String? twitter,  String? youtube,  String? instagram)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntervenantSocials() when $default != null:
return $default(_that.facebook,_that.twitter,_that.youtube,_that.instagram);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? facebook,  String? twitter,  String? youtube,  String? instagram)  $default,) {final _that = this;
switch (_that) {
case _IntervenantSocials():
return $default(_that.facebook,_that.twitter,_that.youtube,_that.instagram);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? facebook,  String? twitter,  String? youtube,  String? instagram)?  $default,) {final _that = this;
switch (_that) {
case _IntervenantSocials() when $default != null:
return $default(_that.facebook,_that.twitter,_that.youtube,_that.instagram);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantSocials implements IntervenantSocials {
   _IntervenantSocials({this.facebook, this.twitter, this.youtube, this.instagram});
  factory _IntervenantSocials.fromJson(Map<String, dynamic> json) => _$IntervenantSocialsFromJson(json);

@override final  String? facebook;
@override final  String? twitter;
@override final  String? youtube;
@override final  String? instagram;

/// Create a copy of IntervenantSocials
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantSocialsCopyWith<_IntervenantSocials> get copyWith => __$IntervenantSocialsCopyWithImpl<_IntervenantSocials>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantSocialsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantSocials&&(identical(other.facebook, facebook) || other.facebook == facebook)&&(identical(other.twitter, twitter) || other.twitter == twitter)&&(identical(other.youtube, youtube) || other.youtube == youtube)&&(identical(other.instagram, instagram) || other.instagram == instagram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,facebook,twitter,youtube,instagram);

@override
String toString() {
  return 'IntervenantSocials(facebook: $facebook, twitter: $twitter, youtube: $youtube, instagram: $instagram)';
}


}

/// @nodoc
abstract mixin class _$IntervenantSocialsCopyWith<$Res> implements $IntervenantSocialsCopyWith<$Res> {
  factory _$IntervenantSocialsCopyWith(_IntervenantSocials value, $Res Function(_IntervenantSocials) _then) = __$IntervenantSocialsCopyWithImpl;
@override @useResult
$Res call({
 String? facebook, String? twitter, String? youtube, String? instagram
});




}
/// @nodoc
class __$IntervenantSocialsCopyWithImpl<$Res>
    implements _$IntervenantSocialsCopyWith<$Res> {
  __$IntervenantSocialsCopyWithImpl(this._self, this._then);

  final _IntervenantSocials _self;
  final $Res Function(_IntervenantSocials) _then;

/// Create a copy of IntervenantSocials
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facebook = freezed,Object? twitter = freezed,Object? youtube = freezed,Object? instagram = freezed,}) {
  return _then(_IntervenantSocials(
facebook: freezed == facebook ? _self.facebook : facebook // ignore: cast_nullable_to_non_nullable
as String?,twitter: freezed == twitter ? _self.twitter : twitter // ignore: cast_nullable_to_non_nullable
as String?,youtube: freezed == youtube ? _self.youtube : youtube // ignore: cast_nullable_to_non_nullable
as String?,instagram: freezed == instagram ? _self.instagram : instagram // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IntervenantTranslations {

 String? get name; String? get title; String? get bio;
/// Create a copy of IntervenantTranslations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantTranslationsCopyWith<IntervenantTranslations> get copyWith => _$IntervenantTranslationsCopyWithImpl<IntervenantTranslations>(this as IntervenantTranslations, _$identity);

  /// Serializes this IntervenantTranslations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantTranslations&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'IntervenantTranslations(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class $IntervenantTranslationsCopyWith<$Res>  {
  factory $IntervenantTranslationsCopyWith(IntervenantTranslations value, $Res Function(IntervenantTranslations) _then) = _$IntervenantTranslationsCopyWithImpl;
@useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class _$IntervenantTranslationsCopyWithImpl<$Res>
    implements $IntervenantTranslationsCopyWith<$Res> {
  _$IntervenantTranslationsCopyWithImpl(this._self, this._then);

  final IntervenantTranslations _self;
  final $Res Function(IntervenantTranslations) _then;

/// Create a copy of IntervenantTranslations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? title = freezed,Object? bio = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IntervenantTranslations].
extension IntervenantTranslationsPatterns on IntervenantTranslations {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantTranslations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantTranslations() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantTranslations value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantTranslations():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantTranslations value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantTranslations() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? title,  String? bio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntervenantTranslations() when $default != null:
return $default(_that.name,_that.title,_that.bio);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? title,  String? bio)  $default,) {final _that = this;
switch (_that) {
case _IntervenantTranslations():
return $default(_that.name,_that.title,_that.bio);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? title,  String? bio)?  $default,) {final _that = this;
switch (_that) {
case _IntervenantTranslations() when $default != null:
return $default(_that.name,_that.title,_that.bio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantTranslations implements IntervenantTranslations {
   _IntervenantTranslations({this.name, this.title, this.bio});
  factory _IntervenantTranslations.fromJson(Map<String, dynamic> json) => _$IntervenantTranslationsFromJson(json);

@override final  String? name;
@override final  String? title;
@override final  String? bio;

/// Create a copy of IntervenantTranslations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantTranslationsCopyWith<_IntervenantTranslations> get copyWith => __$IntervenantTranslationsCopyWithImpl<_IntervenantTranslations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantTranslationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantTranslations&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'IntervenantTranslations(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class _$IntervenantTranslationsCopyWith<$Res> implements $IntervenantTranslationsCopyWith<$Res> {
  factory _$IntervenantTranslationsCopyWith(_IntervenantTranslations value, $Res Function(_IntervenantTranslations) _then) = __$IntervenantTranslationsCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class __$IntervenantTranslationsCopyWithImpl<$Res>
    implements _$IntervenantTranslationsCopyWith<$Res> {
  __$IntervenantTranslationsCopyWithImpl(this._self, this._then);

  final _IntervenantTranslations _self;
  final $Res Function(_IntervenantTranslations) _then;

/// Create a copy of IntervenantTranslations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? title = freezed,Object? bio = freezed,}) {
  return _then(_IntervenantTranslations(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LibraryAuthor {

 String get id; String get slug; String get name;
/// Create a copy of LibraryAuthor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<LibraryAuthor> get copyWith => _$LibraryAuthorCopyWithImpl<LibraryAuthor>(this as LibraryAuthor, _$identity);

  /// Serializes this LibraryAuthor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name);

@override
String toString() {
  return 'LibraryAuthor(id: $id, slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class $LibraryAuthorCopyWith<$Res>  {
  factory $LibraryAuthorCopyWith(LibraryAuthor value, $Res Function(LibraryAuthor) _then) = _$LibraryAuthorCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String name
});




}
/// @nodoc
class _$LibraryAuthorCopyWithImpl<$Res>
    implements $LibraryAuthorCopyWith<$Res> {
  _$LibraryAuthorCopyWithImpl(this._self, this._then);

  final LibraryAuthor _self;
  final $Res Function(LibraryAuthor) _then;

/// Create a copy of LibraryAuthor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryAuthor].
extension LibraryAuthorPatterns on LibraryAuthor {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryAuthor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryAuthor() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryAuthor value)  $default,){
final _that = this;
switch (_that) {
case _LibraryAuthor():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryAuthor value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryAuthor() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryAuthor() when $default != null:
return $default(_that.id,_that.slug,_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String name)  $default,) {final _that = this;
switch (_that) {
case _LibraryAuthor():
return $default(_that.id,_that.slug,_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String name)?  $default,) {final _that = this;
switch (_that) {
case _LibraryAuthor() when $default != null:
return $default(_that.id,_that.slug,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryAuthor implements LibraryAuthor {
   _LibraryAuthor({required this.id, required this.slug, required this.name});
  factory _LibraryAuthor.fromJson(Map<String, dynamic> json) => _$LibraryAuthorFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String name;

/// Create a copy of LibraryAuthor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryAuthorCopyWith<_LibraryAuthor> get copyWith => __$LibraryAuthorCopyWithImpl<_LibraryAuthor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryAuthorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name);

@override
String toString() {
  return 'LibraryAuthor(id: $id, slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class _$LibraryAuthorCopyWith<$Res> implements $LibraryAuthorCopyWith<$Res> {
  factory _$LibraryAuthorCopyWith(_LibraryAuthor value, $Res Function(_LibraryAuthor) _then) = __$LibraryAuthorCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String name
});




}
/// @nodoc
class __$LibraryAuthorCopyWithImpl<$Res>
    implements _$LibraryAuthorCopyWith<$Res> {
  __$LibraryAuthorCopyWithImpl(this._self, this._then);

  final _LibraryAuthor _self;
  final $Res Function(_LibraryAuthor) _then;

/// Create a copy of LibraryAuthor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? name = null,}) {
  return _then(_LibraryAuthor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Tag {

 String get id; String get name; String get slug;
/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagCopyWith<Tag> get copyWith => _$TagCopyWithImpl<Tag>(this as Tag, _$identity);

  /// Serializes this Tag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tag&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'Tag(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class $TagCopyWith<$Res>  {
  factory $TagCopyWith(Tag value, $Res Function(Tag) _then) = _$TagCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug
});




}
/// @nodoc
class _$TagCopyWithImpl<$Res>
    implements $TagCopyWith<$Res> {
  _$TagCopyWithImpl(this._self, this._then);

  final Tag _self;
  final $Res Function(Tag) _then;

/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Tag].
extension TagPatterns on Tag {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tag() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tag value)  $default,){
final _that = this;
switch (_that) {
case _Tag():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tag value)?  $default,){
final _that = this;
switch (_that) {
case _Tag() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tag() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug)  $default,) {final _that = this;
switch (_that) {
case _Tag():
return $default(_that.id,_that.name,_that.slug);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug)?  $default,) {final _that = this;
switch (_that) {
case _Tag() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tag implements Tag {
   _Tag({required this.id, required this.name, required this.slug});
  factory _Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);

@override final  String id;
@override final  String name;
@override final  String slug;

/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagCopyWith<_Tag> get copyWith => __$TagCopyWithImpl<_Tag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tag&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'Tag(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$TagCopyWith<$Res> implements $TagCopyWith<$Res> {
  factory _$TagCopyWith(_Tag value, $Res Function(_Tag) _then) = __$TagCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug
});




}
/// @nodoc
class __$TagCopyWithImpl<$Res>
    implements _$TagCopyWith<$Res> {
  __$TagCopyWithImpl(this._self, this._then);

  final _Tag _self;
  final $Res Function(_Tag) _then;

/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,}) {
  return _then(_Tag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Emission {

 String get id; String get slug; String get title; String? get description; EmissionTranslations? get translations; String? get format; String? get coverUrl; String? get podcastImageUrl; Host? get host; int? get contentsCount; LibraryAuthor? get libraryAuthor; bool? get isActive; int? get episodesCount; String? get latestEpisodeDate; Category? get category;
/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmissionCopyWith<Emission> get copyWith => _$EmissionCopyWithImpl<Emission>(this as Emission, _$identity);

  /// Serializes this Emission to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Emission&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.format, format) || other.format == format)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.podcastImageUrl, podcastImageUrl) || other.podcastImageUrl == podcastImageUrl)&&(identical(other.host, host) || other.host == host)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.episodesCount, episodesCount) || other.episodesCount == episodesCount)&&(identical(other.latestEpisodeDate, latestEpisodeDate) || other.latestEpisodeDate == latestEpisodeDate)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,translations,format,coverUrl,podcastImageUrl,host,contentsCount,libraryAuthor,isActive,episodesCount,latestEpisodeDate,category);

@override
String toString() {
  return 'Emission(id: $id, slug: $slug, title: $title, description: $description, translations: $translations, format: $format, coverUrl: $coverUrl, podcastImageUrl: $podcastImageUrl, host: $host, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, isActive: $isActive, episodesCount: $episodesCount, latestEpisodeDate: $latestEpisodeDate, category: $category)';
}


}

/// @nodoc
abstract mixin class $EmissionCopyWith<$Res>  {
  factory $EmissionCopyWith(Emission value, $Res Function(Emission) _then) = _$EmissionCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String title, String? description, EmissionTranslations? translations, String? format, String? coverUrl, String? podcastImageUrl, Host? host, int? contentsCount, LibraryAuthor? libraryAuthor, bool? isActive, int? episodesCount, String? latestEpisodeDate, Category? category
});


$EmissionTranslationsCopyWith<$Res>? get translations;$HostCopyWith<$Res>? get host;$LibraryAuthorCopyWith<$Res>? get libraryAuthor;$CategoryCopyWith<$Res>? get category;

}
/// @nodoc
class _$EmissionCopyWithImpl<$Res>
    implements $EmissionCopyWith<$Res> {
  _$EmissionCopyWithImpl(this._self, this._then);

  final Emission _self;
  final $Res Function(Emission) _then;

/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? description = freezed,Object? translations = freezed,Object? format = freezed,Object? coverUrl = freezed,Object? podcastImageUrl = freezed,Object? host = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? isActive = freezed,Object? episodesCount = freezed,Object? latestEpisodeDate = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as EmissionTranslations?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,podcastImageUrl: freezed == podcastImageUrl ? _self.podcastImageUrl : podcastImageUrl // ignore: cast_nullable_to_non_nullable
as String?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as Host?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthor?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,episodesCount: freezed == episodesCount ? _self.episodesCount : episodesCount // ignore: cast_nullable_to_non_nullable
as int?,latestEpisodeDate: freezed == latestEpisodeDate ? _self.latestEpisodeDate : latestEpisodeDate // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,
  ));
}
/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $EmissionTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostCopyWith<$Res>? get host {
    if (_self.host == null) {
    return null;
  }

  return $HostCopyWith<$Res>(_self.host!, (value) {
    return _then(_self.copyWith(host: value));
  });
}/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [Emission].
extension EmissionPatterns on Emission {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Emission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Emission() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Emission value)  $default,){
final _that = this;
switch (_that) {
case _Emission():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Emission value)?  $default,){
final _that = this;
switch (_that) {
case _Emission() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String? description,  EmissionTranslations? translations,  String? format,  String? coverUrl,  String? podcastImageUrl,  Host? host,  int? contentsCount,  LibraryAuthor? libraryAuthor,  bool? isActive,  int? episodesCount,  String? latestEpisodeDate,  Category? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Emission() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.translations,_that.format,_that.coverUrl,_that.podcastImageUrl,_that.host,_that.contentsCount,_that.libraryAuthor,_that.isActive,_that.episodesCount,_that.latestEpisodeDate,_that.category);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String? description,  EmissionTranslations? translations,  String? format,  String? coverUrl,  String? podcastImageUrl,  Host? host,  int? contentsCount,  LibraryAuthor? libraryAuthor,  bool? isActive,  int? episodesCount,  String? latestEpisodeDate,  Category? category)  $default,) {final _that = this;
switch (_that) {
case _Emission():
return $default(_that.id,_that.slug,_that.title,_that.description,_that.translations,_that.format,_that.coverUrl,_that.podcastImageUrl,_that.host,_that.contentsCount,_that.libraryAuthor,_that.isActive,_that.episodesCount,_that.latestEpisodeDate,_that.category);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String title,  String? description,  EmissionTranslations? translations,  String? format,  String? coverUrl,  String? podcastImageUrl,  Host? host,  int? contentsCount,  LibraryAuthor? libraryAuthor,  bool? isActive,  int? episodesCount,  String? latestEpisodeDate,  Category? category)?  $default,) {final _that = this;
switch (_that) {
case _Emission() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.translations,_that.format,_that.coverUrl,_that.podcastImageUrl,_that.host,_that.contentsCount,_that.libraryAuthor,_that.isActive,_that.episodesCount,_that.latestEpisodeDate,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Emission implements Emission {
   _Emission({required this.id, required this.slug, required this.title, this.description, this.translations, this.format, this.coverUrl, this.podcastImageUrl, this.host, this.contentsCount, this.libraryAuthor, this.isActive, this.episodesCount, this.latestEpisodeDate, this.category});
  factory _Emission.fromJson(Map<String, dynamic> json) => _$EmissionFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String title;
@override final  String? description;
@override final  EmissionTranslations? translations;
@override final  String? format;
@override final  String? coverUrl;
@override final  String? podcastImageUrl;
@override final  Host? host;
@override final  int? contentsCount;
@override final  LibraryAuthor? libraryAuthor;
@override final  bool? isActive;
@override final  int? episodesCount;
@override final  String? latestEpisodeDate;
@override final  Category? category;

/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmissionCopyWith<_Emission> get copyWith => __$EmissionCopyWithImpl<_Emission>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmissionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Emission&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.format, format) || other.format == format)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.podcastImageUrl, podcastImageUrl) || other.podcastImageUrl == podcastImageUrl)&&(identical(other.host, host) || other.host == host)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.episodesCount, episodesCount) || other.episodesCount == episodesCount)&&(identical(other.latestEpisodeDate, latestEpisodeDate) || other.latestEpisodeDate == latestEpisodeDate)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,translations,format,coverUrl,podcastImageUrl,host,contentsCount,libraryAuthor,isActive,episodesCount,latestEpisodeDate,category);

@override
String toString() {
  return 'Emission(id: $id, slug: $slug, title: $title, description: $description, translations: $translations, format: $format, coverUrl: $coverUrl, podcastImageUrl: $podcastImageUrl, host: $host, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, isActive: $isActive, episodesCount: $episodesCount, latestEpisodeDate: $latestEpisodeDate, category: $category)';
}


}

/// @nodoc
abstract mixin class _$EmissionCopyWith<$Res> implements $EmissionCopyWith<$Res> {
  factory _$EmissionCopyWith(_Emission value, $Res Function(_Emission) _then) = __$EmissionCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String title, String? description, EmissionTranslations? translations, String? format, String? coverUrl, String? podcastImageUrl, Host? host, int? contentsCount, LibraryAuthor? libraryAuthor, bool? isActive, int? episodesCount, String? latestEpisodeDate, Category? category
});


@override $EmissionTranslationsCopyWith<$Res>? get translations;@override $HostCopyWith<$Res>? get host;@override $LibraryAuthorCopyWith<$Res>? get libraryAuthor;@override $CategoryCopyWith<$Res>? get category;

}
/// @nodoc
class __$EmissionCopyWithImpl<$Res>
    implements _$EmissionCopyWith<$Res> {
  __$EmissionCopyWithImpl(this._self, this._then);

  final _Emission _self;
  final $Res Function(_Emission) _then;

/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? description = freezed,Object? translations = freezed,Object? format = freezed,Object? coverUrl = freezed,Object? podcastImageUrl = freezed,Object? host = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? isActive = freezed,Object? episodesCount = freezed,Object? latestEpisodeDate = freezed,Object? category = freezed,}) {
  return _then(_Emission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as EmissionTranslations?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,podcastImageUrl: freezed == podcastImageUrl ? _self.podcastImageUrl : podcastImageUrl // ignore: cast_nullable_to_non_nullable
as String?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as Host?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthor?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,episodesCount: freezed == episodesCount ? _self.episodesCount : episodesCount // ignore: cast_nullable_to_non_nullable
as int?,latestEpisodeDate: freezed == latestEpisodeDate ? _self.latestEpisodeDate : latestEpisodeDate // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,
  ));
}

/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $EmissionTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostCopyWith<$Res>? get host {
    if (_self.host == null) {
    return null;
  }

  return $HostCopyWith<$Res>(_self.host!, (value) {
    return _then(_self.copyWith(host: value));
  });
}/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of Emission
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// @nodoc
mixin _$EmissionTranslations {

 String? get title; String? get description;
/// Create a copy of EmissionTranslations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmissionTranslationsCopyWith<EmissionTranslations> get copyWith => _$EmissionTranslationsCopyWithImpl<EmissionTranslations>(this as EmissionTranslations, _$identity);

  /// Serializes this EmissionTranslations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmissionTranslations&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description);

@override
String toString() {
  return 'EmissionTranslations(title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class $EmissionTranslationsCopyWith<$Res>  {
  factory $EmissionTranslationsCopyWith(EmissionTranslations value, $Res Function(EmissionTranslations) _then) = _$EmissionTranslationsCopyWithImpl;
@useResult
$Res call({
 String? title, String? description
});




}
/// @nodoc
class _$EmissionTranslationsCopyWithImpl<$Res>
    implements $EmissionTranslationsCopyWith<$Res> {
  _$EmissionTranslationsCopyWithImpl(this._self, this._then);

  final EmissionTranslations _self;
  final $Res Function(EmissionTranslations) _then;

/// Create a copy of EmissionTranslations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EmissionTranslations].
extension EmissionTranslationsPatterns on EmissionTranslations {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmissionTranslations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmissionTranslations() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmissionTranslations value)  $default,){
final _that = this;
switch (_that) {
case _EmissionTranslations():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmissionTranslations value)?  $default,){
final _that = this;
switch (_that) {
case _EmissionTranslations() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmissionTranslations() when $default != null:
return $default(_that.title,_that.description);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? description)  $default,) {final _that = this;
switch (_that) {
case _EmissionTranslations():
return $default(_that.title,_that.description);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _EmissionTranslations() when $default != null:
return $default(_that.title,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmissionTranslations implements EmissionTranslations {
   _EmissionTranslations({this.title, this.description});
  factory _EmissionTranslations.fromJson(Map<String, dynamic> json) => _$EmissionTranslationsFromJson(json);

@override final  String? title;
@override final  String? description;

/// Create a copy of EmissionTranslations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmissionTranslationsCopyWith<_EmissionTranslations> get copyWith => __$EmissionTranslationsCopyWithImpl<_EmissionTranslations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmissionTranslationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmissionTranslations&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description);

@override
String toString() {
  return 'EmissionTranslations(title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class _$EmissionTranslationsCopyWith<$Res> implements $EmissionTranslationsCopyWith<$Res> {
  factory _$EmissionTranslationsCopyWith(_EmissionTranslations value, $Res Function(_EmissionTranslations) _then) = __$EmissionTranslationsCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description
});




}
/// @nodoc
class __$EmissionTranslationsCopyWithImpl<$Res>
    implements _$EmissionTranslationsCopyWith<$Res> {
  __$EmissionTranslationsCopyWithImpl(this._self, this._then);

  final _EmissionTranslations _self;
  final $Res Function(_EmissionTranslations) _then;

/// Create a copy of EmissionTranslations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,}) {
  return _then(_EmissionTranslations(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Host {

 String get id; String get name; String get slug; String? get title; List<String>? get roles; String? get bio; HostTranslations? get translations; String? get photoUrl; String? get coverUrl; String? get email; String? get phone; String? get website; String? get churchId; int? get contentsCount; LibraryAuthor? get libraryAuthor;
/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostCopyWith<Host> get copyWith => _$HostCopyWithImpl<Host>(this as Host, _$identity);

  /// Serializes this Host to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Host&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor);

@override
String toString() {
  return 'Host(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor)';
}


}

/// @nodoc
abstract mixin class $HostCopyWith<$Res>  {
  factory $HostCopyWith(Host value, $Res Function(Host) _then) = _$HostCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug, String? title, List<String>? roles, String? bio, HostTranslations? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthor? libraryAuthor
});


$HostTranslationsCopyWith<$Res>? get translations;$LibraryAuthorCopyWith<$Res>? get libraryAuthor;

}
/// @nodoc
class _$HostCopyWithImpl<$Res>
    implements $HostCopyWith<$Res> {
  _$HostCopyWithImpl(this._self, this._then);

  final Host _self;
  final $Res Function(Host) _then;

/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as HostTranslations?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthor?,
  ));
}
/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $HostTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}
}


/// Adds pattern-matching-related methods to [Host].
extension HostPatterns on Host {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Host value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Host() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Host value)  $default,){
final _that = this;
switch (_that) {
case _Host():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Host value)?  $default,){
final _that = this;
switch (_that) {
case _Host() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String? title,  List<String>? roles,  String? bio,  HostTranslations? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthor? libraryAuthor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Host() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String? title,  List<String>? roles,  String? bio,  HostTranslations? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthor? libraryAuthor)  $default,) {final _that = this;
switch (_that) {
case _Host():
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug,  String? title,  List<String>? roles,  String? bio,  HostTranslations? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthor? libraryAuthor)?  $default,) {final _that = this;
switch (_that) {
case _Host() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Host implements Host {
   _Host({required this.id, required this.name, required this.slug, this.title, final  List<String>? roles, this.bio, this.translations, this.photoUrl, this.coverUrl, this.email, this.phone, this.website, this.churchId, this.contentsCount, this.libraryAuthor}): _roles = roles;
  factory _Host.fromJson(Map<String, dynamic> json) => _$HostFromJson(json);

@override final  String id;
@override final  String name;
@override final  String slug;
@override final  String? title;
 final  List<String>? _roles;
@override List<String>? get roles {
  final value = _roles;
  if (value == null) return null;
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? bio;
@override final  HostTranslations? translations;
@override final  String? photoUrl;
@override final  String? coverUrl;
@override final  String? email;
@override final  String? phone;
@override final  String? website;
@override final  String? churchId;
@override final  int? contentsCount;
@override final  LibraryAuthor? libraryAuthor;

/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostCopyWith<_Host> get copyWith => __$HostCopyWithImpl<_Host>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Host&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(_roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor);

@override
String toString() {
  return 'Host(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor)';
}


}

/// @nodoc
abstract mixin class _$HostCopyWith<$Res> implements $HostCopyWith<$Res> {
  factory _$HostCopyWith(_Host value, $Res Function(_Host) _then) = __$HostCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug, String? title, List<String>? roles, String? bio, HostTranslations? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthor? libraryAuthor
});


@override $HostTranslationsCopyWith<$Res>? get translations;@override $LibraryAuthorCopyWith<$Res>? get libraryAuthor;

}
/// @nodoc
class __$HostCopyWithImpl<$Res>
    implements _$HostCopyWith<$Res> {
  __$HostCopyWithImpl(this._self, this._then);

  final _Host _self;
  final $Res Function(_Host) _then;

/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,}) {
  return _then(_Host(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as HostTranslations?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthor?,
  ));
}

/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $HostTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Host
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}
}


/// @nodoc
mixin _$HostTranslations {

 String? get name; String? get title; String? get bio;
/// Create a copy of HostTranslations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostTranslationsCopyWith<HostTranslations> get copyWith => _$HostTranslationsCopyWithImpl<HostTranslations>(this as HostTranslations, _$identity);

  /// Serializes this HostTranslations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostTranslations&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'HostTranslations(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class $HostTranslationsCopyWith<$Res>  {
  factory $HostTranslationsCopyWith(HostTranslations value, $Res Function(HostTranslations) _then) = _$HostTranslationsCopyWithImpl;
@useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class _$HostTranslationsCopyWithImpl<$Res>
    implements $HostTranslationsCopyWith<$Res> {
  _$HostTranslationsCopyWithImpl(this._self, this._then);

  final HostTranslations _self;
  final $Res Function(HostTranslations) _then;

/// Create a copy of HostTranslations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? title = freezed,Object? bio = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HostTranslations].
extension HostTranslationsPatterns on HostTranslations {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostTranslations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostTranslations() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostTranslations value)  $default,){
final _that = this;
switch (_that) {
case _HostTranslations():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostTranslations value)?  $default,){
final _that = this;
switch (_that) {
case _HostTranslations() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? title,  String? bio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostTranslations() when $default != null:
return $default(_that.name,_that.title,_that.bio);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? title,  String? bio)  $default,) {final _that = this;
switch (_that) {
case _HostTranslations():
return $default(_that.name,_that.title,_that.bio);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? title,  String? bio)?  $default,) {final _that = this;
switch (_that) {
case _HostTranslations() when $default != null:
return $default(_that.name,_that.title,_that.bio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostTranslations implements HostTranslations {
   _HostTranslations({this.name, this.title, this.bio});
  factory _HostTranslations.fromJson(Map<String, dynamic> json) => _$HostTranslationsFromJson(json);

@override final  String? name;
@override final  String? title;
@override final  String? bio;

/// Create a copy of HostTranslations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostTranslationsCopyWith<_HostTranslations> get copyWith => __$HostTranslationsCopyWithImpl<_HostTranslations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostTranslationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostTranslations&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'HostTranslations(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class _$HostTranslationsCopyWith<$Res> implements $HostTranslationsCopyWith<$Res> {
  factory _$HostTranslationsCopyWith(_HostTranslations value, $Res Function(_HostTranslations) _then) = __$HostTranslationsCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class __$HostTranslationsCopyWithImpl<$Res>
    implements _$HostTranslationsCopyWith<$Res> {
  __$HostTranslationsCopyWithImpl(this._self, this._then);

  final _HostTranslations _self;
  final $Res Function(_HostTranslations) _then;

/// Create a copy of HostTranslations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? title = freezed,Object? bio = freezed,}) {
  return _then(_HostTranslations(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PageMeta {

 int get total; int get page; int get perPage; int get lastPage;
/// Create a copy of PageMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageMetaCopyWith<PageMeta> get copyWith => _$PageMetaCopyWithImpl<PageMeta>(this as PageMeta, _$identity);

  /// Serializes this PageMeta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageMeta&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,perPage,lastPage);

@override
String toString() {
  return 'PageMeta(total: $total, page: $page, perPage: $perPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class $PageMetaCopyWith<$Res>  {
  factory $PageMetaCopyWith(PageMeta value, $Res Function(PageMeta) _then) = _$PageMetaCopyWithImpl;
@useResult
$Res call({
 int total, int page, int perPage, int lastPage
});




}
/// @nodoc
class _$PageMetaCopyWithImpl<$Res>
    implements $PageMetaCopyWith<$Res> {
  _$PageMetaCopyWithImpl(this._self, this._then);

  final PageMeta _self;
  final $Res Function(PageMeta) _then;

/// Create a copy of PageMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? page = null,Object? perPage = null,Object? lastPage = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PageMeta].
extension PageMetaPatterns on PageMeta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageMeta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageMeta value)  $default,){
final _that = this;
switch (_that) {
case _PageMeta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageMeta value)?  $default,){
final _that = this;
switch (_that) {
case _PageMeta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int total,  int page,  int perPage,  int lastPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageMeta() when $default != null:
return $default(_that.total,_that.page,_that.perPage,_that.lastPage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int total,  int page,  int perPage,  int lastPage)  $default,) {final _that = this;
switch (_that) {
case _PageMeta():
return $default(_that.total,_that.page,_that.perPage,_that.lastPage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int total,  int page,  int perPage,  int lastPage)?  $default,) {final _that = this;
switch (_that) {
case _PageMeta() when $default != null:
return $default(_that.total,_that.page,_that.perPage,_that.lastPage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageMeta implements PageMeta {
   _PageMeta({required this.total, required this.page, required this.perPage, required this.lastPage});
  factory _PageMeta.fromJson(Map<String, dynamic> json) => _$PageMetaFromJson(json);

@override final  int total;
@override final  int page;
@override final  int perPage;
@override final  int lastPage;

/// Create a copy of PageMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageMetaCopyWith<_PageMeta> get copyWith => __$PageMetaCopyWithImpl<_PageMeta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageMetaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageMeta&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,perPage,lastPage);

@override
String toString() {
  return 'PageMeta(total: $total, page: $page, perPage: $perPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class _$PageMetaCopyWith<$Res> implements $PageMetaCopyWith<$Res> {
  factory _$PageMetaCopyWith(_PageMeta value, $Res Function(_PageMeta) _then) = __$PageMetaCopyWithImpl;
@override @useResult
$Res call({
 int total, int page, int perPage, int lastPage
});




}
/// @nodoc
class __$PageMetaCopyWithImpl<$Res>
    implements _$PageMetaCopyWith<$Res> {
  __$PageMetaCopyWithImpl(this._self, this._then);

  final _PageMeta _self;
  final $Res Function(_PageMeta) _then;

/// Create a copy of PageMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? page = null,Object? perPage = null,Object? lastPage = null,}) {
  return _then(_PageMeta(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PageContent {

 List<Content> get data; PageMeta get meta;
/// Create a copy of PageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageContentCopyWith<PageContent> get copyWith => _$PageContentCopyWithImpl<PageContent>(this as PageContent, _$identity);

  /// Serializes this PageContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageContent&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),meta);

@override
String toString() {
  return 'PageContent(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $PageContentCopyWith<$Res>  {
  factory $PageContentCopyWith(PageContent value, $Res Function(PageContent) _then) = _$PageContentCopyWithImpl;
@useResult
$Res call({
 List<Content> data, PageMeta meta
});


$PageMetaCopyWith<$Res> get meta;

}
/// @nodoc
class _$PageContentCopyWithImpl<$Res>
    implements $PageContentCopyWith<$Res> {
  _$PageContentCopyWithImpl(this._self, this._then);

  final PageContent _self;
  final $Res Function(PageContent) _then;

/// Create a copy of PageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Content>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PageMeta,
  ));
}
/// Create a copy of PageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageMetaCopyWith<$Res> get meta {
  
  return $PageMetaCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [PageContent].
extension PageContentPatterns on PageContent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageContent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageContent value)  $default,){
final _that = this;
switch (_that) {
case _PageContent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageContent value)?  $default,){
final _that = this;
switch (_that) {
case _PageContent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Content> data,  PageMeta meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageContent() when $default != null:
return $default(_that.data,_that.meta);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Content> data,  PageMeta meta)  $default,) {final _that = this;
switch (_that) {
case _PageContent():
return $default(_that.data,_that.meta);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Content> data,  PageMeta meta)?  $default,) {final _that = this;
switch (_that) {
case _PageContent() when $default != null:
return $default(_that.data,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageContent implements PageContent {
   _PageContent({required final  List<Content> data, required this.meta}): _data = data;
  factory _PageContent.fromJson(Map<String, dynamic> json) => _$PageContentFromJson(json);

 final  List<Content> _data;
@override List<Content> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  PageMeta meta;

/// Create a copy of PageContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageContentCopyWith<_PageContent> get copyWith => __$PageContentCopyWithImpl<_PageContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageContentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageContent&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),meta);

@override
String toString() {
  return 'PageContent(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$PageContentCopyWith<$Res> implements $PageContentCopyWith<$Res> {
  factory _$PageContentCopyWith(_PageContent value, $Res Function(_PageContent) _then) = __$PageContentCopyWithImpl;
@override @useResult
$Res call({
 List<Content> data, PageMeta meta
});


@override $PageMetaCopyWith<$Res> get meta;

}
/// @nodoc
class __$PageContentCopyWithImpl<$Res>
    implements _$PageContentCopyWith<$Res> {
  __$PageContentCopyWithImpl(this._self, this._then);

  final _PageContent _self;
  final $Res Function(_PageContent) _then;

/// Create a copy of PageContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_PageContent(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Content>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PageMeta,
  ));
}

/// Create a copy of PageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageMetaCopyWith<$Res> get meta {
  
  return $PageMetaCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$HomeHeroSlide {

 String get id; String get title; String get description; String get image; String get video; String get cta1; String get cta2; String get ctaLink1; String get ctaLink2; int get durationSeconds; int get order; bool get isActive;
/// Create a copy of HomeHeroSlide
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeHeroSlideCopyWith<HomeHeroSlide> get copyWith => _$HomeHeroSlideCopyWithImpl<HomeHeroSlide>(this as HomeHeroSlide, _$identity);

  /// Serializes this HomeHeroSlide to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeHeroSlide&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image)&&(identical(other.video, video) || other.video == video)&&(identical(other.cta1, cta1) || other.cta1 == cta1)&&(identical(other.cta2, cta2) || other.cta2 == cta2)&&(identical(other.ctaLink1, ctaLink1) || other.ctaLink1 == ctaLink1)&&(identical(other.ctaLink2, ctaLink2) || other.ctaLink2 == ctaLink2)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.order, order) || other.order == order)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,image,video,cta1,cta2,ctaLink1,ctaLink2,durationSeconds,order,isActive);

@override
String toString() {
  return 'HomeHeroSlide(id: $id, title: $title, description: $description, image: $image, video: $video, cta1: $cta1, cta2: $cta2, ctaLink1: $ctaLink1, ctaLink2: $ctaLink2, durationSeconds: $durationSeconds, order: $order, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $HomeHeroSlideCopyWith<$Res>  {
  factory $HomeHeroSlideCopyWith(HomeHeroSlide value, $Res Function(HomeHeroSlide) _then) = _$HomeHeroSlideCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, String image, String video, String cta1, String cta2, String ctaLink1, String ctaLink2, int durationSeconds, int order, bool isActive
});




}
/// @nodoc
class _$HomeHeroSlideCopyWithImpl<$Res>
    implements $HomeHeroSlideCopyWith<$Res> {
  _$HomeHeroSlideCopyWithImpl(this._self, this._then);

  final HomeHeroSlide _self;
  final $Res Function(HomeHeroSlide) _then;

/// Create a copy of HomeHeroSlide
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? image = null,Object? video = null,Object? cta1 = null,Object? cta2 = null,Object? ctaLink1 = null,Object? ctaLink2 = null,Object? durationSeconds = null,Object? order = null,Object? isActive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as String,cta1: null == cta1 ? _self.cta1 : cta1 // ignore: cast_nullable_to_non_nullable
as String,cta2: null == cta2 ? _self.cta2 : cta2 // ignore: cast_nullable_to_non_nullable
as String,ctaLink1: null == ctaLink1 ? _self.ctaLink1 : ctaLink1 // ignore: cast_nullable_to_non_nullable
as String,ctaLink2: null == ctaLink2 ? _self.ctaLink2 : ctaLink2 // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeHeroSlide].
extension HomeHeroSlidePatterns on HomeHeroSlide {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeHeroSlide value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeHeroSlide() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeHeroSlide value)  $default,){
final _that = this;
switch (_that) {
case _HomeHeroSlide():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeHeroSlide value)?  $default,){
final _that = this;
switch (_that) {
case _HomeHeroSlide() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String image,  String video,  String cta1,  String cta2,  String ctaLink1,  String ctaLink2,  int durationSeconds,  int order,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeHeroSlide() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.image,_that.video,_that.cta1,_that.cta2,_that.ctaLink1,_that.ctaLink2,_that.durationSeconds,_that.order,_that.isActive);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String image,  String video,  String cta1,  String cta2,  String ctaLink1,  String ctaLink2,  int durationSeconds,  int order,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _HomeHeroSlide():
return $default(_that.id,_that.title,_that.description,_that.image,_that.video,_that.cta1,_that.cta2,_that.ctaLink1,_that.ctaLink2,_that.durationSeconds,_that.order,_that.isActive);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  String image,  String video,  String cta1,  String cta2,  String ctaLink1,  String ctaLink2,  int durationSeconds,  int order,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _HomeHeroSlide() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.image,_that.video,_that.cta1,_that.cta2,_that.ctaLink1,_that.ctaLink2,_that.durationSeconds,_that.order,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeHeroSlide implements HomeHeroSlide {
   _HomeHeroSlide({required this.id, required this.title, required this.description, required this.image, required this.video, required this.cta1, required this.cta2, required this.ctaLink1, required this.ctaLink2, required this.durationSeconds, this.order = 0, this.isActive = true});
  factory _HomeHeroSlide.fromJson(Map<String, dynamic> json) => _$HomeHeroSlideFromJson(json);

@override final  String id;
@override final  String title;
@override final  String description;
@override final  String image;
@override final  String video;
@override final  String cta1;
@override final  String cta2;
@override final  String ctaLink1;
@override final  String ctaLink2;
@override final  int durationSeconds;
@override@JsonKey() final  int order;
@override@JsonKey() final  bool isActive;

/// Create a copy of HomeHeroSlide
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeHeroSlideCopyWith<_HomeHeroSlide> get copyWith => __$HomeHeroSlideCopyWithImpl<_HomeHeroSlide>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeHeroSlideToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeHeroSlide&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image)&&(identical(other.video, video) || other.video == video)&&(identical(other.cta1, cta1) || other.cta1 == cta1)&&(identical(other.cta2, cta2) || other.cta2 == cta2)&&(identical(other.ctaLink1, ctaLink1) || other.ctaLink1 == ctaLink1)&&(identical(other.ctaLink2, ctaLink2) || other.ctaLink2 == ctaLink2)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.order, order) || other.order == order)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,image,video,cta1,cta2,ctaLink1,ctaLink2,durationSeconds,order,isActive);

@override
String toString() {
  return 'HomeHeroSlide(id: $id, title: $title, description: $description, image: $image, video: $video, cta1: $cta1, cta2: $cta2, ctaLink1: $ctaLink1, ctaLink2: $ctaLink2, durationSeconds: $durationSeconds, order: $order, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$HomeHeroSlideCopyWith<$Res> implements $HomeHeroSlideCopyWith<$Res> {
  factory _$HomeHeroSlideCopyWith(_HomeHeroSlide value, $Res Function(_HomeHeroSlide) _then) = __$HomeHeroSlideCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, String image, String video, String cta1, String cta2, String ctaLink1, String ctaLink2, int durationSeconds, int order, bool isActive
});




}
/// @nodoc
class __$HomeHeroSlideCopyWithImpl<$Res>
    implements _$HomeHeroSlideCopyWith<$Res> {
  __$HomeHeroSlideCopyWithImpl(this._self, this._then);

  final _HomeHeroSlide _self;
  final $Res Function(_HomeHeroSlide) _then;

/// Create a copy of HomeHeroSlide
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? image = null,Object? video = null,Object? cta1 = null,Object? cta2 = null,Object? ctaLink1 = null,Object? ctaLink2 = null,Object? durationSeconds = null,Object? order = null,Object? isActive = null,}) {
  return _then(_HomeHeroSlide(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as String,cta1: null == cta1 ? _self.cta1 : cta1 // ignore: cast_nullable_to_non_nullable
as String,cta2: null == cta2 ? _self.cta2 : cta2 // ignore: cast_nullable_to_non_nullable
as String,ctaLink1: null == ctaLink1 ? _self.ctaLink1 : ctaLink1 // ignore: cast_nullable_to_non_nullable
as String,ctaLink2: null == ctaLink2 ? _self.ctaLink2 : ctaLink2 // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
