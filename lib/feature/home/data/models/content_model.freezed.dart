// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentModel {

 String? get id; String? get title; String? get slug; String? get type; String? get description; String? get body; ContentTranslationsModel? get translations; String? get videoUrl; String? get audioUrl; int? get durationSeconds; String? get thumbnailUrl; List<SubtitleModel>? get subtitles; String? get transcript; List<String>? get sources; bool? get isFeatured; bool? get isKids; bool? get isPublished; String? get publishedAt; String? get scheduledAt; int? get viewsCount; CategoryModel? get category; IntervenantModel? get intervenant; List<TagModel>? get tags; EmissionModel? get emission; int? get season; int? get episodeNumber;
/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentModelCopyWith<ContentModel> get copyWith => _$ContentModelCopyWithImpl<ContentModel>(this as ContentModel, _$identity);

  /// Serializes this ContentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other.subtitles, subtitles)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other.sources, sources)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&(identical(other.isKids, isKids) || other.isKids == isKids)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.category, category) || other.category == category)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.emission, emission) || other.emission == emission)&&(identical(other.season, season) || other.season == season)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,slug,type,description,body,translations,videoUrl,audioUrl,durationSeconds,thumbnailUrl,const DeepCollectionEquality().hash(subtitles),transcript,const DeepCollectionEquality().hash(sources),isFeatured,isKids,isPublished,publishedAt,scheduledAt,viewsCount,category,intervenant,const DeepCollectionEquality().hash(tags),emission,season,episodeNumber]);

@override
String toString() {
  return 'ContentModel(id: $id, title: $title, slug: $slug, type: $type, description: $description, body: $body, translations: $translations, videoUrl: $videoUrl, audioUrl: $audioUrl, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl, subtitles: $subtitles, transcript: $transcript, sources: $sources, isFeatured: $isFeatured, isKids: $isKids, isPublished: $isPublished, publishedAt: $publishedAt, scheduledAt: $scheduledAt, viewsCount: $viewsCount, category: $category, intervenant: $intervenant, tags: $tags, emission: $emission, season: $season, episodeNumber: $episodeNumber)';
}


}

/// @nodoc
abstract mixin class $ContentModelCopyWith<$Res>  {
  factory $ContentModelCopyWith(ContentModel value, $Res Function(ContentModel) _then) = _$ContentModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? title, String? slug, String? type, String? description, String? body, ContentTranslationsModel? translations, String? videoUrl, String? audioUrl, int? durationSeconds, String? thumbnailUrl, List<SubtitleModel>? subtitles, String? transcript, List<String>? sources, bool? isFeatured, bool? isKids, bool? isPublished, String? publishedAt, String? scheduledAt, int? viewsCount, CategoryModel? category, IntervenantModel? intervenant, List<TagModel>? tags, EmissionModel? emission, int? season, int? episodeNumber
});


$ContentTranslationsModelCopyWith<$Res>? get translations;$CategoryModelCopyWith<$Res>? get category;$IntervenantModelCopyWith<$Res>? get intervenant;$EmissionModelCopyWith<$Res>? get emission;

}
/// @nodoc
class _$ContentModelCopyWithImpl<$Res>
    implements $ContentModelCopyWith<$Res> {
  _$ContentModelCopyWithImpl(this._self, this._then);

  final ContentModel _self;
  final $Res Function(ContentModel) _then;

/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? slug = freezed,Object? type = freezed,Object? description = freezed,Object? body = freezed,Object? translations = freezed,Object? videoUrl = freezed,Object? audioUrl = freezed,Object? durationSeconds = freezed,Object? thumbnailUrl = freezed,Object? subtitles = freezed,Object? transcript = freezed,Object? sources = freezed,Object? isFeatured = freezed,Object? isKids = freezed,Object? isPublished = freezed,Object? publishedAt = freezed,Object? scheduledAt = freezed,Object? viewsCount = freezed,Object? category = freezed,Object? intervenant = freezed,Object? tags = freezed,Object? emission = freezed,Object? season = freezed,Object? episodeNumber = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as ContentTranslationsModel?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,subtitles: freezed == subtitles ? _self.subtitles : subtitles // ignore: cast_nullable_to_non_nullable
as List<SubtitleModel>?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>?,isFeatured: freezed == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool?,isKids: freezed == isKids ? _self.isKids : isKids // ignore: cast_nullable_to_non_nullable
as bool?,isPublished: freezed == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,viewsCount: freezed == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryModel?,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as IntervenantModel?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagModel>?,emission: freezed == emission ? _self.emission : emission // ignore: cast_nullable_to_non_nullable
as EmissionModel?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContentTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $ContentTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryModelCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantModelCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $IntervenantModelCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionModelCopyWith<$Res>? get emission {
    if (_self.emission == null) {
    return null;
  }

  return $EmissionModelCopyWith<$Res>(_self.emission!, (value) {
    return _then(_self.copyWith(emission: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContentModel].
extension ContentModelPatterns on ContentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentModel value)  $default,){
final _that = this;
switch (_that) {
case _ContentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentModel value)?  $default,){
final _that = this;
switch (_that) {
case _ContentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? title,  String? slug,  String? type,  String? description,  String? body,  ContentTranslationsModel? translations,  String? videoUrl,  String? audioUrl,  int? durationSeconds,  String? thumbnailUrl,  List<SubtitleModel>? subtitles,  String? transcript,  List<String>? sources,  bool? isFeatured,  bool? isKids,  bool? isPublished,  String? publishedAt,  String? scheduledAt,  int? viewsCount,  CategoryModel? category,  IntervenantModel? intervenant,  List<TagModel>? tags,  EmissionModel? emission,  int? season,  int? episodeNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? title,  String? slug,  String? type,  String? description,  String? body,  ContentTranslationsModel? translations,  String? videoUrl,  String? audioUrl,  int? durationSeconds,  String? thumbnailUrl,  List<SubtitleModel>? subtitles,  String? transcript,  List<String>? sources,  bool? isFeatured,  bool? isKids,  bool? isPublished,  String? publishedAt,  String? scheduledAt,  int? viewsCount,  CategoryModel? category,  IntervenantModel? intervenant,  List<TagModel>? tags,  EmissionModel? emission,  int? season,  int? episodeNumber)  $default,) {final _that = this;
switch (_that) {
case _ContentModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? title,  String? slug,  String? type,  String? description,  String? body,  ContentTranslationsModel? translations,  String? videoUrl,  String? audioUrl,  int? durationSeconds,  String? thumbnailUrl,  List<SubtitleModel>? subtitles,  String? transcript,  List<String>? sources,  bool? isFeatured,  bool? isKids,  bool? isPublished,  String? publishedAt,  String? scheduledAt,  int? viewsCount,  CategoryModel? category,  IntervenantModel? intervenant,  List<TagModel>? tags,  EmissionModel? emission,  int? season,  int? episodeNumber)?  $default,) {final _that = this;
switch (_that) {
case _ContentModel() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.type,_that.description,_that.body,_that.translations,_that.videoUrl,_that.audioUrl,_that.durationSeconds,_that.thumbnailUrl,_that.subtitles,_that.transcript,_that.sources,_that.isFeatured,_that.isKids,_that.isPublished,_that.publishedAt,_that.scheduledAt,_that.viewsCount,_that.category,_that.intervenant,_that.tags,_that.emission,_that.season,_that.episodeNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentModel implements ContentModel {
   _ContentModel({this.id, this.title, this.slug, this.type, this.description, this.body, this.translations, this.videoUrl, this.audioUrl, this.durationSeconds, this.thumbnailUrl, final  List<SubtitleModel>? subtitles, this.transcript, final  List<String>? sources, this.isFeatured, this.isKids, this.isPublished, this.publishedAt, this.scheduledAt, this.viewsCount, this.category, this.intervenant, final  List<TagModel>? tags, this.emission, this.season, this.episodeNumber}): _subtitles = subtitles,_sources = sources,_tags = tags;
  factory _ContentModel.fromJson(Map<String, dynamic> json) => _$ContentModelFromJson(json);

@override final  String? id;
@override final  String? title;
@override final  String? slug;
@override final  String? type;
@override final  String? description;
@override final  String? body;
@override final  ContentTranslationsModel? translations;
@override final  String? videoUrl;
@override final  String? audioUrl;
@override final  int? durationSeconds;
@override final  String? thumbnailUrl;
 final  List<SubtitleModel>? _subtitles;
@override List<SubtitleModel>? get subtitles {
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
@override final  CategoryModel? category;
@override final  IntervenantModel? intervenant;
 final  List<TagModel>? _tags;
@override List<TagModel>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  EmissionModel? emission;
@override final  int? season;
@override final  int? episodeNumber;

/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentModelCopyWith<_ContentModel> get copyWith => __$ContentModelCopyWithImpl<_ContentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other._subtitles, _subtitles)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other._sources, _sources)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&(identical(other.isKids, isKids) || other.isKids == isKids)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.category, category) || other.category == category)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.emission, emission) || other.emission == emission)&&(identical(other.season, season) || other.season == season)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,title,slug,type,description,body,translations,videoUrl,audioUrl,durationSeconds,thumbnailUrl,const DeepCollectionEquality().hash(_subtitles),transcript,const DeepCollectionEquality().hash(_sources),isFeatured,isKids,isPublished,publishedAt,scheduledAt,viewsCount,category,intervenant,const DeepCollectionEquality().hash(_tags),emission,season,episodeNumber]);

@override
String toString() {
  return 'ContentModel(id: $id, title: $title, slug: $slug, type: $type, description: $description, body: $body, translations: $translations, videoUrl: $videoUrl, audioUrl: $audioUrl, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl, subtitles: $subtitles, transcript: $transcript, sources: $sources, isFeatured: $isFeatured, isKids: $isKids, isPublished: $isPublished, publishedAt: $publishedAt, scheduledAt: $scheduledAt, viewsCount: $viewsCount, category: $category, intervenant: $intervenant, tags: $tags, emission: $emission, season: $season, episodeNumber: $episodeNumber)';
}


}

/// @nodoc
abstract mixin class _$ContentModelCopyWith<$Res> implements $ContentModelCopyWith<$Res> {
  factory _$ContentModelCopyWith(_ContentModel value, $Res Function(_ContentModel) _then) = __$ContentModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? title, String? slug, String? type, String? description, String? body, ContentTranslationsModel? translations, String? videoUrl, String? audioUrl, int? durationSeconds, String? thumbnailUrl, List<SubtitleModel>? subtitles, String? transcript, List<String>? sources, bool? isFeatured, bool? isKids, bool? isPublished, String? publishedAt, String? scheduledAt, int? viewsCount, CategoryModel? category, IntervenantModel? intervenant, List<TagModel>? tags, EmissionModel? emission, int? season, int? episodeNumber
});


