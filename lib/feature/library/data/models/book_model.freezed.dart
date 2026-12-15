// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookModel {

 String? get id; String? get slug; String? get title; BookTranslationsModel? get translations; String? get format; String? get description; String? get coverUrl; BookAuthorModel? get author; double? get priceCents; String? get currency; bool? get isFree; bool? get hasFile; bool? get hasSample; int? get downloadsCount; String? get category;
/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookModelCopyWith<BookModel> get copyWith => _$BookModelCopyWithImpl<BookModel>(this as BookModel, _$identity);

  /// Serializes this BookModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.format, format) || other.format == format)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.hasFile, hasFile) || other.hasFile == hasFile)&&(identical(other.hasSample, hasSample) || other.hasSample == hasSample)&&(identical(other.downloadsCount, downloadsCount) || other.downloadsCount == downloadsCount)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,translations,format,description,coverUrl,author,priceCents,currency,isFree,hasFile,hasSample,downloadsCount,category);

@override
String toString() {
  return 'BookModel(id: $id, slug: $slug, title: $title, translations: $translations, format: $format, description: $description, coverUrl: $coverUrl, author: $author, priceCents: $priceCents, currency: $currency, isFree: $isFree, hasFile: $hasFile, hasSample: $hasSample, downloadsCount: $downloadsCount, category: $category)';
}


}

/// @nodoc
abstract mixin class $BookModelCopyWith<$Res>  {
  factory $BookModelCopyWith(BookModel value, $Res Function(BookModel) _then) = _$BookModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? slug, String? title, BookTranslationsModel? translations, String? format, String? description, String? coverUrl, BookAuthorModel? author, double? priceCents, String? currency, bool? isFree, bool? hasFile, bool? hasSample, int? downloadsCount, String? category
});


$BookTranslationsModelCopyWith<$Res>? get translations;$BookAuthorModelCopyWith<$Res>? get author;

}
/// @nodoc
class _$BookModelCopyWithImpl<$Res>
    implements $BookModelCopyWith<$Res> {
  _$BookModelCopyWithImpl(this._self, this._then);

  final BookModel _self;
  final $Res Function(BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? translations = freezed,Object? format = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? author = freezed,Object? priceCents = freezed,Object? currency = freezed,Object? isFree = freezed,Object? hasFile = freezed,Object? hasSample = freezed,Object? downloadsCount = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as BookTranslationsModel?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as BookAuthorModel?,priceCents: freezed == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,isFree: freezed == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool?,hasFile: freezed == hasFile ? _self.hasFile : hasFile // ignore: cast_nullable_to_non_nullable
as bool?,hasSample: freezed == hasSample ? _self.hasSample : hasSample // ignore: cast_nullable_to_non_nullable
as bool?,downloadsCount: freezed == downloadsCount ? _self.downloadsCount : downloadsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $BookTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorModelCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $BookAuthorModelCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookModel].
extension BookModelPatterns on BookModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookModel value)  $default,){
final _that = this;
switch (_that) {
case _BookModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  BookTranslationsModel? translations,  String? format,  String? description,  String? coverUrl,  BookAuthorModel? author,  double? priceCents,  String? currency,  bool? isFree,  bool? hasFile,  bool? hasSample,  int? downloadsCount,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.translations,_that.format,_that.description,_that.coverUrl,_that.author,_that.priceCents,_that.currency,_that.isFree,_that.hasFile,_that.hasSample,_that.downloadsCount,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  BookTranslationsModel? translations,  String? format,  String? description,  String? coverUrl,  BookAuthorModel? author,  double? priceCents,  String? currency,  bool? isFree,  bool? hasFile,  bool? hasSample,  int? downloadsCount,  String? category)  $default,) {final _that = this;
switch (_that) {
case _BookModel():
return $default(_that.id,_that.slug,_that.title,_that.translations,_that.format,_that.description,_that.coverUrl,_that.author,_that.priceCents,_that.currency,_that.isFree,_that.hasFile,_that.hasSample,_that.downloadsCount,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? slug,  String? title,  BookTranslationsModel? translations,  String? format,  String? description,  String? coverUrl,  BookAuthorModel? author,  double? priceCents,  String? currency,  bool? isFree,  bool? hasFile,  bool? hasSample,  int? downloadsCount,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.translations,_that.format,_that.description,_that.coverUrl,_that.author,_that.priceCents,_that.currency,_that.isFree,_that.hasFile,_that.hasSample,_that.downloadsCount,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookModel implements BookModel {
   _BookModel({this.id, this.slug, this.title, this.translations, this.format, this.description, this.coverUrl, this.author, this.priceCents, this.currency, this.isFree, this.hasFile, this.hasSample, this.downloadsCount, this.category});
  factory _BookModel.fromJson(Map<String, dynamic> json) => _$BookModelFromJson(json);

@override final  String? id;
@override final  String? slug;
@override final  String? title;
@override final  BookTranslationsModel? translations;
@override final  String? format;
@override final  String? description;
@override final  String? coverUrl;
@override final  BookAuthorModel? author;
@override final  double? priceCents;
@override final  String? currency;
@override final  bool? isFree;
@override final  bool? hasFile;
@override final  bool? hasSample;
@override final  int? downloadsCount;
@override final  String? category;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookModelCopyWith<_BookModel> get copyWith => __$BookModelCopyWithImpl<_BookModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.format, format) || other.format == format)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.hasFile, hasFile) || other.hasFile == hasFile)&&(identical(other.hasSample, hasSample) || other.hasSample == hasSample)&&(identical(other.downloadsCount, downloadsCount) || other.downloadsCount == downloadsCount)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,translations,format,description,coverUrl,author,priceCents,currency,isFree,hasFile,hasSample,downloadsCount,category);

