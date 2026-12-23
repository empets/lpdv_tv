// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_translation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleTranslation {

 String get id; String get code; String get name; String get language; bool get isDefault;
/// Create a copy of BibleTranslation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleTranslationCopyWith<BibleTranslation> get copyWith => _$BibleTranslationCopyWithImpl<BibleTranslation>(this as BibleTranslation, _$identity);

  /// Serializes this BibleTranslation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleTranslation&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.language, language) || other.language == language)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,language,isDefault);

@override
String toString() {
  return 'BibleTranslation(id: $id, code: $code, name: $name, language: $language, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class $BibleTranslationCopyWith<$Res>  {
  factory $BibleTranslationCopyWith(BibleTranslation value, $Res Function(BibleTranslation) _then) = _$BibleTranslationCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, String language, bool isDefault
});




}
/// @nodoc
class _$BibleTranslationCopyWithImpl<$Res>
    implements $BibleTranslationCopyWith<$Res> {
  _$BibleTranslationCopyWithImpl(this._self, this._then);

  final BibleTranslation _self;
  final $Res Function(BibleTranslation) _then;

/// Create a copy of BibleTranslation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? language = null,Object? isDefault = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BibleTranslation].
extension BibleTranslationPatterns on BibleTranslation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleTranslation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleTranslation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleTranslation value)  $default,){
final _that = this;
switch (_that) {
case _BibleTranslation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleTranslation value)?  $default,){
final _that = this;
switch (_that) {
case _BibleTranslation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String language,  bool isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleTranslation() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.language,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String language,  bool isDefault)  $default,) {final _that = this;
switch (_that) {
case _BibleTranslation():
return $default(_that.id,_that.code,_that.name,_that.language,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name,  String language,  bool isDefault)?  $default,) {final _that = this;
switch (_that) {
case _BibleTranslation() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.language,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleTranslation implements BibleTranslation {
   _BibleTranslation({required this.id, required this.code, required this.name, required this.language, this.isDefault = false});
  factory _BibleTranslation.fromJson(Map<String, dynamic> json) => _$BibleTranslationFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override final  String language;
@override@JsonKey() final  bool isDefault;

/// Create a copy of BibleTranslation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleTranslationCopyWith<_BibleTranslation> get copyWith => __$BibleTranslationCopyWithImpl<_BibleTranslation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleTranslationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleTranslation&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.language, language) || other.language == language)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,language,isDefault);

@override
String toString() {
  return 'BibleTranslation(id: $id, code: $code, name: $name, language: $language, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$BibleTranslationCopyWith<$Res> implements $BibleTranslationCopyWith<$Res> {
  factory _$BibleTranslationCopyWith(_BibleTranslation value, $Res Function(_BibleTranslation) _then) = __$BibleTranslationCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, String language, bool isDefault
});




}
/// @nodoc
class __$BibleTranslationCopyWithImpl<$Res>
    implements _$BibleTranslationCopyWith<$Res> {
  __$BibleTranslationCopyWithImpl(this._self, this._then);

  final _BibleTranslation _self;
  final $Res Function(_BibleTranslation) _then;

/// Create a copy of BibleTranslation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? language = null,Object? isDefault = null,}) {
  return _then(_BibleTranslation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