@override $ContentTranslationsModelCopyWith<$Res>? get translations;@override $CategoryModelCopyWith<$Res>? get category;@override $IntervenantModelCopyWith<$Res>? get intervenant;@override $EmissionModelCopyWith<$Res>? get emission;

}
/// @nodoc
class __$ContentModelCopyWithImpl<$Res>
    implements _$ContentModelCopyWith<$Res> {
  __$ContentModelCopyWithImpl(this._self, this._then);

  final _ContentModel _self;
  final $Res Function(_ContentModel) _then;

/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? slug = freezed,Object? type = freezed,Object? description = freezed,Object? body = freezed,Object? translations = freezed,Object? videoUrl = freezed,Object? audioUrl = freezed,Object? durationSeconds = freezed,Object? thumbnailUrl = freezed,Object? subtitles = freezed,Object? transcript = freezed,Object? sources = freezed,Object? isFeatured = freezed,Object? isKids = freezed,Object? isPublished = freezed,Object? publishedAt = freezed,Object? scheduledAt = freezed,Object? viewsCount = freezed,Object? category = freezed,Object? intervenant = freezed,Object? tags = freezed,Object? emission = freezed,Object? season = freezed,Object? episodeNumber = freezed,}) {
  return _then(_ContentModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as ContentTranslationsModel?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,subtitles: freezed == subtitles ? _self._subtitles : subtitles // ignore: cast_nullable_to_non_nullable
as List<SubtitleModel>?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,sources: freezed == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>?,isFeatured: freezed == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool?,isKids: freezed == isKids ? _self.isKids : isKids // ignore: cast_nullable_to_non_nullable
as bool?,isPublished: freezed == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,viewsCount: freezed == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryModel?,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as IntervenantModel?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagModel>?,emission: freezed == emission ? _self.emission : emission // ignore: cast_nullable_to_non_nullable
as EmissionModel?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContentTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $ContentTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryModelCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantModelCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $IntervenantModelCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}/// Create a copy of ContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionModelCopyWith<$Res>? get emission {
    if (_self.emission == null) {
    return null;
  }

  return $EmissionModelCopyWith<$Res>(_self.emission!, (value) {
    return _then(_self.copyWith(emission: value));
  });
}
}


/// @nodoc
mixin _$ContentTranslationsModel {

 String? get title; String? get description; String? get body;
/// Create a copy of ContentTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentTranslationsModelCopyWith<ContentTranslationsModel> get copyWith => _$ContentTranslationsModelCopyWithImpl<ContentTranslationsModel>(this as ContentTranslationsModel, _$identity);

  /// Serializes this ContentTranslationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentTranslationsModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,body);

@override
String toString() {
  return 'ContentTranslationsModel(title: $title, description: $description, body: $body)';
}


}

/// @nodoc
abstract mixin class $ContentTranslationsModelCopyWith<$Res>  {
  factory $ContentTranslationsModelCopyWith(ContentTranslationsModel value, $Res Function(ContentTranslationsModel) _then) = _$ContentTranslationsModelCopyWithImpl;
@useResult
$Res call({
 String? title, String? description, String? body
});




}
/// @nodoc
class _$ContentTranslationsModelCopyWithImpl<$Res>
    implements $ContentTranslationsModelCopyWith<$Res> {
  _$ContentTranslationsModelCopyWithImpl(this._self, this._then);

  final ContentTranslationsModel _self;
  final $Res Function(ContentTranslationsModel) _then;

/// Create a copy of ContentTranslationsModel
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


/// Adds pattern-matching-related methods to [ContentTranslationsModel].
extension ContentTranslationsModelPatterns on ContentTranslationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentTranslationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentTranslationsModel value)  $default,){
final _that = this;
switch (_that) {
case _ContentTranslationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentTranslationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ContentTranslationsModel() when $default != null:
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
case _ContentTranslationsModel() when $default != null:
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
case _ContentTranslationsModel():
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
case _ContentTranslationsModel() when $default != null:
return $default(_that.title,_that.description,_that.body);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentTranslationsModel implements ContentTranslationsModel {
   _ContentTranslationsModel({this.title, this.description, this.body});
  factory _ContentTranslationsModel.fromJson(Map<String, dynamic> json) => _$ContentTranslationsModelFromJson(json);

@override final  String? title;
@override final  String? description;
@override final  String? body;

/// Create a copy of ContentTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentTranslationsModelCopyWith<_ContentTranslationsModel> get copyWith => __$ContentTranslationsModelCopyWithImpl<_ContentTranslationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentTranslationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentTranslationsModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,body);

@override
String toString() {
  return 'ContentTranslationsModel(title: $title, description: $description, body: $body)';
}


}

/// @nodoc
abstract mixin class _$ContentTranslationsModelCopyWith<$Res> implements $ContentTranslationsModelCopyWith<$Res> {
  factory _$ContentTranslationsModelCopyWith(_ContentTranslationsModel value, $Res Function(_ContentTranslationsModel) _then) = __$ContentTranslationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description, String? body
});




}
/// @nodoc
class __$ContentTranslationsModelCopyWithImpl<$Res>
    implements _$ContentTranslationsModelCopyWith<$Res> {
  __$ContentTranslationsModelCopyWithImpl(this._self, this._then);

  final _ContentTranslationsModel _self;
  final $Res Function(_ContentTranslationsModel) _then;

/// Create a copy of ContentTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,Object? body = freezed,}) {
  return _then(_ContentTranslationsModel(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SubtitleModel {

 String? get lang; String? get label; String? get url;
/// Create a copy of SubtitleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubtitleModelCopyWith<SubtitleModel> get copyWith => _$SubtitleModelCopyWithImpl<SubtitleModel>(this as SubtitleModel, _$identity);

  /// Serializes this SubtitleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubtitleModel&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lang,label,url);

@override
String toString() {
  return 'SubtitleModel(lang: $lang, label: $label, url: $url)';
}


}

/// @nodoc
abstract mixin class $SubtitleModelCopyWith<$Res>  {
  factory $SubtitleModelCopyWith(SubtitleModel value, $Res Function(SubtitleModel) _then) = _$SubtitleModelCopyWithImpl;
@useResult
$Res call({
 String? lang, String? label, String? url
});




}
/// @nodoc
class _$SubtitleModelCopyWithImpl<$Res>
    implements $SubtitleModelCopyWith<$Res> {
  _$SubtitleModelCopyWithImpl(this._self, this._then);

  final SubtitleModel _self;
  final $Res Function(SubtitleModel) _then;

/// Create a copy of SubtitleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lang = freezed,Object? label = freezed,Object? url = freezed,}) {
  return _then(_self.copyWith(
lang: freezed == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubtitleModel].
extension SubtitleModelPatterns on SubtitleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubtitleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubtitleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubtitleModel value)  $default,){
final _that = this;
switch (_that) {
case _SubtitleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubtitleModel value)?  $default,){
final _that = this;
switch (_that) {
case _SubtitleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? lang,  String? label,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubtitleModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? lang,  String? label,  String? url)  $default,) {final _that = this;
switch (_that) {
case _SubtitleModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? lang,  String? label,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _SubtitleModel() when $default != null:
return $default(_that.lang,_that.label,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubtitleModel implements SubtitleModel {
   _SubtitleModel({this.lang, this.label, this.url});
  factory _SubtitleModel.fromJson(Map<String, dynamic> json) => _$SubtitleModelFromJson(json);

@override final  String? lang;
@override final  String? label;
@override final  String? url;

/// Create a copy of SubtitleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubtitleModelCopyWith<_SubtitleModel> get copyWith => __$SubtitleModelCopyWithImpl<_SubtitleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubtitleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubtitleModel&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lang,label,url);

@override
String toString() {
  return 'SubtitleModel(lang: $lang, label: $label, url: $url)';
}


}

/// @nodoc
abstract mixin class _$SubtitleModelCopyWith<$Res> implements $SubtitleModelCopyWith<$Res> {
  factory _$SubtitleModelCopyWith(_SubtitleModel value, $Res Function(_SubtitleModel) _then) = __$SubtitleModelCopyWithImpl;
@override @useResult
$Res call({
 String? lang, String? label, String? url
});




}
/// @nodoc
class __$SubtitleModelCopyWithImpl<$Res>
    implements _$SubtitleModelCopyWith<$Res> {
  __$SubtitleModelCopyWithImpl(this._self, this._then);

  final _SubtitleModel _self;
  final $Res Function(_SubtitleModel) _then;

/// Create a copy of SubtitleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lang = freezed,Object? label = freezed,Object? url = freezed,}) {
  return _then(_SubtitleModel(
lang: freezed == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CategoryModel {

 String? get id; String? get name; String? get slug; String? get description; String? get imageUrl; CategoryTranslationsModel? get translations;
/// Create a copy of CategoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<CategoryModel> get copyWith => _$CategoryModelCopyWithImpl<CategoryModel>(this as CategoryModel, _$identity);

  /// Serializes this CategoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.translations, translations) || other.translations == translations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,description,imageUrl,translations);

@override
String toString() {
  return 'CategoryModel(id: $id, name: $name, slug: $slug, description: $description, imageUrl: $imageUrl, translations: $translations)';
}


}

/// @nodoc
abstract mixin class $CategoryModelCopyWith<$Res>  {
  factory $CategoryModelCopyWith(CategoryModel value, $Res Function(CategoryModel) _then) = _$CategoryModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? slug, String? description, String? imageUrl, CategoryTranslationsModel? translations
});


$CategoryTranslationsModelCopyWith<$Res>? get translations;

}
/// @nodoc
class _$CategoryModelCopyWithImpl<$Res>
    implements $CategoryModelCopyWith<$Res> {
  _$CategoryModelCopyWithImpl(this._self, this._then);

  final CategoryModel _self;
  final $Res Function(CategoryModel) _then;

/// Create a copy of CategoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? description = freezed,Object? imageUrl = freezed,Object? translations = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as CategoryTranslationsModel?,
  ));
}
/// Create a copy of CategoryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $CategoryTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}
}


/// Adds pattern-matching-related methods to [CategoryModel].
extension CategoryModelPatterns on CategoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryModel value)  $default,){
final _that = this;
switch (_that) {
case _CategoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? description,  String? imageUrl,  CategoryTranslationsModel? translations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? description,  String? imageUrl,  CategoryTranslationsModel? translations)  $default,) {final _that = this;
switch (_that) {
case _CategoryModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? slug,  String? description,  String? imageUrl,  CategoryTranslationsModel? translations)?  $default,) {final _that = this;
switch (_that) {
case _CategoryModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.imageUrl,_that.translations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryModel implements CategoryModel {
   _CategoryModel({this.id, this.name, this.slug, this.description, this.imageUrl, this.translations});
  factory _CategoryModel.fromJson(Map<String, dynamic> json) => _$CategoryModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? slug;
@override final  String? description;
@override final  String? imageUrl;
@override final  CategoryTranslationsModel? translations;

/// Create a copy of CategoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryModelCopyWith<_CategoryModel> get copyWith => __$CategoryModelCopyWithImpl<_CategoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.translations, translations) || other.translations == translations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,description,imageUrl,translations);

@override
String toString() {
  return 'CategoryModel(id: $id, name: $name, slug: $slug, description: $description, imageUrl: $imageUrl, translations: $translations)';
}


}

/// @nodoc
abstract mixin class _$CategoryModelCopyWith<$Res> implements $CategoryModelCopyWith<$Res> {
  factory _$CategoryModelCopyWith(_CategoryModel value, $Res Function(_CategoryModel) _then) = __$CategoryModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? slug, String? description, String? imageUrl, CategoryTranslationsModel? translations
});


@override $CategoryTranslationsModelCopyWith<$Res>? get translations;

}
/// @nodoc
class __$CategoryModelCopyWithImpl<$Res>
    implements _$CategoryModelCopyWith<$Res> {
  __$CategoryModelCopyWithImpl(this._self, this._then);

  final _CategoryModel _self;
  final $Res Function(_CategoryModel) _then;

/// Create a copy of CategoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? description = freezed,Object? imageUrl = freezed,Object? translations = freezed,}) {
  return _then(_CategoryModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as CategoryTranslationsModel?,
  ));
}

/// Create a copy of CategoryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $CategoryTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}
}


