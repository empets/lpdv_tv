// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_verse.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleVerse {

 String get id; String get translationCode; String get book; int get chapter; int get verse; String get text; int get bookOrder; String? get bookCode;
/// Create a copy of BibleVerse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleVerseCopyWith<BibleVerse> get copyWith => _$BibleVerseCopyWithImpl<BibleVerse>(this as BibleVerse, _$identity);

  /// Serializes this BibleVerse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleVerse&&(identical(other.id, id) || other.id == id)&&(identical(other.translationCode, translationCode) || other.translationCode == translationCode)&&(identical(other.book, book) || other.book == book)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse)&&(identical(other.text, text) || other.text == text)&&(identical(other.bookOrder, bookOrder) || other.bookOrder == bookOrder)&&(identical(other.bookCode, bookCode) || other.bookCode == bookCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,translationCode,book,chapter,verse,text,bookOrder,bookCode);

@override
String toString() {
  return 'BibleVerse(id: $id, translationCode: $translationCode, book: $book, chapter: $chapter, verse: $verse, text: $text, bookOrder: $bookOrder, bookCode: $bookCode)';
}


}

/// @nodoc
abstract mixin class $BibleVerseCopyWith<$Res>  {
  factory $BibleVerseCopyWith(BibleVerse value, $Res Function(BibleVerse) _then) = _$BibleVerseCopyWithImpl;
@useResult
$Res call({
 String id, String translationCode, String book, int chapter, int verse, String text, int bookOrder, String? bookCode
});




}
/// @nodoc
class _$BibleVerseCopyWithImpl<$Res>
    implements $BibleVerseCopyWith<$Res> {
  _$BibleVerseCopyWithImpl(this._self, this._then);

  final BibleVerse _self;
  final $Res Function(BibleVerse) _then;

/// Create a copy of BibleVerse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? translationCode = null,Object? book = null,Object? chapter = null,Object? verse = null,Object? text = null,Object? bookOrder = null,Object? bookCode = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,translationCode: null == translationCode ? _self.translationCode : translationCode // ignore: cast_nullable_to_non_nullable
as String,book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verse: null == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,bookOrder: null == bookOrder ? _self.bookOrder : bookOrder // ignore: cast_nullable_to_non_nullable
as int,bookCode: freezed == bookCode ? _self.bookCode : bookCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleVerse].
extension BibleVersePatterns on BibleVerse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleVerse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleVerse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleVerse value)  $default,){
final _that = this;
switch (_that) {
case _BibleVerse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleVerse value)?  $default,){
final _that = this;
switch (_that) {
case _BibleVerse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String translationCode,  String book,  int chapter,  int verse,  String text,  int bookOrder,  String? bookCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleVerse() when $default != null:
return $default(_that.id,_that.translationCode,_that.book,_that.chapter,_that.verse,_that.text,_that.bookOrder,_that.bookCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String translationCode,  String book,  int chapter,  int verse,  String text,  int bookOrder,  String? bookCode)  $default,) {final _that = this;
switch (_that) {
case _BibleVerse():
return $default(_that.id,_that.translationCode,_that.book,_that.chapter,_that.verse,_that.text,_that.bookOrder,_that.bookCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String translationCode,  String book,  int chapter,  int verse,  String text,  int bookOrder,  String? bookCode)?  $default,) {final _that = this;
switch (_that) {
case _BibleVerse() when $default != null:
return $default(_that.id,_that.translationCode,_that.book,_that.chapter,_that.verse,_that.text,_that.bookOrder,_that.bookCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleVerse implements BibleVerse {
   _BibleVerse({required this.id, required this.translationCode, required this.book, required this.chapter, required this.verse, required this.text, this.bookOrder = 0, this.bookCode});
  factory _BibleVerse.fromJson(Map<String, dynamic> json) => _$BibleVerseFromJson(json);

@override final  String id;
@override final  String translationCode;
@override final  String book;
@override final  int chapter;
@override final  int verse;
@override final  String text;
@override@JsonKey() final  int bookOrder;
@override final  String? bookCode;

/// Create a copy of BibleVerse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleVerseCopyWith<_BibleVerse> get copyWith => __$BibleVerseCopyWithImpl<_BibleVerse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleVerseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleVerse&&(identical(other.id, id) || other.id == id)&&(identical(other.translationCode, translationCode) || other.translationCode == translationCode)&&(identical(other.book, book) || other.book == book)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse)&&(identical(other.text, text) || other.text == text)&&(identical(other.bookOrder, bookOrder) || other.bookOrder == bookOrder)&&(identical(other.bookCode, bookCode) || other.bookCode == bookCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,translationCode,book,chapter,verse,text,bookOrder,bookCode);

@override
String toString() {
  return 'BibleVerse(id: $id, translationCode: $translationCode, book: $book, chapter: $chapter, verse: $verse, text: $text, bookOrder: $bookOrder, bookCode: $bookCode)';
}


}

/// @nodoc
abstract mixin class _$BibleVerseCopyWith<$Res> implements $BibleVerseCopyWith<$Res> {
  factory _$BibleVerseCopyWith(_BibleVerse value, $Res Function(_BibleVerse) _then) = __$BibleVerseCopyWithImpl;
@override @useResult
$Res call({
 String id, String translationCode, String book, int chapter, int verse, String text, int bookOrder, String? bookCode
});




}
/// @nodoc
class __$BibleVerseCopyWithImpl<$Res>
    implements _$BibleVerseCopyWith<$Res> {
  __$BibleVerseCopyWithImpl(this._self, this._then);

  final _BibleVerse _self;
  final $Res Function(_BibleVerse) _then;

/// Create a copy of BibleVerse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? translationCode = null,Object? book = null,Object? chapter = null,Object? verse = null,Object? text = null,Object? bookOrder = null,Object? bookCode = freezed,}) {
  return _then(_BibleVerse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,translationCode: null == translationCode ? _self.translationCode : translationCode // ignore: cast_nullable_to_non_nullable
as String,book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verse: null == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,bookOrder: null == bookOrder ? _self.bookOrder : bookOrder // ignore: cast_nullable_to_non_nullable
as int,bookCode: freezed == bookCode ? _self.bookCode : bookCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
