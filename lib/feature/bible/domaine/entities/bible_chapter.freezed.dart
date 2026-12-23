// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_chapter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleChapter {

 int get chapter; int get versesCount;
/// Create a copy of BibleChapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleChapterCopyWith<BibleChapter> get copyWith => _$BibleChapterCopyWithImpl<BibleChapter>(this as BibleChapter, _$identity);

  /// Serializes this BibleChapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleChapter&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.versesCount, versesCount) || other.versesCount == versesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chapter,versesCount);

@override
String toString() {
  return 'BibleChapter(chapter: $chapter, versesCount: $versesCount)';
}


}

/// @nodoc
abstract mixin class $BibleChapterCopyWith<$Res>  {
  factory $BibleChapterCopyWith(BibleChapter value, $Res Function(BibleChapter) _then) = _$BibleChapterCopyWithImpl;
@useResult
$Res call({
 int chapter, int versesCount
});




}
/// @nodoc
class _$BibleChapterCopyWithImpl<$Res>
    implements $BibleChapterCopyWith<$Res> {
  _$BibleChapterCopyWithImpl(this._self, this._then);

  final BibleChapter _self;
  final $Res Function(BibleChapter) _then;

/// Create a copy of BibleChapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,Object? versesCount = null,}) {
  return _then(_self.copyWith(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,versesCount: null == versesCount ? _self.versesCount : versesCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleChapter].
extension BibleChapterPatterns on BibleChapter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleChapter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleChapter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleChapter value)  $default,){
final _that = this;
switch (_that) {
case _BibleChapter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleChapter value)?  $default,){
final _that = this;
switch (_that) {
case _BibleChapter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int chapter,  int versesCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleChapter() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int chapter,  int versesCount)  $default,) {final _that = this;
switch (_that) {
case _BibleChapter():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int chapter,  int versesCount)?  $default,) {final _that = this;
switch (_that) {
case _BibleChapter() when $default != null:
return $default(_that.chapter,_that.versesCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleChapter implements BibleChapter {
   _BibleChapter({required this.chapter, this.versesCount = 0});
  factory _BibleChapter.fromJson(Map<String, dynamic> json) => _$BibleChapterFromJson(json);

@override final  int chapter;
@override@JsonKey() final  int versesCount;

/// Create a copy of BibleChapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleChapterCopyWith<_BibleChapter> get copyWith => __$BibleChapterCopyWithImpl<_BibleChapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleChapterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleChapter&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.versesCount, versesCount) || other.versesCount == versesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chapter,versesCount);

@override
String toString() {
  return 'BibleChapter(chapter: $chapter, versesCount: $versesCount)';
}


}

/// @nodoc
abstract mixin class _$BibleChapterCopyWith<$Res> implements $BibleChapterCopyWith<$Res> {
  factory _$BibleChapterCopyWith(_BibleChapter value, $Res Function(_BibleChapter) _then) = __$BibleChapterCopyWithImpl;
@override @useResult
$Res call({
 int chapter, int versesCount
});




}
/// @nodoc
class __$BibleChapterCopyWithImpl<$Res>
    implements _$BibleChapterCopyWith<$Res> {
  __$BibleChapterCopyWithImpl(this._self, this._then);

  final _BibleChapter _self;
  final $Res Function(_BibleChapter) _then;

/// Create a copy of BibleChapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,Object? versesCount = null,}) {
  return _then(_BibleChapter(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,versesCount: null == versesCount ? _self.versesCount : versesCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