/// @nodoc
mixin _$CategoryTranslationsModel {

 String? get name; String? get description;
/// Create a copy of CategoryTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTranslationsModelCopyWith<CategoryTranslationsModel> get copyWith => _$CategoryTranslationsModelCopyWithImpl<CategoryTranslationsModel>(this as CategoryTranslationsModel, _$identity);

  /// Serializes this CategoryTranslationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTranslationsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'CategoryTranslationsModel(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class $CategoryTranslationsModelCopyWith<$Res>  {
  factory $CategoryTranslationsModelCopyWith(CategoryTranslationsModel value, $Res Function(CategoryTranslationsModel) _then) = _$CategoryTranslationsModelCopyWithImpl;
@useResult
$Res call({
 String? name, String? description
});




}
/// @nodoc
class _$CategoryTranslationsModelCopyWithImpl<$Res>
    implements $CategoryTranslationsModelCopyWith<$Res> {
  _$CategoryTranslationsModelCopyWithImpl(this._self, this._then);

  final CategoryTranslationsModel _self;
  final $Res Function(CategoryTranslationsModel) _then;

/// Create a copy of CategoryTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTranslationsModel].
extension CategoryTranslationsModelPatterns on CategoryTranslationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTranslationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTranslationsModel value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTranslationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTranslationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTranslationsModel() when $default != null:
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
case _CategoryTranslationsModel() when $default != null:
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
case _CategoryTranslationsModel():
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
case _CategoryTranslationsModel() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryTranslationsModel implements CategoryTranslationsModel {
   _CategoryTranslationsModel({this.name, this.description});
  factory _CategoryTranslationsModel.fromJson(Map<String, dynamic> json) => _$CategoryTranslationsModelFromJson(json);

@override final  String? name;
@override final  String? description;

/// Create a copy of CategoryTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTranslationsModelCopyWith<_CategoryTranslationsModel> get copyWith => __$CategoryTranslationsModelCopyWithImpl<_CategoryTranslationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryTranslationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTranslationsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'CategoryTranslationsModel(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$CategoryTranslationsModelCopyWith<$Res> implements $CategoryTranslationsModelCopyWith<$Res> {
  factory _$CategoryTranslationsModelCopyWith(_CategoryTranslationsModel value, $Res Function(_CategoryTranslationsModel) _then) = __$CategoryTranslationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? description
});




}
/// @nodoc
class __$CategoryTranslationsModelCopyWithImpl<$Res>
    implements _$CategoryTranslationsModelCopyWith<$Res> {
  __$CategoryTranslationsModelCopyWithImpl(this._self, this._then);

  final _CategoryTranslationsModel _self;
  final $Res Function(_CategoryTranslationsModel) _then;

/// Create a copy of CategoryTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? description = freezed,}) {
  return _then(_CategoryTranslationsModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IntervenantModel {

 String? get id; String? get name; String? get slug; String? get title; List<String>? get roles; String? get bio; IntervenantTranslationsModel? get translations; String? get photoUrl; String? get coverUrl; String? get email; String? get phone; String? get website; String? get churchId; int? get contentsCount; LibraryAuthorModel? get libraryAuthor; IntervenantChurchModel? get church; IntervenantSocialsModel? get socials;
/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantModelCopyWith<IntervenantModel> get copyWith => _$IntervenantModelCopyWithImpl<IntervenantModel>(this as IntervenantModel, _$identity);

  /// Serializes this IntervenantModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.church, church) || other.church == church)&&(identical(other.socials, socials) || other.socials == socials));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor,church,socials);

@override
String toString() {
  return 'IntervenantModel(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, church: $church, socials: $socials)';
}


}

/// @nodoc
abstract mixin class $IntervenantModelCopyWith<$Res>  {
  factory $IntervenantModelCopyWith(IntervenantModel value, $Res Function(IntervenantModel) _then) = _$IntervenantModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? slug, String? title, List<String>? roles, String? bio, IntervenantTranslationsModel? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthorModel? libraryAuthor, IntervenantChurchModel? church, IntervenantSocialsModel? socials
});


$IntervenantTranslationsModelCopyWith<$Res>? get translations;$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor;$IntervenantChurchModelCopyWith<$Res>? get church;$IntervenantSocialsModelCopyWith<$Res>? get socials;

}
/// @nodoc
class _$IntervenantModelCopyWithImpl<$Res>
    implements $IntervenantModelCopyWith<$Res> {
  _$IntervenantModelCopyWithImpl(this._self, this._then);

  final IntervenantModel _self;
  final $Res Function(IntervenantModel) _then;

/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? church = freezed,Object? socials = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as IntervenantTranslationsModel?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthorModel?,church: freezed == church ? _self.church : church // ignore: cast_nullable_to_non_nullable
as IntervenantChurchModel?,socials: freezed == socials ? _self.socials : socials // ignore: cast_nullable_to_non_nullable
as IntervenantSocialsModel?,
  ));
}
/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $IntervenantTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorModelCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantChurchModelCopyWith<$Res>? get church {
    if (_self.church == null) {
    return null;
  }

  return $IntervenantChurchModelCopyWith<$Res>(_self.church!, (value) {
    return _then(_self.copyWith(church: value));
  });
}/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantSocialsModelCopyWith<$Res>? get socials {
    if (_self.socials == null) {
    return null;
  }

  return $IntervenantSocialsModelCopyWith<$Res>(_self.socials!, (value) {
    return _then(_self.copyWith(socials: value));
  });
}
}


/// Adds pattern-matching-related methods to [IntervenantModel].
extension IntervenantModelPatterns on IntervenantModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantModel value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantModel value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? title,  List<String>? roles,  String? bio,  IntervenantTranslationsModel? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthorModel? libraryAuthor,  IntervenantChurchModel? church,  IntervenantSocialsModel? socials)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntervenantModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? title,  List<String>? roles,  String? bio,  IntervenantTranslationsModel? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthorModel? libraryAuthor,  IntervenantChurchModel? church,  IntervenantSocialsModel? socials)  $default,) {final _that = this;
switch (_that) {
case _IntervenantModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? slug,  String? title,  List<String>? roles,  String? bio,  IntervenantTranslationsModel? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthorModel? libraryAuthor,  IntervenantChurchModel? church,  IntervenantSocialsModel? socials)?  $default,) {final _that = this;
switch (_that) {
case _IntervenantModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor,_that.church,_that.socials);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantModel implements IntervenantModel {
   _IntervenantModel({this.id, this.name, this.slug, this.title, final  List<String>? roles, this.bio, this.translations, this.photoUrl, this.coverUrl, this.email, this.phone, this.website, this.churchId, this.contentsCount, this.libraryAuthor, this.church, this.socials}): _roles = roles;
  factory _IntervenantModel.fromJson(Map<String, dynamic> json) => _$IntervenantModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? slug;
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
@override final  IntervenantTranslationsModel? translations;
@override final  String? photoUrl;
@override final  String? coverUrl;
@override final  String? email;
@override final  String? phone;
@override final  String? website;
@override final  String? churchId;
@override final  int? contentsCount;
@override final  LibraryAuthorModel? libraryAuthor;
@override final  IntervenantChurchModel? church;
@override final  IntervenantSocialsModel? socials;

/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantModelCopyWith<_IntervenantModel> get copyWith => __$IntervenantModelCopyWithImpl<_IntervenantModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.church, church) || other.church == church)&&(identical(other.socials, socials) || other.socials == socials));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(_roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor,church,socials);

@override
String toString() {
  return 'IntervenantModel(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, church: $church, socials: $socials)';
}


}

/// @nodoc
abstract mixin class _$IntervenantModelCopyWith<$Res> implements $IntervenantModelCopyWith<$Res> {
  factory _$IntervenantModelCopyWith(_IntervenantModel value, $Res Function(_IntervenantModel) _then) = __$IntervenantModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? slug, String? title, List<String>? roles, String? bio, IntervenantTranslationsModel? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthorModel? libraryAuthor, IntervenantChurchModel? church, IntervenantSocialsModel? socials
});


@override $IntervenantTranslationsModelCopyWith<$Res>? get translations;@override $LibraryAuthorModelCopyWith<$Res>? get libraryAuthor;@override $IntervenantChurchModelCopyWith<$Res>? get church;@override $IntervenantSocialsModelCopyWith<$Res>? get socials;

}
/// @nodoc
class __$IntervenantModelCopyWithImpl<$Res>
    implements _$IntervenantModelCopyWith<$Res> {
  __$IntervenantModelCopyWithImpl(this._self, this._then);

  final _IntervenantModel _self;
  final $Res Function(_IntervenantModel) _then;

/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? church = freezed,Object? socials = freezed,}) {
  return _then(_IntervenantModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as IntervenantTranslationsModel?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthorModel?,church: freezed == church ? _self.church : church // ignore: cast_nullable_to_non_nullable
as IntervenantChurchModel?,socials: freezed == socials ? _self.socials : socials // ignore: cast_nullable_to_non_nullable
as IntervenantSocialsModel?,
  ));
}

/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $IntervenantTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorModelCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantChurchModelCopyWith<$Res>? get church {
    if (_self.church == null) {
    return null;
  }

  return $IntervenantChurchModelCopyWith<$Res>(_self.church!, (value) {
    return _then(_self.copyWith(church: value));
  });
}/// Create a copy of IntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntervenantSocialsModelCopyWith<$Res>? get socials {
    if (_self.socials == null) {
    return null;
  }

  return $IntervenantSocialsModelCopyWith<$Res>(_self.socials!, (value) {
    return _then(_self.copyWith(socials: value));
  });
}
}


