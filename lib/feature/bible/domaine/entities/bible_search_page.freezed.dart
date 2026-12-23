// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_search_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BibleSearchPage {

 List<BibleVerse> get verses; int get total;
/// Create a copy of BibleSearchPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleSearchPageCopyWith<BibleSearchPage> get copyWith => _$BibleSearchPageCopyWithImpl<BibleSearchPage>(this as BibleSearchPage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleSearchPage&&const DeepCollectionEquality().equals(other.verses, verses)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(verses),total);

@override
String toString() {
  return 'BibleSearchPage(verses: $verses, total: $total)';
}


}

/// @nodoc
abstract mixin class $BibleSearchPageCopyWith<$Res>  {
  factory $BibleSearchPageCopyWith(BibleSearchPage value, $Res Function(BibleSearchPage) _then) = _$BibleSearchPageCopyWithImpl;
@useResult
$Res call({
 List<BibleVerse> verses, int total
});




}
/// @nodoc
class _$BibleSearchPageCopyWithImpl<$Res>
    implements $BibleSearchPageCopyWith<$Res> {
  _$BibleSearchPageCopyWithImpl(this._self, this._then);

  final BibleSearchPage _self;
  final $Res Function(BibleSearchPage) _then;

/// Create a copy of BibleSearchPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? verses = null,Object? total = null,}) {
  return _then(_self.copyWith(
verses: null == verses ? _self.verses : verses // ignore: cast_nullable_to_non_nullable
as List<BibleVerse>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleSearchPage].
extension BibleSearchPagePatterns on BibleSearchPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleSearchPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleSearchPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleSearchPage value)  $default,){
final _that = this;
switch (_that) {
case _BibleSearchPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleSearchPage value)?  $default,){
final _that = this;
switch (_that) {
case _BibleSearchPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BibleVerse> verses,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleSearchPage() when $default != null:
return $default(_that.verses,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BibleVerse> verses,  int total)  $default,) {final _that = this;
switch (_that) {
case _BibleSearchPage():
return $default(_that.verses,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BibleVerse> verses,  int total)?  $default,) {final _that = this;
switch (_that) {
case _BibleSearchPage() when $default != null:
return $default(_that.verses,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _BibleSearchPage implements BibleSearchPage {
   _BibleSearchPage({final  List<BibleVerse> verses = const <BibleVerse>[], this.total = 0}): _verses = verses;
  

 final  List<BibleVerse> _verses;
@override@JsonKey() List<BibleVerse> get verses {
  if (_verses is EqualUnmodifiableListView) return _verses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_verses);
}

@override@JsonKey() final  int total;

/// Create a copy of BibleSearchPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleSearchPageCopyWith<_BibleSearchPage> get copyWith => __$BibleSearchPageCopyWithImpl<_BibleSearchPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleSearchPage&&const DeepCollectionEquality().equals(other._verses, _verses)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_verses),total);

@override
String toString() {
  return 'BibleSearchPage(verses: $verses, total: $total)';
}


}

/// @nodoc
abstract mixin class _$BibleSearchPageCopyWith<$Res> implements $BibleSearchPageCopyWith<$Res> {
  factory _$BibleSearchPageCopyWith(_BibleSearchPage value, $Res Function(_BibleSearchPage) _then) = __$BibleSearchPageCopyWithImpl;
@override @useResult
$Res call({
 List<BibleVerse> verses, int total
});




}
/// @nodoc
class __$BibleSearchPageCopyWithImpl<$Res>
    implements _$BibleSearchPageCopyWith<$Res> {
  __$BibleSearchPageCopyWithImpl(this._self, this._then);

  final _BibleSearchPage _self;
  final $Res Function(_BibleSearchPage) _then;

/// Create a copy of BibleSearchPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? verses = null,Object? total = null,}) {
  return _then(_BibleSearchPage(
verses: null == verses ? _self._verses : verses // ignore: cast_nullable_to_non_nullable
as List<BibleVerse>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
