// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_chapter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleChapterModel {

 int? get chapter; int? get versesCount;
/// Create a copy of BibleChapterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleChapterModelCopyWith<BibleChapterModel> get copyWith => _$BibleChapterModelCopyWithImpl<BibleChapterModel>(this as BibleChapterModel, _$identity);

  /// Serializes this BibleChapterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleChapterModel&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.versesCount, versesCount) || other.versesCount == versesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chapter,versesCount);

@override
String toString() {
  return 'BibleChapterModel(chapter: $chapter, versesCount: $versesCount)';
}


}

/// @nodoc
abstract mixin class $BibleChapterModelCopyWith<$Res>  {
  factory $BibleChapterModelCopyWith(BibleChapterModel value, $Res Function(BibleChapterModel) _then) = _$BibleChapterModelCopyWithImpl;
@useResult
$Res call({
 int? chapter, int? versesCount
});




}
/// @nodoc
class _$BibleChapterModelCopyWithImpl<$Res>
    implements $BibleChapterModelCopyWith<$Res> {
  _$BibleChapterModelCopyWithImpl(this._self, this._then);

  final BibleChapterModel _self;
  final $Res Function(BibleChapterModel) _then;

/// Create a copy of BibleChapterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = freezed,Object? versesCount = freezed,}) {
  return _then(_self.copyWith(
chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,versesCount: freezed == versesCount ? _self.versesCount : versesCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleChapterModel].
extension BibleChapterModelPatterns on BibleChapterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleChapterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleChapterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleChapterModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleChapterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleChapterModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleChapterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? chapter,  int? versesCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleChapterModel() when $default != null:
return $default(_that.chapter,_that.versesCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? chapter,  int? versesCount)  $default,) {final _that = this;
switch (_that) {
case _BibleChapterModel():
return $default(_that.chapter,_that.versesCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? chapter,  int? versesCount)?  $default,) {final _that = this;
switch (_that) {
case _BibleChapterModel() when $default != null:
return $default(_that.chapter,_that.versesCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleChapterModel implements BibleChapterModel {
   _BibleChapterModel({this.chapter, this.versesCount});
  factory _BibleChapterModel.fromJson(Map<String, dynamic> json) => _$BibleChapterModelFromJson(json);

@override final  int? chapter;
@override final  int? versesCount;

/// Create a copy of BibleChapterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleChapterModelCopyWith<_BibleChapterModel> get copyWith => __$BibleChapterModelCopyWithImpl<_BibleChapterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleChapterModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleChapterModel&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.versesCount, versesCount) || other.versesCount == versesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chapter,versesCount);

@override
String toString() {
  return 'BibleChapterModel(chapter: $chapter, versesCount: $versesCount)';
}


}

/// @nodoc
abstract mixin class _$BibleChapterModelCopyWith<$Res> implements $BibleChapterModelCopyWith<$Res> {
  factory _$BibleChapterModelCopyWith(_BibleChapterModel value, $Res Function(_BibleChapterModel) _then) = __$BibleChapterModelCopyWithImpl;
@override @useResult
$Res call({
 int? chapter, int? versesCount
});




}
/// @nodoc
class __$BibleChapterModelCopyWithImpl<$Res>
    implements _$BibleChapterModelCopyWith<$Res> {
  __$BibleChapterModelCopyWithImpl(this._self, this._then);

  final _BibleChapterModel _self;
  final $Res Function(_BibleChapterModel) _then;

/// Create a copy of BibleChapterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = freezed,Object? versesCount = freezed,}) {
  return _then(_BibleChapterModel(
chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,versesCount: freezed == versesCount ? _self.versesCount : versesCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