/// @nodoc
mixin _$IntervenantChurchModel {

 String? get id; String? get slug; String? get name; String? get description; String? get address; String? get city; String? get country; String? get pastorName; String? get phone; String? get email; String? get website; double? get latitude; double? get longitude; String? get photoUrl;
/// Create a copy of IntervenantChurchModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantChurchModelCopyWith<IntervenantChurchModel> get copyWith => _$IntervenantChurchModelCopyWithImpl<IntervenantChurchModel>(this as IntervenantChurchModel, _$identity);

  /// Serializes this IntervenantChurchModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantChurchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.pastorName, pastorName) || other.pastorName == pastorName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.website, website) || other.website == website)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name,description,address,city,country,pastorName,phone,email,website,latitude,longitude,photoUrl);

@override
String toString() {
  return 'IntervenantChurchModel(id: $id, slug: $slug, name: $name, description: $description, address: $address, city: $city, country: $country, pastorName: $pastorName, phone: $phone, email: $email, website: $website, latitude: $latitude, longitude: $longitude, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class $IntervenantChurchModelCopyWith<$Res>  {
  factory $IntervenantChurchModelCopyWith(IntervenantChurchModel value, $Res Function(IntervenantChurchModel) _then) = _$IntervenantChurchModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? slug, String? name, String? description, String? address, String? city, String? country, String? pastorName, String? phone, String? email, String? website, double? latitude, double? longitude, String? photoUrl
});




}
/// @nodoc
class _$IntervenantChurchModelCopyWithImpl<$Res>
    implements $IntervenantChurchModelCopyWith<$Res> {
  _$IntervenantChurchModelCopyWithImpl(this._self, this._then);

  final IntervenantChurchModel _self;
  final $Res Function(IntervenantChurchModel) _then;

/// Create a copy of IntervenantChurchModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slug = freezed,Object? name = freezed,Object? description = freezed,Object? address = freezed,Object? city = freezed,Object? country = freezed,Object? pastorName = freezed,Object? phone = freezed,Object? email = freezed,Object? website = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? photoUrl = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [IntervenantChurchModel].
extension IntervenantChurchModelPatterns on IntervenantChurchModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantChurchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantChurchModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantChurchModel value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantChurchModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantChurchModel value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantChurchModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? name,  String? description,  String? address,  String? city,  String? country,  String? pastorName,  String? phone,  String? email,  String? website,  double? latitude,  double? longitude,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntervenantChurchModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? name,  String? description,  String? address,  String? city,  String? country,  String? pastorName,  String? phone,  String? email,  String? website,  double? latitude,  double? longitude,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _IntervenantChurchModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? slug,  String? name,  String? description,  String? address,  String? city,  String? country,  String? pastorName,  String? phone,  String? email,  String? website,  double? latitude,  double? longitude,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _IntervenantChurchModel() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.description,_that.address,_that.city,_that.country,_that.pastorName,_that.phone,_that.email,_that.website,_that.latitude,_that.longitude,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantChurchModel implements IntervenantChurchModel {
   _IntervenantChurchModel({this.id, this.slug, this.name, this.description, this.address, this.city, this.country, this.pastorName, this.phone, this.email, this.website, this.latitude, this.longitude, this.photoUrl});
  factory _IntervenantChurchModel.fromJson(Map<String, dynamic> json) => _$IntervenantChurchModelFromJson(json);

@override final  String? id;
@override final  String? slug;
@override final  String? name;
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

/// Create a copy of IntervenantChurchModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantChurchModelCopyWith<_IntervenantChurchModel> get copyWith => __$IntervenantChurchModelCopyWithImpl<_IntervenantChurchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantChurchModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantChurchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.pastorName, pastorName) || other.pastorName == pastorName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.website, website) || other.website == website)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name,description,address,city,country,pastorName,phone,email,website,latitude,longitude,photoUrl);

@override
String toString() {
  return 'IntervenantChurchModel(id: $id, slug: $slug, name: $name, description: $description, address: $address, city: $city, country: $country, pastorName: $pastorName, phone: $phone, email: $email, website: $website, latitude: $latitude, longitude: $longitude, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$IntervenantChurchModelCopyWith<$Res> implements $IntervenantChurchModelCopyWith<$Res> {
  factory _$IntervenantChurchModelCopyWith(_IntervenantChurchModel value, $Res Function(_IntervenantChurchModel) _then) = __$IntervenantChurchModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? slug, String? name, String? description, String? address, String? city, String? country, String? pastorName, String? phone, String? email, String? website, double? latitude, double? longitude, String? photoUrl
});




}
/// @nodoc
class __$IntervenantChurchModelCopyWithImpl<$Res>
    implements _$IntervenantChurchModelCopyWith<$Res> {
  __$IntervenantChurchModelCopyWithImpl(this._self, this._then);

  final _IntervenantChurchModel _self;
  final $Res Function(_IntervenantChurchModel) _then;

/// Create a copy of IntervenantChurchModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slug = freezed,Object? name = freezed,Object? description = freezed,Object? address = freezed,Object? city = freezed,Object? country = freezed,Object? pastorName = freezed,Object? phone = freezed,Object? email = freezed,Object? website = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? photoUrl = freezed,}) {
  return _then(_IntervenantChurchModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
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
mixin _$IntervenantSocialsModel {

 String? get facebook; String? get twitter; String? get youtube; String? get instagram;
/// Create a copy of IntervenantSocialsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantSocialsModelCopyWith<IntervenantSocialsModel> get copyWith => _$IntervenantSocialsModelCopyWithImpl<IntervenantSocialsModel>(this as IntervenantSocialsModel, _$identity);

  /// Serializes this IntervenantSocialsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantSocialsModel&&(identical(other.facebook, facebook) || other.facebook == facebook)&&(identical(other.twitter, twitter) || other.twitter == twitter)&&(identical(other.youtube, youtube) || other.youtube == youtube)&&(identical(other.instagram, instagram) || other.instagram == instagram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,facebook,twitter,youtube,instagram);

@override
String toString() {
  return 'IntervenantSocialsModel(facebook: $facebook, twitter: $twitter, youtube: $youtube, instagram: $instagram)';
}


}

/// @nodoc
abstract mixin class $IntervenantSocialsModelCopyWith<$Res>  {
  factory $IntervenantSocialsModelCopyWith(IntervenantSocialsModel value, $Res Function(IntervenantSocialsModel) _then) = _$IntervenantSocialsModelCopyWithImpl;
@useResult
$Res call({
 String? facebook, String? twitter, String? youtube, String? instagram
});




}
/// @nodoc
class _$IntervenantSocialsModelCopyWithImpl<$Res>
    implements $IntervenantSocialsModelCopyWith<$Res> {
  _$IntervenantSocialsModelCopyWithImpl(this._self, this._then);

  final IntervenantSocialsModel _self;
  final $Res Function(IntervenantSocialsModel) _then;

/// Create a copy of IntervenantSocialsModel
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


/// Adds pattern-matching-related methods to [IntervenantSocialsModel].
extension IntervenantSocialsModelPatterns on IntervenantSocialsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantSocialsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantSocialsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantSocialsModel value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantSocialsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantSocialsModel value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantSocialsModel() when $default != null:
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
case _IntervenantSocialsModel() when $default != null:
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
case _IntervenantSocialsModel():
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
case _IntervenantSocialsModel() when $default != null:
return $default(_that.facebook,_that.twitter,_that.youtube,_that.instagram);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantSocialsModel implements IntervenantSocialsModel {
   _IntervenantSocialsModel({this.facebook, this.twitter, this.youtube, this.instagram});
  factory _IntervenantSocialsModel.fromJson(Map<String, dynamic> json) => _$IntervenantSocialsModelFromJson(json);

@override final  String? facebook;
@override final  String? twitter;
@override final  String? youtube;
@override final  String? instagram;

/// Create a copy of IntervenantSocialsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantSocialsModelCopyWith<_IntervenantSocialsModel> get copyWith => __$IntervenantSocialsModelCopyWithImpl<_IntervenantSocialsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantSocialsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantSocialsModel&&(identical(other.facebook, facebook) || other.facebook == facebook)&&(identical(other.twitter, twitter) || other.twitter == twitter)&&(identical(other.youtube, youtube) || other.youtube == youtube)&&(identical(other.instagram, instagram) || other.instagram == instagram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,facebook,twitter,youtube,instagram);

@override
String toString() {
  return 'IntervenantSocialsModel(facebook: $facebook, twitter: $twitter, youtube: $youtube, instagram: $instagram)';
}


}

/// @nodoc
abstract mixin class _$IntervenantSocialsModelCopyWith<$Res> implements $IntervenantSocialsModelCopyWith<$Res> {
  factory _$IntervenantSocialsModelCopyWith(_IntervenantSocialsModel value, $Res Function(_IntervenantSocialsModel) _then) = __$IntervenantSocialsModelCopyWithImpl;
@override @useResult
$Res call({
 String? facebook, String? twitter, String? youtube, String? instagram
});




}
/// @nodoc
class __$IntervenantSocialsModelCopyWithImpl<$Res>
    implements _$IntervenantSocialsModelCopyWith<$Res> {
  __$IntervenantSocialsModelCopyWithImpl(this._self, this._then);

  final _IntervenantSocialsModel _self;
  final $Res Function(_IntervenantSocialsModel) _then;

/// Create a copy of IntervenantSocialsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facebook = freezed,Object? twitter = freezed,Object? youtube = freezed,Object? instagram = freezed,}) {
  return _then(_IntervenantSocialsModel(
facebook: freezed == facebook ? _self.facebook : facebook // ignore: cast_nullable_to_non_nullable
as String?,twitter: freezed == twitter ? _self.twitter : twitter // ignore: cast_nullable_to_non_nullable
as String?,youtube: freezed == youtube ? _self.youtube : youtube // ignore: cast_nullable_to_non_nullable
as String?,instagram: freezed == instagram ? _self.instagram : instagram // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IntervenantTranslationsModel {

 String? get name; String? get title; String? get bio;
/// Create a copy of IntervenantTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntervenantTranslationsModelCopyWith<IntervenantTranslationsModel> get copyWith => _$IntervenantTranslationsModelCopyWithImpl<IntervenantTranslationsModel>(this as IntervenantTranslationsModel, _$identity);

  /// Serializes this IntervenantTranslationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntervenantTranslationsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'IntervenantTranslationsModel(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class $IntervenantTranslationsModelCopyWith<$Res>  {
  factory $IntervenantTranslationsModelCopyWith(IntervenantTranslationsModel value, $Res Function(IntervenantTranslationsModel) _then) = _$IntervenantTranslationsModelCopyWithImpl;
@useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class _$IntervenantTranslationsModelCopyWithImpl<$Res>
    implements $IntervenantTranslationsModelCopyWith<$Res> {
  _$IntervenantTranslationsModelCopyWithImpl(this._self, this._then);

  final IntervenantTranslationsModel _self;
  final $Res Function(IntervenantTranslationsModel) _then;

/// Create a copy of IntervenantTranslationsModel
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


/// Adds pattern-matching-related methods to [IntervenantTranslationsModel].
extension IntervenantTranslationsModelPatterns on IntervenantTranslationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntervenantTranslationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntervenantTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntervenantTranslationsModel value)  $default,){
final _that = this;
switch (_that) {
case _IntervenantTranslationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntervenantTranslationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _IntervenantTranslationsModel() when $default != null:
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
case _IntervenantTranslationsModel() when $default != null:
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
case _IntervenantTranslationsModel():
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
case _IntervenantTranslationsModel() when $default != null:
return $default(_that.name,_that.title,_that.bio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IntervenantTranslationsModel implements IntervenantTranslationsModel {
   _IntervenantTranslationsModel({this.name, this.title, this.bio});
  factory _IntervenantTranslationsModel.fromJson(Map<String, dynamic> json) => _$IntervenantTranslationsModelFromJson(json);

@override final  String? name;
@override final  String? title;
@override final  String? bio;

/// Create a copy of IntervenantTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntervenantTranslationsModelCopyWith<_IntervenantTranslationsModel> get copyWith => __$IntervenantTranslationsModelCopyWithImpl<_IntervenantTranslationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntervenantTranslationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntervenantTranslationsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'IntervenantTranslationsModel(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class _$IntervenantTranslationsModelCopyWith<$Res> implements $IntervenantTranslationsModelCopyWith<$Res> {
  factory _$IntervenantTranslationsModelCopyWith(_IntervenantTranslationsModel value, $Res Function(_IntervenantTranslationsModel) _then) = __$IntervenantTranslationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class __$IntervenantTranslationsModelCopyWithImpl<$Res>
    implements _$IntervenantTranslationsModelCopyWith<$Res> {
  __$IntervenantTranslationsModelCopyWithImpl(this._self, this._then);

  final _IntervenantTranslationsModel _self;
  final $Res Function(_IntervenantTranslationsModel) _then;

/// Create a copy of IntervenantTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? title = freezed,Object? bio = freezed,}) {
  return _then(_IntervenantTranslationsModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LibraryAuthorModel {

 String? get id; String? get slug; String? get name;
/// Create a copy of LibraryAuthorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<LibraryAuthorModel> get copyWith => _$LibraryAuthorModelCopyWithImpl<LibraryAuthorModel>(this as LibraryAuthorModel, _$identity);

  /// Serializes this LibraryAuthorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryAuthorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name);

@override
String toString() {
  return 'LibraryAuthorModel(id: $id, slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class $LibraryAuthorModelCopyWith<$Res>  {
  factory $LibraryAuthorModelCopyWith(LibraryAuthorModel value, $Res Function(LibraryAuthorModel) _then) = _$LibraryAuthorModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? slug, String? name
});




}
/// @nodoc
class _$LibraryAuthorModelCopyWithImpl<$Res>
    implements $LibraryAuthorModelCopyWith<$Res> {
  _$LibraryAuthorModelCopyWithImpl(this._self, this._then);

  final LibraryAuthorModel _self;
  final $Res Function(LibraryAuthorModel) _then;

/// Create a copy of LibraryAuthorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slug = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryAuthorModel].
extension LibraryAuthorModelPatterns on LibraryAuthorModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryAuthorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryAuthorModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryAuthorModel value)  $default,){
final _that = this;
switch (_that) {
case _LibraryAuthorModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryAuthorModel value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryAuthorModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryAuthorModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? name)  $default,) {final _that = this;
switch (_that) {
case _LibraryAuthorModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? slug,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _LibraryAuthorModel() when $default != null:
return $default(_that.id,_that.slug,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryAuthorModel implements LibraryAuthorModel {
   _LibraryAuthorModel({this.id, this.slug, this.name});
  factory _LibraryAuthorModel.fromJson(Map<String, dynamic> json) => _$LibraryAuthorModelFromJson(json);

@override final  String? id;
@override final  String? slug;
@override final  String? name;

/// Create a copy of LibraryAuthorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryAuthorModelCopyWith<_LibraryAuthorModel> get copyWith => __$LibraryAuthorModelCopyWithImpl<_LibraryAuthorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryAuthorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryAuthorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name);

@override
String toString() {
  return 'LibraryAuthorModel(id: $id, slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class _$LibraryAuthorModelCopyWith<$Res> implements $LibraryAuthorModelCopyWith<$Res> {
  factory _$LibraryAuthorModelCopyWith(_LibraryAuthorModel value, $Res Function(_LibraryAuthorModel) _then) = __$LibraryAuthorModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? slug, String? name
});




}
/// @nodoc
class __$LibraryAuthorModelCopyWithImpl<$Res>
    implements _$LibraryAuthorModelCopyWith<$Res> {
  __$LibraryAuthorModelCopyWithImpl(this._self, this._then);

  final _LibraryAuthorModel _self;
  final $Res Function(_LibraryAuthorModel) _then;

/// Create a copy of LibraryAuthorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slug = freezed,Object? name = freezed,}) {
  return _then(_LibraryAuthorModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TagModel {

 String? get id; String? get name; String? get slug;
/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagModelCopyWith<TagModel> get copyWith => _$TagModelCopyWithImpl<TagModel>(this as TagModel, _$identity);

  /// Serializes this TagModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'TagModel(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class $TagModelCopyWith<$Res>  {
  factory $TagModelCopyWith(TagModel value, $Res Function(TagModel) _then) = _$TagModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? slug
});




}
/// @nodoc
class _$TagModelCopyWithImpl<$Res>
    implements $TagModelCopyWith<$Res> {
  _$TagModelCopyWithImpl(this._self, this._then);

  final TagModel _self;
  final $Res Function(TagModel) _then;

/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagModel].
extension TagModelPatterns on TagModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagModel value)  $default,){
final _that = this;
switch (_that) {
case _TagModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagModel value)?  $default,){
final _that = this;
switch (_that) {
case _TagModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug)  $default,) {final _that = this;
switch (_that) {
case _TagModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? slug)?  $default,) {final _that = this;
switch (_that) {
case _TagModel() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagModel implements TagModel {
   _TagModel({this.id, this.name, this.slug});
  factory _TagModel.fromJson(Map<String, dynamic> json) => _$TagModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? slug;

/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagModelCopyWith<_TagModel> get copyWith => __$TagModelCopyWithImpl<_TagModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'TagModel(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$TagModelCopyWith<$Res> implements $TagModelCopyWith<$Res> {
  factory _$TagModelCopyWith(_TagModel value, $Res Function(_TagModel) _then) = __$TagModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? slug
});




}
/// @nodoc
class __$TagModelCopyWithImpl<$Res>
    implements _$TagModelCopyWith<$Res> {
  __$TagModelCopyWithImpl(this._self, this._then);

  final _TagModel _self;
  final $Res Function(_TagModel) _then;

/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,}) {
  return _then(_TagModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EmissionModel {

 String? get id; String? get slug; String? get title; String? get description; EmissionTranslationsModel? get translations; String? get format; String? get coverUrl; String? get podcastImageUrl; HostModel? get host; int? get contentsCount; LibraryAuthorModel? get libraryAuthor; bool? get isActive; int? get episodesCount; String? get latestEpisodeDate; CategoryModel? get category;
/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmissionModelCopyWith<EmissionModel> get copyWith => _$EmissionModelCopyWithImpl<EmissionModel>(this as EmissionModel, _$identity);

  /// Serializes this EmissionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.format, format) || other.format == format)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.podcastImageUrl, podcastImageUrl) || other.podcastImageUrl == podcastImageUrl)&&(identical(other.host, host) || other.host == host)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.episodesCount, episodesCount) || other.episodesCount == episodesCount)&&(identical(other.latestEpisodeDate, latestEpisodeDate) || other.latestEpisodeDate == latestEpisodeDate)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,translations,format,coverUrl,podcastImageUrl,host,contentsCount,libraryAuthor,isActive,episodesCount,latestEpisodeDate,category);

@override
String toString() {
  return 'EmissionModel(id: $id, slug: $slug, title: $title, description: $description, translations: $translations, format: $format, coverUrl: $coverUrl, podcastImageUrl: $podcastImageUrl, host: $host, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, isActive: $isActive, episodesCount: $episodesCount, latestEpisodeDate: $latestEpisodeDate, category: $category)';
}


}

/// @nodoc
abstract mixin class $EmissionModelCopyWith<$Res>  {
  factory $EmissionModelCopyWith(EmissionModel value, $Res Function(EmissionModel) _then) = _$EmissionModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? slug, String? title, String? description, EmissionTranslationsModel? translations, String? format, String? coverUrl, String? podcastImageUrl, HostModel? host, int? contentsCount, LibraryAuthorModel? libraryAuthor, bool? isActive, int? episodesCount, String? latestEpisodeDate, CategoryModel? category
});


$EmissionTranslationsModelCopyWith<$Res>? get translations;$HostModelCopyWith<$Res>? get host;$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor;$CategoryModelCopyWith<$Res>? get category;

}
/// @nodoc
class _$EmissionModelCopyWithImpl<$Res>
    implements $EmissionModelCopyWith<$Res> {
  _$EmissionModelCopyWithImpl(this._self, this._then);

  final EmissionModel _self;
  final $Res Function(EmissionModel) _then;

/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? description = freezed,Object? translations = freezed,Object? format = freezed,Object? coverUrl = freezed,Object? podcastImageUrl = freezed,Object? host = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? isActive = freezed,Object? episodesCount = freezed,Object? latestEpisodeDate = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as EmissionTranslationsModel?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,podcastImageUrl: freezed == podcastImageUrl ? _self.podcastImageUrl : podcastImageUrl // ignore: cast_nullable_to_non_nullable
as String?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as HostModel?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthorModel?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,episodesCount: freezed == episodesCount ? _self.episodesCount : episodesCount // ignore: cast_nullable_to_non_nullable
as int?,latestEpisodeDate: freezed == latestEpisodeDate ? _self.latestEpisodeDate : latestEpisodeDate // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryModel?,
  ));
}
/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $EmissionTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostModelCopyWith<$Res>? get host {
    if (_self.host == null) {
    return null;
  }

  return $HostModelCopyWith<$Res>(_self.host!, (value) {
    return _then(_self.copyWith(host: value));
  });
}/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorModelCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryModelCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [EmissionModel].
extension EmissionModelPatterns on EmissionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmissionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmissionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmissionModel value)  $default,){
final _that = this;
switch (_that) {
case _EmissionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmissionModel value)?  $default,){
final _that = this;
switch (_that) {
case _EmissionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  String? description,  EmissionTranslationsModel? translations,  String? format,  String? coverUrl,  String? podcastImageUrl,  HostModel? host,  int? contentsCount,  LibraryAuthorModel? libraryAuthor,  bool? isActive,  int? episodesCount,  String? latestEpisodeDate,  CategoryModel? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmissionModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  String? description,  EmissionTranslationsModel? translations,  String? format,  String? coverUrl,  String? podcastImageUrl,  HostModel? host,  int? contentsCount,  LibraryAuthorModel? libraryAuthor,  bool? isActive,  int? episodesCount,  String? latestEpisodeDate,  CategoryModel? category)  $default,) {final _that = this;
switch (_that) {
case _EmissionModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? slug,  String? title,  String? description,  EmissionTranslationsModel? translations,  String? format,  String? coverUrl,  String? podcastImageUrl,  HostModel? host,  int? contentsCount,  LibraryAuthorModel? libraryAuthor,  bool? isActive,  int? episodesCount,  String? latestEpisodeDate,  CategoryModel? category)?  $default,) {final _that = this;
switch (_that) {
case _EmissionModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.translations,_that.format,_that.coverUrl,_that.podcastImageUrl,_that.host,_that.contentsCount,_that.libraryAuthor,_that.isActive,_that.episodesCount,_that.latestEpisodeDate,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmissionModel implements EmissionModel {
   _EmissionModel({this.id, this.slug, this.title, this.description, this.translations, this.format, this.coverUrl, this.podcastImageUrl, this.host, this.contentsCount, this.libraryAuthor, this.isActive, this.episodesCount, this.latestEpisodeDate, this.category});
  factory _EmissionModel.fromJson(Map<String, dynamic> json) => _$EmissionModelFromJson(json);

@override final  String? id;
@override final  String? slug;
@override final  String? title;
@override final  String? description;
@override final  EmissionTranslationsModel? translations;
@override final  String? format;
@override final  String? coverUrl;
@override final  String? podcastImageUrl;
@override final  HostModel? host;
@override final  int? contentsCount;
@override final  LibraryAuthorModel? libraryAuthor;
@override final  bool? isActive;
@override final  int? episodesCount;
@override final  String? latestEpisodeDate;
@override final  CategoryModel? category;

/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmissionModelCopyWith<_EmissionModel> get copyWith => __$EmissionModelCopyWithImpl<_EmissionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmissionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.format, format) || other.format == format)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.podcastImageUrl, podcastImageUrl) || other.podcastImageUrl == podcastImageUrl)&&(identical(other.host, host) || other.host == host)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.episodesCount, episodesCount) || other.episodesCount == episodesCount)&&(identical(other.latestEpisodeDate, latestEpisodeDate) || other.latestEpisodeDate == latestEpisodeDate)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,translations,format,coverUrl,podcastImageUrl,host,contentsCount,libraryAuthor,isActive,episodesCount,latestEpisodeDate,category);