@override
String toString() {
  return 'BookModel(id: $id, slug: $slug, title: $title, translations: $translations, format: $format, description: $description, coverUrl: $coverUrl, author: $author, priceCents: $priceCents, currency: $currency, isFree: $isFree, hasFile: $hasFile, hasSample: $hasSample, downloadsCount: $downloadsCount, category: $category)';
}


}

/// @nodoc
abstract mixin class _$BookModelCopyWith<$Res> implements $BookModelCopyWith<$Res> {
  factory _$BookModelCopyWith(_BookModel value, $Res Function(_BookModel) _then) = __$BookModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? slug, String? title, BookTranslationsModel? translations, String? format, String? description, String? coverUrl, BookAuthorModel? author, double? priceCents, String? currency, bool? isFree, bool? hasFile, bool? hasSample, int? downloadsCount, String? category
});


@override $BookTranslationsModelCopyWith<$Res>? get translations;@override $BookAuthorModelCopyWith<$Res>? get author;

}
/// @nodoc
class __$BookModelCopyWithImpl<$Res>
    implements _$BookModelCopyWith<$Res> {
  __$BookModelCopyWithImpl(this._self, this._then);

  final _BookModel _self;
  final $Res Function(_BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? translations = freezed,Object? format = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? author = freezed,Object? priceCents = freezed,Object? currency = freezed,Object? isFree = freezed,Object? hasFile = freezed,Object? hasSample = freezed,Object? downloadsCount = freezed,Object? category = freezed,}) {
  return _then(_BookModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as BookTranslationsModel?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as BookAuthorModel?,priceCents: freezed == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,isFree: freezed == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool?,hasFile: freezed == hasFile ? _self.hasFile : hasFile // ignore: cast_nullable_to_non_nullable
as bool?,hasSample: freezed == hasSample ? _self.hasSample : hasSample // ignore: cast_nullable_to_non_nullable
as bool?,downloadsCount: freezed == downloadsCount ? _self.downloadsCount : downloadsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookTranslationsModelCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $BookTranslationsModelCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorModelCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $BookAuthorModelCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// @nodoc
mixin _$BookTranslationsModel {

 String? get title; String? get description; String? get category;
/// Create a copy of BookTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookTranslationsModelCopyWith<BookTranslationsModel> get copyWith => _$BookTranslationsModelCopyWithImpl<BookTranslationsModel>(this as BookTranslationsModel, _$identity);

  /// Serializes this BookTranslationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookTranslationsModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,category);

@override
String toString() {
  return 'BookTranslationsModel(title: $title, description: $description, category: $category)';
}


}

/// @nodoc
abstract mixin class $BookTranslationsModelCopyWith<$Res>  {
  factory $BookTranslationsModelCopyWith(BookTranslationsModel value, $Res Function(BookTranslationsModel) _then) = _$BookTranslationsModelCopyWithImpl;
@useResult
$Res call({
 String? title, String? description, String? category
});




}
/// @nodoc
class _$BookTranslationsModelCopyWithImpl<$Res>
    implements $BookTranslationsModelCopyWith<$Res> {
  _$BookTranslationsModelCopyWithImpl(this._self, this._then);

  final BookTranslationsModel _self;
  final $Res Function(BookTranslationsModel) _then;

/// Create a copy of BookTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookTranslationsModel].
extension BookTranslationsModelPatterns on BookTranslationsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookTranslationsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookTranslationsModel value)  $default,){
final _that = this;
switch (_that) {
case _BookTranslationsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookTranslationsModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookTranslationsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? description,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookTranslationsModel() when $default != null:
return $default(_that.title,_that.description,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? description,  String? category)  $default,) {final _that = this;
switch (_that) {
case _BookTranslationsModel():
return $default(_that.title,_that.description,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? description,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _BookTranslationsModel() when $default != null:
return $default(_that.title,_that.description,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookTranslationsModel implements BookTranslationsModel {
   _BookTranslationsModel({this.title, this.description, this.category});
  factory _BookTranslationsModel.fromJson(Map<String, dynamic> json) => _$BookTranslationsModelFromJson(json);

@override final  String? title;
@override final  String? description;
@override final  String? category;

/// Create a copy of BookTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookTranslationsModelCopyWith<_BookTranslationsModel> get copyWith => __$BookTranslationsModelCopyWithImpl<_BookTranslationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookTranslationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookTranslationsModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,category);

@override
String toString() {
  return 'BookTranslationsModel(title: $title, description: $description, category: $category)';
}


}

/// @nodoc
abstract mixin class _$BookTranslationsModelCopyWith<$Res> implements $BookTranslationsModelCopyWith<$Res> {
  factory _$BookTranslationsModelCopyWith(_BookTranslationsModel value, $Res Function(_BookTranslationsModel) _then) = __$BookTranslationsModelCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description, String? category
});




}
/// @nodoc
class __$BookTranslationsModelCopyWithImpl<$Res>
    implements _$BookTranslationsModelCopyWith<$Res> {
  __$BookTranslationsModelCopyWithImpl(this._self, this._then);

  final _BookTranslationsModel _self;
  final $Res Function(_BookTranslationsModel) _then;

/// Create a copy of BookTranslationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,Object? category = freezed,}) {
  return _then(_BookTranslationsModel(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BookAuthorModel {

 String? get id; String? get name; String? get slug; BookAuthorIntervenantModel? get intervenant;
/// Create a copy of BookAuthorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookAuthorModelCopyWith<BookAuthorModel> get copyWith => _$BookAuthorModelCopyWithImpl<BookAuthorModel>(this as BookAuthorModel, _$identity);

  /// Serializes this BookAuthorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookAuthorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,intervenant);

@override
String toString() {
  return 'BookAuthorModel(id: $id, name: $name, slug: $slug, intervenant: $intervenant)';
}


}

/// @nodoc
abstract mixin class $BookAuthorModelCopyWith<$Res>  {
  factory $BookAuthorModelCopyWith(BookAuthorModel value, $Res Function(BookAuthorModel) _then) = _$BookAuthorModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? slug, BookAuthorIntervenantModel? intervenant
});


$BookAuthorIntervenantModelCopyWith<$Res>? get intervenant;

}
/// @nodoc
class _$BookAuthorModelCopyWithImpl<$Res>
    implements $BookAuthorModelCopyWith<$Res> {
  _$BookAuthorModelCopyWithImpl(this._self, this._then);

  final BookAuthorModel _self;
  final $Res Function(BookAuthorModel) _then;

/// Create a copy of BookAuthorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? intervenant = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as BookAuthorIntervenantModel?,
  ));
}
/// Create a copy of BookAuthorModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorIntervenantModelCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $BookAuthorIntervenantModelCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookAuthorModel].
extension BookAuthorModelPatterns on BookAuthorModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookAuthorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookAuthorModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookAuthorModel value)  $default,){
final _that = this;
switch (_that) {
case _BookAuthorModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookAuthorModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookAuthorModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  BookAuthorIntervenantModel? intervenant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookAuthorModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.intervenant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? slug,  BookAuthorIntervenantModel? intervenant)  $default,) {final _that = this;
switch (_that) {
case _BookAuthorModel():
return $default(_that.id,_that.name,_that.slug,_that.intervenant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? slug,  BookAuthorIntervenantModel? intervenant)?  $default,) {final _that = this;
switch (_that) {
case _BookAuthorModel() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.intervenant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookAuthorModel implements BookAuthorModel {
   _BookAuthorModel({this.id, this.name, this.slug, this.intervenant});
  factory _BookAuthorModel.fromJson(Map<String, dynamic> json) => _$BookAuthorModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? slug;
@override final  BookAuthorIntervenantModel? intervenant;

/// Create a copy of BookAuthorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookAuthorModelCopyWith<_BookAuthorModel> get copyWith => __$BookAuthorModelCopyWithImpl<_BookAuthorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookAuthorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookAuthorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,intervenant);

@override
String toString() {
  return 'BookAuthorModel(id: $id, name: $name, slug: $slug, intervenant: $intervenant)';
}


}

/// @nodoc
abstract mixin class _$BookAuthorModelCopyWith<$Res> implements $BookAuthorModelCopyWith<$Res> {
  factory _$BookAuthorModelCopyWith(_BookAuthorModel value, $Res Function(_BookAuthorModel) _then) = __$BookAuthorModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? slug, BookAuthorIntervenantModel? intervenant
});


@override $BookAuthorIntervenantModelCopyWith<$Res>? get intervenant;

}
/// @nodoc
class __$BookAuthorModelCopyWithImpl<$Res>
    implements _$BookAuthorModelCopyWith<$Res> {
  __$BookAuthorModelCopyWithImpl(this._self, this._then);

  final _BookAuthorModel _self;
  final $Res Function(_BookAuthorModel) _then;

/// Create a copy of BookAuthorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? intervenant = freezed,}) {
  return _then(_BookAuthorModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as BookAuthorIntervenantModel?,
  ));
}

/// Create a copy of BookAuthorModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorIntervenantModelCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $BookAuthorIntervenantModelCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}
}


