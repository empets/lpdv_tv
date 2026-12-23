// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingPlanRef {

 String get book; String get chapters;
/// Create a copy of ReadingPlanRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanRefCopyWith<ReadingPlanRef> get copyWith => _$ReadingPlanRefCopyWithImpl<ReadingPlanRef>(this as ReadingPlanRef, _$identity);

  /// Serializes this ReadingPlanRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanRef&&(identical(other.book, book) || other.book == book)&&(identical(other.chapters, chapters) || other.chapters == chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,chapters);

@override
String toString() {
  return 'ReadingPlanRef(book: $book, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanRefCopyWith<$Res>  {
  factory $ReadingPlanRefCopyWith(ReadingPlanRef value, $Res Function(ReadingPlanRef) _then) = _$ReadingPlanRefCopyWithImpl;
@useResult
$Res call({
 String book, String chapters
});




}
/// @nodoc
class _$ReadingPlanRefCopyWithImpl<$Res>
    implements $ReadingPlanRefCopyWith<$Res> {
  _$ReadingPlanRefCopyWithImpl(this._self, this._then);

  final ReadingPlanRef _self;
  final $Res Function(ReadingPlanRef) _then;

/// Create a copy of ReadingPlanRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = null,Object? chapters = null,}) {
  return _then(_self.copyWith(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanRef].
extension ReadingPlanRefPatterns on ReadingPlanRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanRef value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanRef value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String book,  String chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanRef() when $default != null:
return $default(_that.book,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String book,  String chapters)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanRef():
return $default(_that.book,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String book,  String chapters)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanRef() when $default != null:
return $default(_that.book,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanRef implements ReadingPlanRef {
   _ReadingPlanRef({required this.book, required this.chapters});
  factory _ReadingPlanRef.fromJson(Map<String, dynamic> json) => _$ReadingPlanRefFromJson(json);

@override final  String book;
@override final  String chapters;

/// Create a copy of ReadingPlanRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanRefCopyWith<_ReadingPlanRef> get copyWith => __$ReadingPlanRefCopyWithImpl<_ReadingPlanRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanRef&&(identical(other.book, book) || other.book == book)&&(identical(other.chapters, chapters) || other.chapters == chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,chapters);

@override
String toString() {
  return 'ReadingPlanRef(book: $book, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanRefCopyWith<$Res> implements $ReadingPlanRefCopyWith<$Res> {
  factory _$ReadingPlanRefCopyWith(_ReadingPlanRef value, $Res Function(_ReadingPlanRef) _then) = __$ReadingPlanRefCopyWithImpl;
@override @useResult
$Res call({
 String book, String chapters
});




}
/// @nodoc
class __$ReadingPlanRefCopyWithImpl<$Res>
    implements _$ReadingPlanRefCopyWith<$Res> {
  __$ReadingPlanRefCopyWithImpl(this._self, this._then);

  final _ReadingPlanRef _self;
  final $Res Function(_ReadingPlanRef) _then;

/// Create a copy of ReadingPlanRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = null,Object? chapters = null,}) {
  return _then(_ReadingPlanRef(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