@override
String toString() {
  return 'EmissionModel(id: $id, slug: $slug, title: $title, description: $description, translations: $translations, format: $format, coverUrl: $coverUrl, podcastImageUrl: $podcastImageUrl, host: $host, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor, isActive: $isActive, episodesCount: $episodesCount, latestEpisodeDate: $latestEpisodeDate, category: $category)';
}


}

/// @nodoc
abstract mixin class _$EmissionModelCopyWith<$Res> implements $EmissionModelCopyWith<$Res> {
  factory _$EmissionModelCopyWith(_EmissionModel value, $Res Function(_EmissionModel) _then) = __$EmissionModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? slug, String? title, String? description, EmissionTranslationsModel? translations, String? format, String? coverUrl, String? podcastImageUrl, HostModel? host, int? contentsCount, LibraryAuthorModel? libraryAuthor, bool? isActive, int? episodesCount, String? latestEpisodeDate, CategoryModel? category
});


@override $EmissionTranslationsModelCopyWith<$Res>? get translations;@override $HostModelCopyWith<$Res>? get host;@override $LibraryAuthorModelCopyWith<$Res>? get libraryAuthor;@override $CategoryModelCopyWith<$Res>? get category;

}
/// @nodoc
class __$EmissionModelCopyWithImpl<$Res>
    implements _$EmissionModelCopyWith<$Res> {
  __$EmissionModelCopyWithImpl(this._self, this._then);

  final _EmissionModel _self;
  final $Res Function(_EmissionModel) _then;

/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? description = freezed,Object? translations = freezed,Object? format = freezed,Object? coverUrl = freezed,Object? podcastImageUrl = freezed,Object? host = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,Object? isActive = freezed,Object? episodesCount = freezed,Object? latestEpisodeDate = freezed,Object? category = freezed,}) {
  return _then(_EmissionModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as EmissionTranslationsModel?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,podcastImageUrl: freezed == podcastImageUrl ? _self.podcastImageUrl : podcastImageUrl // ignore: cast_nullable_to_non_nullable
as String?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as HostModel?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthorModel?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,episodesCount: freezed == episodesCount ? _self.episodesCount : episodesCount // ignore: cast_nullable_to_non_nullable
as int?,latestEpisodeDate: freezed == latestEpisodeDate ? _self.latestEpisodeDate : latestEpisodeDate // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryModel?,
  ));
}

