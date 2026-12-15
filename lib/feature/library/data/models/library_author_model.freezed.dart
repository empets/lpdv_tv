// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_author_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LibraryAuthorEntryModel {

 String? get id; String? get name; String? get slug; String? get bio; String? get photoUrl; int? get booksCount;
/// Create a copy of LibraryAuthorEntryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryAuthorEntryModelCopyWith<LibraryAuthorEntryModel> get copyWith => _$LibraryAuthorEntryModelCopyWithImpl<LibraryAuthorEntryModel>(this as LibraryAuthorEntryModel, _$identity);

  /// Serializes this LibraryAuthorEntryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryAuthorEntryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.booksCount, booksCount) || other.booksCount == booksCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,bio,photoUrl,booksCount);

@override
String toString() {
  return 'LibraryAuthorEntryModel(id: $id, name: $name, slug: $slug, bio: $bio, photoUrl: $photoUrl, booksCount: $booksCount)';
}


}

/// @nodoc
abstract mixin class $LibraryAuthorEntryModelCopyWith<$Res>  {
  factory $LibraryAuthorEntryModelCopyWith(LibraryAuthorEntryModel value, $Res Function(LibraryAuthorEntryModel) _then) = _$LibraryAuthorEntryModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? slug, String? bio, String? photoUrl, int? booksCount
});




}
/// @nodoc
class _$LibraryAuthorEntryModelCopyWithImpl<$Res>
    implements $LibraryAuthorEntryModelCopyWith<$Res> {
  _$LibraryAuthorEntryModelCopyWithImpl(this._self, this._then);

  final LibraryAuthorEntryModel _self;
  final $Res Function(LibraryAuthorEntryModel) _then;

/// Create a copy of LibraryAuthorEntryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? bio = freezed,Object? photoUrl = freezed,Object? booksCount = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,booksCount: freezed == booksCount ? _self.booksCount : booksCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryAuthorEntryModel].
extension LibraryAuthorEntryModelPatterns on LibraryAuthorEntryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryAuthorEntryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryAuthorEntryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryAuthorEntryModel value)  $default,){
final _that = this;
switch (_that) {
case _LibraryAuthorEntryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryAuthorEntryModel value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryAuthorEntryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? bio,  String? photoUrl,  int? booksCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryAuthorEntryModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.bio,_that.photoUrl,_that.booksCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  String? bio,  String? photoUrl,  int? booksCount)  $default,) {final _that = this;
switch (_that) {
case _LibraryAuthorEntryModel():
return $default(_that.id,_that.name,_that.slug,_that.bio,_that.photoUrl,_that.booksCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? slug,  String? bio,  String? photoUrl,  int? booksCount)?  $default,) {final _that = this;
switch (_that) {
case _LibraryAuthorEntryModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.bio,_that.photoUrl,_that.booksCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryAuthorEntryModel implements LibraryAuthorEntryModel {
   _LibraryAuthorEntryModel({this.id, this.name, this.slug, this.bio, this.photoUrl, this.booksCount});
  factory _LibraryAuthorEntryModel.fromJson(Map<String, dynamic> json) => _$LibraryAuthorEntryModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? slug;
@override final  String? bio;
@override final  String? photoUrl;
@override final  int? booksCount;

/// Create a copy of LibraryAuthorEntryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryAuthorEntryModelCopyWith<_LibraryAuthorEntryModel> get copyWith => __$LibraryAuthorEntryModelCopyWithImpl<_LibraryAuthorEntryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryAuthorEntryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryAuthorEntryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.booksCount, booksCount) || other.booksCount == booksCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,bio,photoUrl,booksCount);

@override
String toString() {
  return 'LibraryAuthorEntryModel(id: $id, name: $name, slug: $slug, bio: $bio, photoUrl: $photoUrl, booksCount: $booksCount)';
}


}

/// @nodoc
abstract mixin class _$LibraryAuthorEntryModelCopyWith<$Res> implements $LibraryAuthorEntryModelCopyWith<$Res> {
  factory _$LibraryAuthorEntryModelCopyWith(_LibraryAuthorEntryModel value, $Res Function(_LibraryAuthorEntryModel) _then) = __$LibraryAuthorEntryModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? slug, String? bio, String? photoUrl, int? booksCount
});




}
/// @nodoc
class __$LibraryAuthorEntryModelCopyWithImpl<$Res>
    implements _$LibraryAuthorEntryModelCopyWith<$Res> {
  __$LibraryAuthorEntryModelCopyWithImpl(this._self, this._then);

  final _LibraryAuthorEntryModel _self;
  final $Res Function(_LibraryAuthorEntryModel) _then;

/// Create a copy of LibraryAuthorEntryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? bio = freezed,Object? photoUrl = freezed,Object? booksCount = freezed,}) {
  return _then(_LibraryAuthorEntryModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,booksCount: freezed == booksCount ? _self.booksCount : booksCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
