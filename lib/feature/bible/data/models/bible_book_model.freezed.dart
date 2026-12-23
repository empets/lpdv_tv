// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_book_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleBookModel {

 String? get book; int? get bookOrder; int? get versesCount; String? get code; String? get name; String? get abbr; int? get order; String? get testament; String? get section; String? get sectionCode; int? get chapters;
/// Create a copy of BibleBookModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleBookModelCopyWith<BibleBookModel> get copyWith => _$BibleBookModelCopyWithImpl<BibleBookModel>(this as BibleBookModel, _$identity);

  /// Serializes this BibleBookModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleBookModel&&(identical(other.book, book) || other.book == book)&&(identical(other.bookOrder, bookOrder) || other.bookOrder == bookOrder)&&(identical(other.versesCount, versesCount) || other.versesCount == versesCount)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.abbr, abbr) || other.abbr == abbr)&&(identical(other.order, order) || other.order == order)&&(identical(other.testament, testament) || other.testament == testament)&&(identical(other.section, section) || other.section == section)&&(identical(other.sectionCode, sectionCode) || other.sectionCode == sectionCode)&&(identical(other.chapters, chapters) || other.chapters == chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,bookOrder,versesCount,code,name,abbr,order,testament,section,sectionCode,chapters);

@override
String toString() {
  return 'BibleBookModel(book: $book, bookOrder: $bookOrder, versesCount: $versesCount, code: $code, name: $name, abbr: $abbr, order: $order, testament: $testament, section: $section, sectionCode: $sectionCode, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class $BibleBookModelCopyWith<$Res>  {
  factory $BibleBookModelCopyWith(BibleBookModel value, $Res Function(BibleBookModel) _then) = _$BibleBookModelCopyWithImpl;
@useResult
$Res call({
 String? book, int? bookOrder, int? versesCount, String? code, String? name, String? abbr, int? order, String? testament, String? section, String? sectionCode, int? chapters
});




}
/// @nodoc
class _$BibleBookModelCopyWithImpl<$Res>
    implements $BibleBookModelCopyWith<$Res> {
  _$BibleBookModelCopyWithImpl(this._self, this._then);

  final BibleBookModel _self;
  final $Res Function(BibleBookModel) _then;

/// Create a copy of BibleBookModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = freezed,Object? bookOrder = freezed,Object? versesCount = freezed,Object? code = freezed,Object? name = freezed,Object? abbr = freezed,Object? order = freezed,Object? testament = freezed,Object? section = freezed,Object? sectionCode = freezed,Object? chapters = freezed,}) {
  return _then(_self.copyWith(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,bookOrder: freezed == bookOrder ? _self.bookOrder : bookOrder // ignore: cast_nullable_to_non_nullable
as int?,versesCount: freezed == versesCount ? _self.versesCount : versesCount // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,abbr: freezed == abbr ? _self.abbr : abbr // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,testament: freezed == testament ? _self.testament : testament // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,sectionCode: freezed == sectionCode ? _self.sectionCode : sectionCode // ignore: cast_nullable_to_non_nullable
as String?,chapters: freezed == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleBookModel].
extension BibleBookModelPatterns on BibleBookModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleBookModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleBookModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleBookModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleBookModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleBookModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleBookModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? book,  int? bookOrder,  int? versesCount,  String? code,  String? name,  String? abbr,  int? order,  String? testament,  String? section,  String? sectionCode,  int? chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleBookModel() when $default != null:
return $default(_that.book,_that.bookOrder,_that.versesCount,_that.code,_that.name,_that.abbr,_that.order,_that.testament,_that.section,_that.sectionCode,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? book,  int? bookOrder,  int? versesCount,  String? code,  String? name,  String? abbr,  int? order,  String? testament,  String? section,  String? sectionCode,  int? chapters)  $default,) {final _that = this;
switch (_that) {
case _BibleBookModel():
return $default(_that.book,_that.bookOrder,_that.versesCount,_that.code,_that.name,_that.abbr,_that.order,_that.testament,_that.section,_that.sectionCode,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? book,  int? bookOrder,  int? versesCount,  String? code,  String? name,  String? abbr,  int? order,  String? testament,  String? section,  String? sectionCode,  int? chapters)?  $default,) {final _that = this;
switch (_that) {
case _BibleBookModel() when $default != null:
return $default(_that.book,_that.bookOrder,_that.versesCount,_that.code,_that.name,_that.abbr,_that.order,_that.testament,_that.section,_that.sectionCode,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleBookModel implements BibleBookModel {
   _BibleBookModel({this.book, this.bookOrder, this.versesCount, this.code, this.name, this.abbr, this.order, this.testament, this.section, this.sectionCode, this.chapters});
  factory _BibleBookModel.fromJson(Map<String, dynamic> json) => _$BibleBookModelFromJson(json);

@override final  String? book;
@override final  int? bookOrder;
@override final  int? versesCount;
@override final  String? code;
@override final  String? name;
@override final  String? abbr;
@override final  int? order;
@override final  String? testament;
@override final  String? section;
@override final  String? sectionCode;
@override final  int? chapters;

/// Create a copy of BibleBookModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleBookModelCopyWith<_BibleBookModel> get copyWith => __$BibleBookModelCopyWithImpl<_BibleBookModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleBookModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleBookModel&&(identical(other.book, book) || other.book == book)&&(identical(other.bookOrder, bookOrder) || other.bookOrder == bookOrder)&&(identical(other.versesCount, versesCount) || other.versesCount == versesCount)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.abbr, abbr) || other.abbr == abbr)&&(identical(other.order, order) || other.order == order)&&(identical(other.testament, testament) || other.testament == testament)&&(identical(other.section, section) || other.section == section)&&(identical(other.sectionCode, sectionCode) || other.sectionCode == sectionCode)&&(identical(other.chapters, chapters) || other.chapters == chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,bookOrder,versesCount,code,name,abbr,order,testament,section,sectionCode,chapters);

@override
String toString() {
  return 'BibleBookModel(book: $book, bookOrder: $bookOrder, versesCount: $versesCount, code: $code, name: $name, abbr: $abbr, order: $order, testament: $testament, section: $section, sectionCode: $sectionCode, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$BibleBookModelCopyWith<$Res> implements $BibleBookModelCopyWith<$Res> {
  factory _$BibleBookModelCopyWith(_BibleBookModel value, $Res Function(_BibleBookModel) _then) = __$BibleBookModelCopyWithImpl;
@override @useResult
$Res call({
 String? book, int? bookOrder, int? versesCount, String? code, String? name, String? abbr, int? order, String? testament, String? section, String? sectionCode, int? chapters
});




}
/// @nodoc
class __$BibleBookModelCopyWithImpl<$Res>
    implements _$BibleBookModelCopyWith<$Res> {
  __$BibleBookModelCopyWithImpl(this._self, this._then);

  final _BibleBookModel _self;
  final $Res Function(_BibleBookModel) _then;

/// Create a copy of BibleBookModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = freezed,Object? bookOrder = freezed,Object? versesCount = freezed,Object? code = freezed,Object? name = freezed,Object? abbr = freezed,Object? order = freezed,Object? testament = freezed,Object? section = freezed,Object? sectionCode = freezed,Object? chapters = freezed,}) {
  return _then(_BibleBookModel(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,bookOrder: freezed == bookOrder ? _self.bookOrder : bookOrder // ignore: cast_nullable_to_non_nullable
as int?,versesCount: freezed == versesCount ? _self.versesCount : versesCount // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,abbr: freezed == abbr ? _self.abbr : abbr // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,testament: freezed == testament ? _self.testament : testament // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,sectionCode: freezed == sectionCode ? _self.sectionCode : sectionCode // ignore: cast_nullable_to_non_nullable
as String?,chapters: freezed == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