/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmissionTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $EmissionTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostModelCopyWith<$Res>? get host {
    if (_self.host == null) {
    return null;
  }

  return $HostModelCopyWith<$Res>(_self.host!, (value) {
    return _then(_self.copyWith(host: value));
  });
}/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorModelCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}/// Create a copy of EmissionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryModelCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryModelCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// @nodoc
mixin _$EmissionTranslationsModel {

 String? get title; String? get description;
/// Create a copy of EmissionTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmissionTranslationsModelCopyWith<EmissionTranslationsModel> get copyWith => _$EmissionTranslationsModelCopyWithImpl<EmissionTranslationsModel>(this as EmissionTranslationsModel, _$identity);

  /// Serializes this EmissionTranslationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmissionTranslationsModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description);

@override
String toString() {
  return 'EmissionTranslationsModel(title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class $EmissionTranslationsModelCopyWith<$Res>  {
  factory $EmissionTranslationsModelCopyWith(EmissionTranslationsModel value, $Res Function(EmissionTranslationsModel) _then) = _$EmissionTranslationsModelCopyWithImpl;
@useResult
$Res call({
 String? title, String? description
});




}
/// @nodoc
class _$EmissionTranslationsModelCopyWithImpl<$Res>
    implements $EmissionTranslationsModelCopyWith<$Res> {
  _$EmissionTranslationsModelCopyWithImpl(this._self, this._then);

  final EmissionTranslationsModel _self;
  final $Res Function(EmissionTranslationsModel) _then;

/// Create a copy of EmissionTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EmissionTranslationsModel].
extension EmissionTranslationsModelPatterns on EmissionTranslationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmissionTranslationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmissionTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmissionTranslationsModel value)  $default,){
final _that = this;
switch (_that) {
case _EmissionTranslationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmissionTranslationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _EmissionTranslationsModel() when $default != null:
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
case _EmissionTranslationsModel() when $default != null:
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
case _EmissionTranslationsModel():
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
case _EmissionTranslationsModel() when $default != null:
return $default(_that.title,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmissionTranslationsModel implements EmissionTranslationsModel {
   _EmissionTranslationsModel({this.title, this.description});
  factory _EmissionTranslationsModel.fromJson(Map<String, dynamic> json) => _$EmissionTranslationsModelFromJson(json);

@override final  String? title;
@override final  String? description;

/// Create a copy of EmissionTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmissionTranslationsModelCopyWith<_EmissionTranslationsModel> get copyWith => __$EmissionTranslationsModelCopyWithImpl<_EmissionTranslationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmissionTranslationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmissionTranslationsModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description);

@override
String toString() {
  return 'EmissionTranslationsModel(title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class _$EmissionTranslationsModelCopyWith<$Res> implements $EmissionTranslationsModelCopyWith<$Res> {
  factory _$EmissionTranslationsModelCopyWith(_EmissionTranslationsModel value, $Res Function(_EmissionTranslationsModel) _then) = __$EmissionTranslationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description
});




}
/// @nodoc
class __$EmissionTranslationsModelCopyWithImpl<$Res>
    implements _$EmissionTranslationsModelCopyWith<$Res> {
  __$EmissionTranslationsModelCopyWithImpl(this._self, this._then);

  final _EmissionTranslationsModel _self;
  final $Res Function(_EmissionTranslationsModel) _then;

/// Create a copy of EmissionTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,}) {
  return _then(_EmissionTranslationsModel(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HostModel {

 String? get id; String? get name; String? get slug; String? get title; List<String>? get roles; String? get bio; HostTranslationsModel? get translations; String? get photoUrl; String? get coverUrl; String? get email; String? get phone; String? get website; String? get churchId; int? get contentsCount; LibraryAuthorModel? get libraryAuthor;
/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostModelCopyWith<HostModel> get copyWith => _$HostModelCopyWithImpl<HostModel>(this as HostModel, _$identity);

  /// Serializes this HostModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor);

@override
String toString() {
  return 'HostModel(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor)';
}


}

/// @nodoc
abstract mixin class $HostModelCopyWith<$Res>  {
  factory $HostModelCopyWith(HostModel value, $Res Function(HostModel) _then) = _$HostModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? slug, String? title, List<String>? roles, String? bio, HostTranslationsModel? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthorModel? libraryAuthor
});


$HostTranslationsModelCopyWith<$Res>? get translations;$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor;

}
/// @nodoc
class _$HostModelCopyWithImpl<$Res>
    implements $HostModelCopyWith<$Res> {
  _$HostModelCopyWithImpl(this._self, this._then);

  final HostModel _self;
  final $Res Function(HostModel) _then;

/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as HostTranslationsModel?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthorModel?,
  ));
}
/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $HostTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorModelCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostModel].
extension HostModelPatterns on HostModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostModel value)  $default,){
final _that = this;
switch (_that) {
case _HostModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostModel value)?  $default,){
final _that = this;
switch (_that) {
case _HostModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? title,  List<String>? roles,  String? bio,  HostTranslationsModel? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthorModel? libraryAuthor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? title,  List<String>? roles,  String? bio,  HostTranslationsModel? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthorModel? libraryAuthor)  $default,) {final _that = this;
switch (_that) {
case _HostModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? slug,  String? title,  List<String>? roles,  String? bio,  HostTranslationsModel? translations,  String? photoUrl,  String? coverUrl,  String? email,  String? phone,  String? website,  String? churchId,  int? contentsCount,  LibraryAuthorModel? libraryAuthor)?  $default,) {final _that = this;
switch (_that) {
case _HostModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.title,_that.roles,_that.bio,_that.translations,_that.photoUrl,_that.coverUrl,_that.email,_that.phone,_that.website,_that.churchId,_that.contentsCount,_that.libraryAuthor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostModel implements HostModel {
   _HostModel({this.id, this.name, this.slug, this.title, final  List<String>? roles, this.bio, this.translations, this.photoUrl, this.coverUrl, this.email, this.phone, this.website, this.churchId, this.contentsCount, this.libraryAuthor}): _roles = roles;
  factory _HostModel.fromJson(Map<String, dynamic> json) => _$HostModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? slug;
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
@override final  HostTranslationsModel? translations;
@override final  String? photoUrl;
@override final  String? coverUrl;
@override final  String? email;
@override final  String? phone;
@override final  String? website;
@override final  String? churchId;
@override final  int? contentsCount;
@override final  LibraryAuthorModel? libraryAuthor;

/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostModelCopyWith<_HostModel> get copyWith => __$HostModelCopyWithImpl<_HostModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.website, website) || other.website == website)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.contentsCount, contentsCount) || other.contentsCount == contentsCount)&&(identical(other.libraryAuthor, libraryAuthor) || other.libraryAuthor == libraryAuthor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,title,const DeepCollectionEquality().hash(_roles),bio,translations,photoUrl,coverUrl,email,phone,website,churchId,contentsCount,libraryAuthor);