/// @nodoc
mixin _$BookAuthorIntervenantModel {

 String? get slug; String? get name;
/// Create a copy of BookAuthorIntervenantModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookAuthorIntervenantModelCopyWith<BookAuthorIntervenantModel> get copyWith => _$BookAuthorIntervenantModelCopyWithImpl<BookAuthorIntervenantModel>(this as BookAuthorIntervenantModel, _$identity);

  /// Serializes this BookAuthorIntervenantModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookAuthorIntervenantModel&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,name);

@override
String toString() {
  return 'BookAuthorIntervenantModel(slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class $BookAuthorIntervenantModelCopyWith<$Res>  {
  factory $BookAuthorIntervenantModelCopyWith(BookAuthorIntervenantModel value, $Res Function(BookAuthorIntervenantModel) _then) = _$BookAuthorIntervenantModelCopyWithImpl;
@useResult
$Res call({
 String? slug, String? name
});




}
/// @nodoc
class _$BookAuthorIntervenantModelCopyWithImpl<$Res>
    implements $BookAuthorIntervenantModelCopyWith<$Res> {
  _$BookAuthorIntervenantModelCopyWithImpl(this._self, this._then);

  final BookAuthorIntervenantModel _self;
  final $Res Function(BookAuthorIntervenantModel) _then;

/// Create a copy of BookAuthorIntervenantModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookAuthorIntervenantModel].
extension BookAuthorIntervenantModelPatterns on BookAuthorIntervenantModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookAuthorIntervenantModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookAuthorIntervenantModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookAuthorIntervenantModel value)  $default,){
final _that = this;
switch (_that) {
case _BookAuthorIntervenantModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookAuthorIntervenantModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookAuthorIntervenantModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? slug,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookAuthorIntervenantModel() when $default != null:
return $default(_that.slug,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? slug,  String? name)  $default,) {final _that = this;
switch (_that) {
case _BookAuthorIntervenantModel():
return $default(_that.slug,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? slug,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _BookAuthorIntervenantModel() when $default != null:
return $default(_that.slug,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookAuthorIntervenantModel implements BookAuthorIntervenantModel {
   _BookAuthorIntervenantModel({this.slug, this.name});
  factory _BookAuthorIntervenantModel.fromJson(Map<String, dynamic> json) => _$BookAuthorIntervenantModelFromJson(json);

@override final  String? slug;
@override final  String? name;

/// Create a copy of BookAuthorIntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookAuthorIntervenantModelCopyWith<_BookAuthorIntervenantModel> get copyWith => __$BookAuthorIntervenantModelCopyWithImpl<_BookAuthorIntervenantModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookAuthorIntervenantModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookAuthorIntervenantModel&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,name);

@override
String toString() {
  return 'BookAuthorIntervenantModel(slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class _$BookAuthorIntervenantModelCopyWith<$Res> implements $BookAuthorIntervenantModelCopyWith<$Res> {
  factory _$BookAuthorIntervenantModelCopyWith(_BookAuthorIntervenantModel value, $Res Function(_BookAuthorIntervenantModel) _then) = __$BookAuthorIntervenantModelCopyWithImpl;
@override @useResult
$Res call({
 String? slug, String? name
});




}
/// @nodoc
class __$BookAuthorIntervenantModelCopyWithImpl<$Res>
    implements _$BookAuthorIntervenantModelCopyWith<$Res> {
  __$BookAuthorIntervenantModelCopyWithImpl(this._self, this._then);

  final _BookAuthorIntervenantModel _self;
  final $Res Function(_BookAuthorIntervenantModel) _then;

/// Create a copy of BookAuthorIntervenantModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = freezed,Object? name = freezed,}) {
  return _then(_BookAuthorIntervenantModel(
slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
