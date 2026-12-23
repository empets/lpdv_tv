// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_marks.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleMarks {

 List<VerseRef> get bookmarks;
/// Create a copy of BibleMarks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleMarksCopyWith<BibleMarks> get copyWith => _$BibleMarksCopyWithImpl<BibleMarks>(this as BibleMarks, _$identity);

  /// Serializes this BibleMarks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleMarks&&const DeepCollectionEquality().equals(other.bookmarks, bookmarks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bookmarks));

@override
String toString() {
  return 'BibleMarks(bookmarks: $bookmarks)';
}


}

/// @nodoc
abstract mixin class $BibleMarksCopyWith<$Res>  {
  factory $BibleMarksCopyWith(BibleMarks value, $Res Function(BibleMarks) _then) = _$BibleMarksCopyWithImpl;
@useResult
$Res call({
 List<VerseRef> bookmarks
});




}
/// @nodoc
class _$BibleMarksCopyWithImpl<$Res>
    implements $BibleMarksCopyWith<$Res> {
  _$BibleMarksCopyWithImpl(this._self, this._then);

  final BibleMarks _self;
  final $Res Function(BibleMarks) _then;

/// Create a copy of BibleMarks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookmarks = null,}) {
  return _then(_self.copyWith(
bookmarks: null == bookmarks ? _self.bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<VerseRef>,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleMarks].
extension BibleMarksPatterns on BibleMarks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleMarks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleMarks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleMarks value)  $default,){
final _that = this;
switch (_that) {
case _BibleMarks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleMarks value)?  $default,){
final _that = this;
switch (_that) {
case _BibleMarks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VerseRef> bookmarks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleMarks() when $default != null:
return $default(_that.bookmarks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VerseRef> bookmarks)  $default,) {final _that = this;
switch (_that) {
case _BibleMarks():
return $default(_that.bookmarks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VerseRef> bookmarks)?  $default,) {final _that = this;
switch (_that) {
case _BibleMarks() when $default != null:
return $default(_that.bookmarks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleMarks implements BibleMarks {
   _BibleMarks({final  List<VerseRef> bookmarks = const <VerseRef>[]}): _bookmarks = bookmarks;
  factory _BibleMarks.fromJson(Map<String, dynamic> json) => _$BibleMarksFromJson(json);

 final  List<VerseRef> _bookmarks;
@override@JsonKey() List<VerseRef> get bookmarks {
  if (_bookmarks is EqualUnmodifiableListView) return _bookmarks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookmarks);
}


/// Create a copy of BibleMarks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleMarksCopyWith<_BibleMarks> get copyWith => __$BibleMarksCopyWithImpl<_BibleMarks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleMarksToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleMarks&&const DeepCollectionEquality().equals(other._bookmarks, _bookmarks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookmarks));

@override
String toString() {
  return 'BibleMarks(bookmarks: $bookmarks)';
}


}

/// @nodoc
abstract mixin class _$BibleMarksCopyWith<$Res> implements $BibleMarksCopyWith<$Res> {
  factory _$BibleMarksCopyWith(_BibleMarks value, $Res Function(_BibleMarks) _then) = __$BibleMarksCopyWithImpl;
@override @useResult
$Res call({
 List<VerseRef> bookmarks
});




}
/// @nodoc
class __$BibleMarksCopyWithImpl<$Res>
    implements _$BibleMarksCopyWith<$Res> {
  __$BibleMarksCopyWithImpl(this._self, this._then);

  final _BibleMarks _self;
  final $Res Function(_BibleMarks) _then;

/// Create a copy of BibleMarks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookmarks = null,}) {
  return _then(_BibleMarks(
bookmarks: null == bookmarks ? _self._bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<VerseRef>,
  ));
}


}

// dart format on