@override
String toString() {
  return 'HostModel(id: $id, name: $name, slug: $slug, title: $title, roles: $roles, bio: $bio, translations: $translations, photoUrl: $photoUrl, coverUrl: $coverUrl, email: $email, phone: $phone, website: $website, churchId: $churchId, contentsCount: $contentsCount, libraryAuthor: $libraryAuthor)';
}


}

/// @nodoc
abstract mixin class _$HostModelCopyWith<$Res> implements $HostModelCopyWith<$Res> {
  factory _$HostModelCopyWith(_HostModel value, $Res Function(_HostModel) _then) = __$HostModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? slug, String? title, List<String>? roles, String? bio, HostTranslationsModel? translations, String? photoUrl, String? coverUrl, String? email, String? phone, String? website, String? churchId, int? contentsCount, LibraryAuthorModel? libraryAuthor
});


@override $HostTranslationsModelCopyWith<$Res>? get translations;@override $LibraryAuthorModelCopyWith<$Res>? get libraryAuthor;

}
/// @nodoc
class __$HostModelCopyWithImpl<$Res>
    implements _$HostModelCopyWith<$Res> {
  __$HostModelCopyWithImpl(this._self, this._then);

  final _HostModel _self;
  final $Res Function(_HostModel) _then;

/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? title = freezed,Object? roles = freezed,Object? bio = freezed,Object? translations = freezed,Object? photoUrl = freezed,Object? coverUrl = freezed,Object? email = freezed,Object? phone = freezed,Object? website = freezed,Object? churchId = freezed,Object? contentsCount = freezed,Object? libraryAuthor = freezed,}) {
  return _then(_HostModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as HostTranslationsModel?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,contentsCount: freezed == contentsCount ? _self.contentsCount : contentsCount // ignore: cast_nullable_to_non_nullable
as int?,libraryAuthor: freezed == libraryAuthor ? _self.libraryAuthor : libraryAuthor // ignore: cast_nullable_to_non_nullable
as LibraryAuthorModel?,
  ));
}

/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $HostTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of HostModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryAuthorModelCopyWith<$Res>? get libraryAuthor {
    if (_self.libraryAuthor == null) {
    return null;
  }

  return $LibraryAuthorModelCopyWith<$Res>(_self.libraryAuthor!, (value) {
    return _then(_self.copyWith(libraryAuthor: value));
  });
}
}


