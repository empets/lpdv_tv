// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_stream_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LiveStreamModel {

 String get id; String get slug; String get title; String get streamUrl; bool get isAudioOnly; String get startAt; String? get endAt; bool get isActive; String? get status; String? get thumbnailUrl; String? get description; List<String>? get tags;
/// Create a copy of LiveStreamModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveStreamModelCopyWith<LiveStreamModel> get copyWith => _$LiveStreamModelCopyWithImpl<LiveStreamModel>(this as LiveStreamModel, _$identity);

  /// Serializes this LiveStreamModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.streamUrl, streamUrl) || other.streamUrl == streamUrl)&&(identical(other.isAudioOnly, isAudioOnly) || other.isAudioOnly == isAudioOnly)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.status, status) || other.status == status)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,streamUrl,isAudioOnly,startAt,endAt,isActive,status,thumbnailUrl,description,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'LiveStreamModel(id: $id, slug: $slug, title: $title, streamUrl: $streamUrl, isAudioOnly: $isAudioOnly, startAt: $startAt, endAt: $endAt, isActive: $isActive, status: $status, thumbnailUrl: $thumbnailUrl, description: $description, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $LiveStreamModelCopyWith<$Res>  {
  factory $LiveStreamModelCopyWith(LiveStreamModel value, $Res Function(LiveStreamModel) _then) = _$LiveStreamModelCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String title, String streamUrl, bool isAudioOnly, String startAt, String? endAt, bool isActive, String? status, String? thumbnailUrl, String? description, List<String>? tags
});




}
/// @nodoc
class _$LiveStreamModelCopyWithImpl<$Res>
    implements $LiveStreamModelCopyWith<$Res> {
  _$LiveStreamModelCopyWithImpl(this._self, this._then);

  final LiveStreamModel _self;
  final $Res Function(LiveStreamModel) _then;

/// Create a copy of LiveStreamModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? streamUrl = null,Object? isAudioOnly = null,Object? startAt = null,Object? endAt = freezed,Object? isActive = null,Object? status = freezed,Object? thumbnailUrl = freezed,Object? description = freezed,Object? tags = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,streamUrl: null == streamUrl ? _self.streamUrl : streamUrl // ignore: cast_nullable_to_non_nullable
as String,isAudioOnly: null == isAudioOnly ? _self.isAudioOnly : isAudioOnly // ignore: cast_nullable_to_non_nullable
as bool,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveStreamModel].
extension LiveStreamModelPatterns on LiveStreamModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveStreamModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveStreamModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveStreamModel value)  $default,){
final _that = this;
switch (_that) {
case _LiveStreamModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveStreamModel value)?  $default,){
final _that = this;
switch (_that) {
case _LiveStreamModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String streamUrl,  bool isAudioOnly,  String startAt,  String? endAt,  bool isActive,  String? status,  String? thumbnailUrl,  String? description,  List<String>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveStreamModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.streamUrl,_that.isAudioOnly,_that.startAt,_that.endAt,_that.isActive,_that.status,_that.thumbnailUrl,_that.description,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String streamUrl,  bool isAudioOnly,  String startAt,  String? endAt,  bool isActive,  String? status,  String? thumbnailUrl,  String? description,  List<String>? tags)  $default,) {final _that = this;
switch (_that) {
case _LiveStreamModel():
return $default(_that.id,_that.slug,_that.title,_that.streamUrl,_that.isAudioOnly,_that.startAt,_that.endAt,_that.isActive,_that.status,_that.thumbnailUrl,_that.description,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String title,  String streamUrl,  bool isAudioOnly,  String startAt,  String? endAt,  bool isActive,  String? status,  String? thumbnailUrl,  String? description,  List<String>? tags)?  $default,) {final _that = this;
switch (_that) {
case _LiveStreamModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.streamUrl,_that.isAudioOnly,_that.startAt,_that.endAt,_that.isActive,_that.status,_that.thumbnailUrl,_that.description,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveStreamModel implements LiveStreamModel {
   _LiveStreamModel({required this.id, required this.slug, required this.title, required this.streamUrl, required this.isAudioOnly, required this.startAt, this.endAt, required this.isActive, this.status, this.thumbnailUrl, this.description, final  List<String>? tags}): _tags = tags;
  factory _LiveStreamModel.fromJson(Map<String, dynamic> json) => _$LiveStreamModelFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String title;
@override final  String streamUrl;
@override final  bool isAudioOnly;
@override final  String startAt;
@override final  String? endAt;
@override final  bool isActive;
@override final  String? status;
@override final  String? thumbnailUrl;
@override final  String? description;
 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of LiveStreamModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveStreamModelCopyWith<_LiveStreamModel> get copyWith => __$LiveStreamModelCopyWithImpl<_LiveStreamModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveStreamModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveStreamModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.streamUrl, streamUrl) || other.streamUrl == streamUrl)&&(identical(other.isAudioOnly, isAudioOnly) || other.isAudioOnly == isAudioOnly)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.status, status) || other.status == status)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,streamUrl,isAudioOnly,startAt,endAt,isActive,status,thumbnailUrl,description,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'LiveStreamModel(id: $id, slug: $slug, title: $title, streamUrl: $streamUrl, isAudioOnly: $isAudioOnly, startAt: $startAt, endAt: $endAt, isActive: $isActive, status: $status, thumbnailUrl: $thumbnailUrl, description: $description, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$LiveStreamModelCopyWith<$Res> implements $LiveStreamModelCopyWith<$Res> {
  factory _$LiveStreamModelCopyWith(_LiveStreamModel value, $Res Function(_LiveStreamModel) _then) = __$LiveStreamModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String title, String streamUrl, bool isAudioOnly, String startAt, String? endAt, bool isActive, String? status, String? thumbnailUrl, String? description, List<String>? tags
});




}
/// @nodoc
class __$LiveStreamModelCopyWithImpl<$Res>
    implements _$LiveStreamModelCopyWith<$Res> {
  __$LiveStreamModelCopyWithImpl(this._self, this._then);

  final _LiveStreamModel _self;
  final $Res Function(_LiveStreamModel) _then;

/// Create a copy of LiveStreamModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? streamUrl = null,Object? isAudioOnly = null,Object? startAt = null,Object? endAt = freezed,Object? isActive = null,Object? status = freezed,Object? thumbnailUrl = freezed,Object? description = freezed,Object? tags = freezed,}) {
  return _then(_LiveStreamModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,streamUrl: null == streamUrl ? _self.streamUrl : streamUrl // ignore: cast_nullable_to_non_nullable
as String,isAudioOnly: null == isAudioOnly ? _self.isAudioOnly : isAudioOnly // ignore: cast_nullable_to_non_nullable
as bool,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
