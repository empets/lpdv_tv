// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_verse_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleVerseModel {

 String? get id; String? get translationCode; String? get book; String? get bookCode; int? get bookOrder; int? get chapter; int? get verse; String? get text;
/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleVerseModelCopyWith<BibleVerseModel> get copyWith => _$BibleVerseModelCopyWithImpl<BibleVerseModel>(this as BibleVerseModel, _$identity);

  /// Serializes this BibleVerseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleVerseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.translationCode, translationCode) || other.translationCode == translationCode)&&(identical(other.book, book) || other.book == book)&&(identical(other.bookCode, bookCode) || other.bookCode == bookCode)&&(identical(other.bookOrder, bookOrder) || other.bookOrder == bookOrder)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,translationCode,book,bookCode,bookOrder,chapter,verse,text);

@override
String toString() {
  return 'BibleVerseModel(id: $id, translationCode: $translationCode, book: $book, bookCode: $bookCode, bookOrder: $bookOrder, chapter: $chapter, verse: $verse, text: $text)';
}


}

/// @nodoc
abstract mixin class $BibleVerseModelCopyWith<$Res>  {
  factory $BibleVerseModelCopyWith(BibleVerseModel value, $Res Function(BibleVerseModel) _then) = _$BibleVerseModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? translationCode, String? book, String? bookCode, int? bookOrder, int? chapter, int? verse, String? text
});




}
/// @nodoc
class _$BibleVerseModelCopyWithImpl<$Res>
    implements $BibleVerseModelCopyWith<$Res> {
  _$BibleVerseModelCopyWithImpl(this._self, this._then);

  final BibleVerseModel _self;
  final $Res Function(BibleVerseModel) _then;

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? translationCode = freezed,Object? book = freezed,Object? bookCode = freezed,Object? bookOrder = freezed,Object? chapter = freezed,Object? verse = freezed,Object? text = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,translationCode: freezed == translationCode ? _self.translationCode : translationCode // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,bookCode: freezed == bookCode ? _self.bookCode : bookCode // ignore: cast_nullable_to_non_nullable
as String?,bookOrder: freezed == bookOrder ? _self.bookOrder : bookOrder // ignore: cast_nullable_to_non_nullable
as int?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,verse: freezed == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleVerseModel].
extension BibleVerseModelPatterns on BibleVerseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleVerseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleVerseModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleVerseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleVerseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? translationCode,  String? book,  String? bookCode,  int? bookOrder,  int? chapter,  int? verse,  String? text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
return $default(_that.id,_that.translationCode,_that.book,_that.bookCode,_that.bookOrder,_that.chapter,_that.verse,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? translationCode,  String? book,  String? bookCode,  int? bookOrder,  int? chapter,  int? verse,  String? text)  $default,) {final _that = this;
switch (_that) {
case _BibleVerseModel():
return $default(_that.id,_that.translationCode,_that.book,_that.bookCode,_that.bookOrder,_that.chapter,_that.verse,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? translationCode,  String? book,  String? bookCode,  int? bookOrder,  int? chapter,  int? verse,  String? text)?  $default,) {final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
return $default(_that.id,_that.translationCode,_that.book,_that.bookCode,_that.bookOrder,_that.chapter,_that.verse,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleVerseModel implements BibleVerseModel {
   _BibleVerseModel({this.id, this.translationCode, this.book, this.bookCode, this.bookOrder, this.chapter, this.verse, this.text});
  factory _BibleVerseModel.fromJson(Map<String, dynamic> json) => _$BibleVerseModelFromJson(json);

@override final  String? id;
@override final  String? translationCode;
@override final  String? book;
@override final  String? bookCode;
@override final  int? bookOrder;
@override final  int? chapter;
@override final  int? verse;
@override final  String? text;

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleVerseModelCopyWith<_BibleVerseModel> get copyWith => __$BibleVerseModelCopyWithImpl<_BibleVerseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleVerseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleVerseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.translationCode, translationCode) || other.translationCode == translationCode)&&(identical(other.book, book) || other.book == book)&&(identical(other.bookCode, bookCode) || other.bookCode == bookCode)&&(identical(other.bookOrder, bookOrder) || other.bookOrder == bookOrder)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,translationCode,book,bookCode,bookOrder,chapter,verse,text);

@override
String toString() {
  return 'BibleVerseModel(id: $id, translationCode: $translationCode, book: $book, bookCode: $bookCode, bookOrder: $bookOrder, chapter: $chapter, verse: $verse, text: $text)';
}


}

/// @nodoc
abstract mixin class _$BibleVerseModelCopyWith<$Res> implements $BibleVerseModelCopyWith<$Res> {
  factory _$BibleVerseModelCopyWith(_BibleVerseModel value, $Res Function(_BibleVerseModel) _then) = __$BibleVerseModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? translationCode, String? book, String? bookCode, int? bookOrder, int? chapter, int? verse, String? text
});




}
/// @nodoc
class __$BibleVerseModelCopyWithImpl<$Res>
    implements _$BibleVerseModelCopyWith<$Res> {
  __$BibleVerseModelCopyWithImpl(this._self, this._then);

  final _BibleVerseModel _self;
  final $Res Function(_BibleVerseModel) _then;

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? translationCode = freezed,Object? book = freezed,Object? bookCode = freezed,Object? bookOrder = freezed,Object? chapter = freezed,Object? verse = freezed,Object? text = freezed,}) {
  return _then(_BibleVerseModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,translationCode: freezed == translationCode ? _self.translationCode : translationCode // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,bookCode: freezed == bookCode ? _self.bookCode : bookCode // ignore: cast_nullable_to_non_nullable
as String?,bookOrder: freezed == bookOrder ? _self.bookOrder : bookOrder // ignore: cast_nullable_to_non_nullable
as int?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,verse: freezed == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