/// @nodoc
mixin _$HostTranslationsModel {

 String? get name; String? get title; String? get bio;
/// Create a copy of HostTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostTranslationsModelCopyWith<HostTranslationsModel> get copyWith => _$HostTranslationsModelCopyWithImpl<HostTranslationsModel>(this as HostTranslationsModel, _$identity);

  /// Serializes this HostTranslationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostTranslationsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'HostTranslationsModel(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class $HostTranslationsModelCopyWith<$Res>  {
  factory $HostTranslationsModelCopyWith(HostTranslationsModel value, $Res Function(HostTranslationsModel) _then) = _$HostTranslationsModelCopyWithImpl;
@useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class _$HostTranslationsModelCopyWithImpl<$Res>
    implements $HostTranslationsModelCopyWith<$Res> {
  _$HostTranslationsModelCopyWithImpl(this._self, this._then);

  final HostTranslationsModel _self;
  final $Res Function(HostTranslationsModel) _then;

/// Create a copy of HostTranslationsModel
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


/// Adds pattern-matching-related methods to [HostTranslationsModel].
extension HostTranslationsModelPatterns on HostTranslationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostTranslationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostTranslationsModel value)  $default,){
final _that = this;
switch (_that) {
case _HostTranslationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostTranslationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _HostTranslationsModel() when $default != null:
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
case _HostTranslationsModel() when $default != null:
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
case _HostTranslationsModel():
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
case _HostTranslationsModel() when $default != null:
return $default(_that.name,_that.title,_that.bio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostTranslationsModel implements HostTranslationsModel {
   _HostTranslationsModel({this.name, this.title, this.bio});
  factory _HostTranslationsModel.fromJson(Map<String, dynamic> json) => _$HostTranslationsModelFromJson(json);

@override final  String? name;
@override final  String? title;
@override final  String? bio;

/// Create a copy of HostTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostTranslationsModelCopyWith<_HostTranslationsModel> get copyWith => __$HostTranslationsModelCopyWithImpl<_HostTranslationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostTranslationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostTranslationsModel&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,title,bio);

@override
String toString() {
  return 'HostTranslationsModel(name: $name, title: $title, bio: $bio)';
}


}

/// @nodoc
abstract mixin class _$HostTranslationsModelCopyWith<$Res> implements $HostTranslationsModelCopyWith<$Res> {
  factory _$HostTranslationsModelCopyWith(_HostTranslationsModel value, $Res Function(_HostTranslationsModel) _then) = __$HostTranslationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? title, String? bio
});




}
/// @nodoc
class __$HostTranslationsModelCopyWithImpl<$Res>
    implements _$HostTranslationsModelCopyWith<$Res> {
  __$HostTranslationsModelCopyWithImpl(this._self, this._then);

  final _HostTranslationsModel _self;
  final $Res Function(_HostTranslationsModel) _then;

/// Create a copy of HostTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? title = freezed,Object? bio = freezed,}) {
  return _then(_HostTranslationsModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PageMetaModel {

 int get total; int get page; int get perPage; int get lastPage;
/// Create a copy of PageMetaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageMetaModelCopyWith<PageMetaModel> get copyWith => _$PageMetaModelCopyWithImpl<PageMetaModel>(this as PageMetaModel, _$identity);

  /// Serializes this PageMetaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageMetaModel&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,perPage,lastPage);

@override
String toString() {
  return 'PageMetaModel(total: $total, page: $page, perPage: $perPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class $PageMetaModelCopyWith<$Res>  {
  factory $PageMetaModelCopyWith(PageMetaModel value, $Res Function(PageMetaModel) _then) = _$PageMetaModelCopyWithImpl;
@useResult
$Res call({
 int total, int page, int perPage, int lastPage
});




}
/// @nodoc
class _$PageMetaModelCopyWithImpl<$Res>
    implements $PageMetaModelCopyWith<$Res> {
  _$PageMetaModelCopyWithImpl(this._self, this._then);

  final PageMetaModel _self;
  final $Res Function(PageMetaModel) _then;

/// Create a copy of PageMetaModel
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


/// Adds pattern-matching-related methods to [PageMetaModel].
extension PageMetaModelPatterns on PageMetaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageMetaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageMetaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageMetaModel value)  $default,){
final _that = this;
switch (_that) {
case _PageMetaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageMetaModel value)?  $default,){
final _that = this;
switch (_that) {
case _PageMetaModel() when $default != null:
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
case _PageMetaModel() when $default != null:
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
case _PageMetaModel():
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
case _PageMetaModel() when $default != null:
return $default(_that.total,_that.page,_that.perPage,_that.lastPage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageMetaModel implements PageMetaModel {
   _PageMetaModel({required this.total, required this.page, required this.perPage, required this.lastPage});
  factory _PageMetaModel.fromJson(Map<String, dynamic> json) => _$PageMetaModelFromJson(json);

@override final  int total;
@override final  int page;
@override final  int perPage;
@override final  int lastPage;

/// Create a copy of PageMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageMetaModelCopyWith<_PageMetaModel> get copyWith => __$PageMetaModelCopyWithImpl<_PageMetaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageMetaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageMetaModel&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,perPage,lastPage);

@override
String toString() {
  return 'PageMetaModel(total: $total, page: $page, perPage: $perPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class _$PageMetaModelCopyWith<$Res> implements $PageMetaModelCopyWith<$Res> {
  factory _$PageMetaModelCopyWith(_PageMetaModel value, $Res Function(_PageMetaModel) _then) = __$PageMetaModelCopyWithImpl;
@override @useResult
$Res call({
 int total, int page, int perPage, int lastPage
});




}
/// @nodoc
class __$PageMetaModelCopyWithImpl<$Res>
    implements _$PageMetaModelCopyWith<$Res> {
  __$PageMetaModelCopyWithImpl(this._self, this._then);

  final _PageMetaModel _self;
  final $Res Function(_PageMetaModel) _then;

/// Create a copy of PageMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? page = null,Object? perPage = null,Object? lastPage = null,}) {
  return _then(_PageMetaModel(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PageContentModel {

 List<ContentModel> get data; PageMetaModel get meta;
/// Create a copy of PageContentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageContentModelCopyWith<PageContentModel> get copyWith => _$PageContentModelCopyWithImpl<PageContentModel>(this as PageContentModel, _$identity);

  /// Serializes this PageContentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageContentModel&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),meta);

@override
String toString() {
  return 'PageContentModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $PageContentModelCopyWith<$Res>  {
  factory $PageContentModelCopyWith(PageContentModel value, $Res Function(PageContentModel) _then) = _$PageContentModelCopyWithImpl;
@useResult
$Res call({
 List<ContentModel> data, PageMetaModel meta
});


$PageMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class _$PageContentModelCopyWithImpl<$Res>
    implements $PageContentModelCopyWith<$Res> {
  _$PageContentModelCopyWithImpl(this._self, this._then);

  final PageContentModel _self;
  final $Res Function(PageContentModel) _then;

/// Create a copy of PageContentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ContentModel>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PageMetaModel,
  ));
}
/// Create a copy of PageContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageMetaModelCopyWith<$Res> get meta {
  
  return $PageMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [PageContentModel].
extension PageContentModelPatterns on PageContentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageContentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageContentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageContentModel value)  $default,){
final _that = this;
switch (_that) {
case _PageContentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageContentModel value)?  $default,){
final _that = this;
switch (_that) {
case _PageContentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ContentModel> data,  PageMetaModel meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageContentModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ContentModel> data,  PageMetaModel meta)  $default,) {final _that = this;
switch (_that) {
case _PageContentModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ContentModel> data,  PageMetaModel meta)?  $default,) {final _that = this;
switch (_that) {
case _PageContentModel() when $default != null:
return $default(_that.data,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageContentModel implements PageContentModel {
   _PageContentModel({required final  List<ContentModel> data, required this.meta}): _data = data;
  factory _PageContentModel.fromJson(Map<String, dynamic> json) => _$PageContentModelFromJson(json);

 final  List<ContentModel> _data;
@override List<ContentModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  PageMetaModel meta;

/// Create a copy of PageContentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageContentModelCopyWith<_PageContentModel> get copyWith => __$PageContentModelCopyWithImpl<_PageContentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageContentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageContentModel&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),meta);

@override
String toString() {
  return 'PageContentModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$PageContentModelCopyWith<$Res> implements $PageContentModelCopyWith<$Res> {
  factory _$PageContentModelCopyWith(_PageContentModel value, $Res Function(_PageContentModel) _then) = __$PageContentModelCopyWithImpl;
@override @useResult
$Res call({
 List<ContentModel> data, PageMetaModel meta
});


@override $PageMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class __$PageContentModelCopyWithImpl<$Res>
    implements _$PageContentModelCopyWith<$Res> {
  __$PageContentModelCopyWithImpl(this._self, this._then);

  final _PageContentModel _self;
  final $Res Function(_PageContentModel) _then;

/// Create a copy of PageContentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_PageContentModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ContentModel>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as PageMetaModel,
  ));
}

/// Create a copy of PageContentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageMetaModelCopyWith<$Res> get meta {
  
  return $PageMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$HomeHeroSlideModel {

 String? get id; String? get title; String? get description;@JsonKey(name: 'imageUrl') String? get image;@JsonKey(name: 'videoUrl') String? get video;@JsonKey(name: 'cta1Label') String? get cta1;@JsonKey(name: 'cta2Label') String? get cta2;@JsonKey(name: 'cta1Link') String? get ctaLink1;@JsonKey(name: 'cta2Link') String? get ctaLink2; int? get durationSeconds; int? get order; bool? get isActive;
/// Create a copy of HomeHeroSlideModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeHeroSlideModelCopyWith<HomeHeroSlideModel> get copyWith => _$HomeHeroSlideModelCopyWithImpl<HomeHeroSlideModel>(this as HomeHeroSlideModel, _$identity);

  /// Serializes this HomeHeroSlideModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeHeroSlideModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image)&&(identical(other.video, video) || other.video == video)&&(identical(other.cta1, cta1) || other.cta1 == cta1)&&(identical(other.cta2, cta2) || other.cta2 == cta2)&&(identical(other.ctaLink1, ctaLink1) || other.ctaLink1 == ctaLink1)&&(identical(other.ctaLink2, ctaLink2) || other.ctaLink2 == ctaLink2)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.order, order) || other.order == order)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,image,video,cta1,cta2,ctaLink1,ctaLink2,durationSeconds,order,isActive);

@override
String toString() {
  return 'HomeHeroSlideModel(id: $id, title: $title, description: $description, image: $image, video: $video, cta1: $cta1, cta2: $cta2, ctaLink1: $ctaLink1, ctaLink2: $ctaLink2, durationSeconds: $durationSeconds, order: $order, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $HomeHeroSlideModelCopyWith<$Res>  {
  factory $HomeHeroSlideModelCopyWith(HomeHeroSlideModel value, $Res Function(HomeHeroSlideModel) _then) = _$HomeHeroSlideModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? title, String? description,@JsonKey(name: 'imageUrl') String? image,@JsonKey(name: 'videoUrl') String? video,@JsonKey(name: 'cta1Label') String? cta1,@JsonKey(name: 'cta2Label') String? cta2,@JsonKey(name: 'cta1Link') String? ctaLink1,@JsonKey(name: 'cta2Link') String? ctaLink2, int? durationSeconds, int? order, bool? isActive
});




}
/// @nodoc
class _$HomeHeroSlideModelCopyWithImpl<$Res>
    implements $HomeHeroSlideModelCopyWith<$Res> {
  _$HomeHeroSlideModelCopyWithImpl(this._self, this._then);

  final HomeHeroSlideModel _self;
  final $Res Function(HomeHeroSlideModel) _then;

/// Create a copy of HomeHeroSlideModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? description = freezed,Object? image = freezed,Object? video = freezed,Object? cta1 = freezed,Object? cta2 = freezed,Object? ctaLink1 = freezed,Object? ctaLink2 = freezed,Object? durationSeconds = freezed,Object? order = freezed,Object? isActive = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as String?,cta1: freezed == cta1 ? _self.cta1 : cta1 // ignore: cast_nullable_to_non_nullable
as String?,cta2: freezed == cta2 ? _self.cta2 : cta2 // ignore: cast_nullable_to_non_nullable
as String?,ctaLink1: freezed == ctaLink1 ? _self.ctaLink1 : ctaLink1 // ignore: cast_nullable_to_non_nullable
as String?,ctaLink2: freezed == ctaLink2 ? _self.ctaLink2 : ctaLink2 // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeHeroSlideModel].
extension HomeHeroSlideModelPatterns on HomeHeroSlideModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeHeroSlideModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeHeroSlideModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeHeroSlideModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeHeroSlideModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeHeroSlideModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeHeroSlideModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? title,  String? description, @JsonKey(name: 'imageUrl')  String? image, @JsonKey(name: 'videoUrl')  String? video, @JsonKey(name: 'cta1Label')  String? cta1, @JsonKey(name: 'cta2Label')  String? cta2, @JsonKey(name: 'cta1Link')  String? ctaLink1, @JsonKey(name: 'cta2Link')  String? ctaLink2,  int? durationSeconds,  int? order,  bool? isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeHeroSlideModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? title,  String? description, @JsonKey(name: 'imageUrl')  String? image, @JsonKey(name: 'videoUrl')  String? video, @JsonKey(name: 'cta1Label')  String? cta1, @JsonKey(name: 'cta2Label')  String? cta2, @JsonKey(name: 'cta1Link')  String? ctaLink1, @JsonKey(name: 'cta2Link')  String? ctaLink2,  int? durationSeconds,  int? order,  bool? isActive)  $default,) {final _that = this;
switch (_that) {
case _HomeHeroSlideModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? title,  String? description, @JsonKey(name: 'imageUrl')  String? image, @JsonKey(name: 'videoUrl')  String? video, @JsonKey(name: 'cta1Label')  String? cta1, @JsonKey(name: 'cta2Label')  String? cta2, @JsonKey(name: 'cta1Link')  String? ctaLink1, @JsonKey(name: 'cta2Link')  String? ctaLink2,  int? durationSeconds,  int? order,  bool? isActive)?  $default,) {final _that = this;
switch (_that) {
case _HomeHeroSlideModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.image,_that.video,_that.cta1,_that.cta2,_that.ctaLink1,_that.ctaLink2,_that.durationSeconds,_that.order,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeHeroSlideModel implements HomeHeroSlideModel {
   _HomeHeroSlideModel({required this.id, required this.title, required this.description, @JsonKey(name: 'imageUrl') required this.image, @JsonKey(name: 'videoUrl') required this.video, @JsonKey(name: 'cta1Label') required this.cta1, @JsonKey(name: 'cta2Label') required this.cta2, @JsonKey(name: 'cta1Link') required this.ctaLink1, @JsonKey(name: 'cta2Link') required this.ctaLink2, required this.durationSeconds, required this.order, required this.isActive});
  factory _HomeHeroSlideModel.fromJson(Map<String, dynamic> json) => _$HomeHeroSlideModelFromJson(json);

@override final  String? id;
@override final  String? title;
@override final  String? description;
@override@JsonKey(name: 'imageUrl') final  String? image;
@override@JsonKey(name: 'videoUrl') final  String? video;
@override@JsonKey(name: 'cta1Label') final  String? cta1;
@override@JsonKey(name: 'cta2Label') final  String? cta2;
@override@JsonKey(name: 'cta1Link') final  String? ctaLink1;
@override@JsonKey(name: 'cta2Link') final  String? ctaLink2;
@override final  int? durationSeconds;
@override final  int? order;
@override final  bool? isActive;

/// Create a copy of HomeHeroSlideModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeHeroSlideModelCopyWith<_HomeHeroSlideModel> get copyWith => __$HomeHeroSlideModelCopyWithImpl<_HomeHeroSlideModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeHeroSlideModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeHeroSlideModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image)&&(identical(other.video, video) || other.video == video)&&(identical(other.cta1, cta1) || other.cta1 == cta1)&&(identical(other.cta2, cta2) || other.cta2 == cta2)&&(identical(other.ctaLink1, ctaLink1) || other.ctaLink1 == ctaLink1)&&(identical(other.ctaLink2, ctaLink2) || other.ctaLink2 == ctaLink2)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.order, order) || other.order == order)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,image,video,cta1,cta2,ctaLink1,ctaLink2,durationSeconds,order,isActive);

@override
String toString() {
  return 'HomeHeroSlideModel(id: $id, title: $title, description: $description, image: $image, video: $video, cta1: $cta1, cta2: $cta2, ctaLink1: $ctaLink1, ctaLink2: $ctaLink2, durationSeconds: $durationSeconds, order: $order, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$HomeHeroSlideModelCopyWith<$Res> implements $HomeHeroSlideModelCopyWith<$Res> {
  factory _$HomeHeroSlideModelCopyWith(_HomeHeroSlideModel value, $Res Function(_HomeHeroSlideModel) _then) = __$HomeHeroSlideModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? title, String? description,@JsonKey(name: 'imageUrl') String? image,@JsonKey(name: 'videoUrl') String? video,@JsonKey(name: 'cta1Label') String? cta1,@JsonKey(name: 'cta2Label') String? cta2,@JsonKey(name: 'cta1Link') String? ctaLink1,@JsonKey(name: 'cta2Link') String? ctaLink2, int? durationSeconds, int? order, bool? isActive
});




}
/// @nodoc
class __$HomeHeroSlideModelCopyWithImpl<$Res>
    implements _$HomeHeroSlideModelCopyWith<$Res> {
  __$HomeHeroSlideModelCopyWithImpl(this._self, this._then);

  final _HomeHeroSlideModel _self;
  final $Res Function(_HomeHeroSlideModel) _then;

/// Create a copy of HomeHeroSlideModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? description = freezed,Object? image = freezed,Object? video = freezed,Object? cta1 = freezed,Object? cta2 = freezed,Object? ctaLink1 = freezed,Object? ctaLink2 = freezed,Object? durationSeconds = freezed,Object? order = freezed,Object? isActive = freezed,}) {
  return _then(_HomeHeroSlideModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as String?,cta1: freezed == cta1 ? _self.cta1 : cta1 // ignore: cast_nullable_to_non_nullable
as String?,cta2: freezed == cta2 ? _self.cta2 : cta2 // ignore: cast_nullable_to_non_nullable
as String?,ctaLink1: freezed == ctaLink1 ? _self.ctaLink1 : ctaLink1 // ignore: cast_nullable_to_non_nullable
as String?,ctaLink2: freezed == ctaLink2 ? _self.ctaLink2 : ctaLink2 // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
