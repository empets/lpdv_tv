// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_marks_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerseRefModel {

 String? get book; int? get chapter; int? get verse;
/// Create a copy of VerseRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerseRefModelCopyWith<VerseRefModel> get copyWith => _$VerseRefModelCopyWithImpl<VerseRefModel>(this as VerseRefModel, _$identity);

  /// Serializes this VerseRefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerseRefModel&&(identical(other.book, book) || other.book == book)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,chapter,verse);

@override
String toString() {
  return 'VerseRefModel(book: $book, chapter: $chapter, verse: $verse)';
}


}

/// @nodoc
abstract mixin class $VerseRefModelCopyWith<$Res>  {
  factory $VerseRefModelCopyWith(VerseRefModel value, $Res Function(VerseRefModel) _then) = _$VerseRefModelCopyWithImpl;
@useResult
$Res call({
 String? book, int? chapter, int? verse
});




}
/// @nodoc
class _$VerseRefModelCopyWithImpl<$Res>
    implements $VerseRefModelCopyWith<$Res> {
  _$VerseRefModelCopyWithImpl(this._self, this._then);

  final VerseRefModel _self;
  final $Res Function(VerseRefModel) _then;

/// Create a copy of VerseRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = freezed,Object? chapter = freezed,Object? verse = freezed,}) {
  return _then(_self.copyWith(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,verse: freezed == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [VerseRefModel].
extension VerseRefModelPatterns on VerseRefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerseRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerseRefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerseRefModel value)  $default,){
final _that = this;
switch (_that) {
case _VerseRefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerseRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _VerseRefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? book,  int? chapter,  int? verse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerseRefModel() when $default != null:
return $default(_that.book,_that.chapter,_that.verse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? book,  int? chapter,  int? verse)  $default,) {final _that = this;
switch (_that) {
case _VerseRefModel():
return $default(_that.book,_that.chapter,_that.verse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? book,  int? chapter,  int? verse)?  $default,) {final _that = this;
switch (_that) {
case _VerseRefModel() when $default != null:
return $default(_that.book,_that.chapter,_that.verse);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerseRefModel implements VerseRefModel {
   _VerseRefModel({this.book, this.chapter, this.verse});
  factory _VerseRefModel.fromJson(Map<String, dynamic> json) => _$VerseRefModelFromJson(json);

@override final  String? book;
@override final  int? chapter;
@override final  int? verse;

/// Create a copy of VerseRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerseRefModelCopyWith<_VerseRefModel> get copyWith => __$VerseRefModelCopyWithImpl<_VerseRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerseRefModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerseRefModel&&(identical(other.book, book) || other.book == book)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,chapter,verse);

@override
String toString() {
  return 'VerseRefModel(book: $book, chapter: $chapter, verse: $verse)';
}


}

/// @nodoc
abstract mixin class _$VerseRefModelCopyWith<$Res> implements $VerseRefModelCopyWith<$Res> {
  factory _$VerseRefModelCopyWith(_VerseRefModel value, $Res Function(_VerseRefModel) _then) = __$VerseRefModelCopyWithImpl;
@override @useResult
$Res call({
 String? book, int? chapter, int? verse
});




}
/// @nodoc
class __$VerseRefModelCopyWithImpl<$Res>
    implements _$VerseRefModelCopyWith<$Res> {
  __$VerseRefModelCopyWithImpl(this._self, this._then);

  final _VerseRefModel _self;
  final $Res Function(_VerseRefModel) _then;

/// Create a copy of VerseRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = freezed,Object? chapter = freezed,Object? verse = freezed,}) {
  return _then(_VerseRefModel(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,verse: freezed == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$BibleMarksModel {

 List<VerseRefModel>? get bookmarks;
/// Create a copy of BibleMarksModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleMarksModelCopyWith<BibleMarksModel> get copyWith => _$BibleMarksModelCopyWithImpl<BibleMarksModel>(this as BibleMarksModel, _$identity);

  /// Serializes this BibleMarksModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleMarksModel&&const DeepCollectionEquality().equals(other.bookmarks, bookmarks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bookmarks));

@override
String toString() {
  return 'BibleMarksModel(bookmarks: $bookmarks)';
}


}

/// @nodoc
abstract mixin class $BibleMarksModelCopyWith<$Res>  {
  factory $BibleMarksModelCopyWith(BibleMarksModel value, $Res Function(BibleMarksModel) _then) = _$BibleMarksModelCopyWithImpl;
@useResult
$Res call({
 List<VerseRefModel>? bookmarks
});




}
/// @nodoc
class _$BibleMarksModelCopyWithImpl<$Res>
    implements $BibleMarksModelCopyWith<$Res> {
  _$BibleMarksModelCopyWithImpl(this._self, this._then);

  final BibleMarksModel _self;
  final $Res Function(BibleMarksModel) _then;

/// Create a copy of BibleMarksModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookmarks = freezed,}) {
  return _then(_self.copyWith(
bookmarks: freezed == bookmarks ? _self.bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<VerseRefModel>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleMarksModel].
extension BibleMarksModelPatterns on BibleMarksModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleMarksModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleMarksModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleMarksModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleMarksModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleMarksModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleMarksModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VerseRefModel>? bookmarks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleMarksModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VerseRefModel>? bookmarks)  $default,) {final _that = this;
switch (_that) {
case _BibleMarksModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VerseRefModel>? bookmarks)?  $default,) {final _that = this;
switch (_that) {
case _BibleMarksModel() when $default != null:
return $default(_that.bookmarks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleMarksModel implements BibleMarksModel {
   _BibleMarksModel({final  List<VerseRefModel>? bookmarks}): _bookmarks = bookmarks;
  factory _BibleMarksModel.fromJson(Map<String, dynamic> json) => _$BibleMarksModelFromJson(json);

 final  List<VerseRefModel>? _bookmarks;
@override List<VerseRefModel>? get bookmarks {
  final value = _bookmarks;
  if (value == null) return null;
  if (_bookmarks is EqualUnmodifiableListView) return _bookmarks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BibleMarksModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleMarksModelCopyWith<_BibleMarksModel> get copyWith => __$BibleMarksModelCopyWithImpl<_BibleMarksModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleMarksModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleMarksModel&&const DeepCollectionEquality().equals(other._bookmarks, _bookmarks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookmarks));

@override
String toString() {
  return 'BibleMarksModel(bookmarks: $bookmarks)';
}


}

/// @nodoc
abstract mixin class _$BibleMarksModelCopyWith<$Res> implements $BibleMarksModelCopyWith<$Res> {
  factory _$BibleMarksModelCopyWith(_BibleMarksModel value, $Res Function(_BibleMarksModel) _then) = __$BibleMarksModelCopyWithImpl;
@override @useResult
$Res call({
 List<VerseRefModel>? bookmarks
});




}
/// @nodoc
class __$BibleMarksModelCopyWithImpl<$Res>
    implements _$BibleMarksModelCopyWith<$Res> {
  __$BibleMarksModelCopyWithImpl(this._self, this._then);

  final _BibleMarksModel _self;
  final $Res Function(_BibleMarksModel) _then;

/// Create a copy of BibleMarksModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookmarks = freezed,}) {
  return _then(_BibleMarksModel(
bookmarks: freezed == bookmarks ? _self._bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<VerseRefModel>?,
  ));
}


}


/// @nodoc
mixin _$BibleSearchResponseModel {

 List<BibleVerseModel>? get data; BibleSearchMetaModel? get meta;
/// Create a copy of BibleSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleSearchResponseModelCopyWith<BibleSearchResponseModel> get copyWith => _$BibleSearchResponseModelCopyWithImpl<BibleSearchResponseModel>(this as BibleSearchResponseModel, _$identity);

  /// Serializes this BibleSearchResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleSearchResponseModel&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),meta);

@override
String toString() {
  return 'BibleSearchResponseModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $BibleSearchResponseModelCopyWith<$Res>  {
  factory $BibleSearchResponseModelCopyWith(BibleSearchResponseModel value, $Res Function(BibleSearchResponseModel) _then) = _$BibleSearchResponseModelCopyWithImpl;
@useResult
$Res call({
 List<BibleVerseModel>? data, BibleSearchMetaModel? meta
});


$BibleSearchMetaModelCopyWith<$Res>? get meta;

}
/// @nodoc
class _$BibleSearchResponseModelCopyWithImpl<$Res>
    implements $BibleSearchResponseModelCopyWith<$Res> {
  _$BibleSearchResponseModelCopyWithImpl(this._self, this._then);

  final BibleSearchResponseModel _self;
  final $Res Function(BibleSearchResponseModel) _then;

/// Create a copy of BibleSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? meta = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<BibleVerseModel>?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as BibleSearchMetaModel?,
  ));
}
/// Create a copy of BibleSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleSearchMetaModelCopyWith<$Res>? get meta {
    if (_self.meta == null) {
    return null;
  }

  return $BibleSearchMetaModelCopyWith<$Res>(_self.meta!, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [BibleSearchResponseModel].
extension BibleSearchResponseModelPatterns on BibleSearchResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleSearchResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleSearchResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleSearchResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleSearchResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleSearchResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleSearchResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BibleVerseModel>? data,  BibleSearchMetaModel? meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleSearchResponseModel() when $default != null:
return $default(_that.data,_that.meta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BibleVerseModel>? data,  BibleSearchMetaModel? meta)  $default,) {final _that = this;
switch (_that) {
case _BibleSearchResponseModel():
return $default(_that.data,_that.meta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BibleVerseModel>? data,  BibleSearchMetaModel? meta)?  $default,) {final _that = this;
switch (_that) {
case _BibleSearchResponseModel() when $default != null:
return $default(_that.data,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleSearchResponseModel implements BibleSearchResponseModel {
   _BibleSearchResponseModel({final  List<BibleVerseModel>? data, this.meta}): _data = data;
  factory _BibleSearchResponseModel.fromJson(Map<String, dynamic> json) => _$BibleSearchResponseModelFromJson(json);

 final  List<BibleVerseModel>? _data;
@override List<BibleVerseModel>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  BibleSearchMetaModel? meta;

/// Create a copy of BibleSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleSearchResponseModelCopyWith<_BibleSearchResponseModel> get copyWith => __$BibleSearchResponseModelCopyWithImpl<_BibleSearchResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleSearchResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleSearchResponseModel&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),meta);

@override
String toString() {
  return 'BibleSearchResponseModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$BibleSearchResponseModelCopyWith<$Res> implements $BibleSearchResponseModelCopyWith<$Res> {
  factory _$BibleSearchResponseModelCopyWith(_BibleSearchResponseModel value, $Res Function(_BibleSearchResponseModel) _then) = __$BibleSearchResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<BibleVerseModel>? data, BibleSearchMetaModel? meta
});


@override $BibleSearchMetaModelCopyWith<$Res>? get meta;

}
/// @nodoc
class __$BibleSearchResponseModelCopyWithImpl<$Res>
    implements _$BibleSearchResponseModelCopyWith<$Res> {
  __$BibleSearchResponseModelCopyWithImpl(this._self, this._then);

  final _BibleSearchResponseModel _self;
  final $Res Function(_BibleSearchResponseModel) _then;

/// Create a copy of BibleSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? meta = freezed,}) {
  return _then(_BibleSearchResponseModel(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<BibleVerseModel>?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as BibleSearchMetaModel?,
  ));
}

/// Create a copy of BibleSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleSearchMetaModelCopyWith<$Res>? get meta {
    if (_self.meta == null) {
    return null;
  }

  return $BibleSearchMetaModelCopyWith<$Res>(_self.meta!, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$BibleSearchMetaModel {

 int? get total; String? get query; String? get translation;
/// Create a copy of BibleSearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleSearchMetaModelCopyWith<BibleSearchMetaModel> get copyWith => _$BibleSearchMetaModelCopyWithImpl<BibleSearchMetaModel>(this as BibleSearchMetaModel, _$identity);

  /// Serializes this BibleSearchMetaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleSearchMetaModel&&(identical(other.total, total) || other.total == total)&&(identical(other.query, query) || other.query == query)&&(identical(other.translation, translation) || other.translation == translation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,query,translation);

@override
String toString() {
  return 'BibleSearchMetaModel(total: $total, query: $query, translation: $translation)';
}


}

/// @nodoc
abstract mixin class $BibleSearchMetaModelCopyWith<$Res>  {
  factory $BibleSearchMetaModelCopyWith(BibleSearchMetaModel value, $Res Function(BibleSearchMetaModel) _then) = _$BibleSearchMetaModelCopyWithImpl;
@useResult
$Res call({
 int? total, String? query, String? translation
});




}
/// @nodoc
class _$BibleSearchMetaModelCopyWithImpl<$Res>
    implements $BibleSearchMetaModelCopyWith<$Res> {
  _$BibleSearchMetaModelCopyWithImpl(this._self, this._then);

  final BibleSearchMetaModel _self;
  final $Res Function(BibleSearchMetaModel) _then;

/// Create a copy of BibleSearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? query = freezed,Object? translation = freezed,}) {
  return _then(_self.copyWith(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleSearchMetaModel].
extension BibleSearchMetaModelPatterns on BibleSearchMetaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleSearchMetaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleSearchMetaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleSearchMetaModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleSearchMetaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleSearchMetaModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleSearchMetaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? total,  String? query,  String? translation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleSearchMetaModel() when $default != null:
return $default(_that.total,_that.query,_that.translation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? total,  String? query,  String? translation)  $default,) {final _that = this;
switch (_that) {
case _BibleSearchMetaModel():
return $default(_that.total,_that.query,_that.translation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? total,  String? query,  String? translation)?  $default,) {final _that = this;
switch (_that) {
case _BibleSearchMetaModel() when $default != null:
return $default(_that.total,_that.query,_that.translation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleSearchMetaModel implements BibleSearchMetaModel {
   _BibleSearchMetaModel({this.total, this.query, this.translation});
  factory _BibleSearchMetaModel.fromJson(Map<String, dynamic> json) => _$BibleSearchMetaModelFromJson(json);

@override final  int? total;
@override final  String? query;
@override final  String? translation;

/// Create a copy of BibleSearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleSearchMetaModelCopyWith<_BibleSearchMetaModel> get copyWith => __$BibleSearchMetaModelCopyWithImpl<_BibleSearchMetaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleSearchMetaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleSearchMetaModel&&(identical(other.total, total) || other.total == total)&&(identical(other.query, query) || other.query == query)&&(identical(other.translation, translation) || other.translation == translation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,query,translation);

@override
String toString() {
  return 'BibleSearchMetaModel(total: $total, query: $query, translation: $translation)';
}


}

/// @nodoc
abstract mixin class _$BibleSearchMetaModelCopyWith<$Res> implements $BibleSearchMetaModelCopyWith<$Res> {
  factory _$BibleSearchMetaModelCopyWith(_BibleSearchMetaModel value, $Res Function(_BibleSearchMetaModel) _then) = __$BibleSearchMetaModelCopyWithImpl;
@override @useResult
$Res call({
 int? total, String? query, String? translation
});




}
/// @nodoc
class __$BibleSearchMetaModelCopyWithImpl<$Res>
    implements _$BibleSearchMetaModelCopyWith<$Res> {
  __$BibleSearchMetaModelCopyWithImpl(this._self, this._then);

  final _BibleSearchMetaModel _self;
  final $Res Function(_BibleSearchMetaModel) _then;

/// Create a copy of BibleSearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? query = freezed,Object? translation = freezed,}) {
  return _then(_BibleSearchMetaModel(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
