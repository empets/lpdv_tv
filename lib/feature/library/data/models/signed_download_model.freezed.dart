// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signed_download_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignedDownloadModel {

 String? get url; num? get expiresIn;
/// Create a copy of SignedDownloadModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignedDownloadModelCopyWith<SignedDownloadModel> get copyWith => _$SignedDownloadModelCopyWithImpl<SignedDownloadModel>(this as SignedDownloadModel, _$identity);

  /// Serializes this SignedDownloadModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedDownloadModel&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,expiresIn);

@override
String toString() {
  return 'SignedDownloadModel(url: $url, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class $SignedDownloadModelCopyWith<$Res>  {
  factory $SignedDownloadModelCopyWith(SignedDownloadModel value, $Res Function(SignedDownloadModel) _then) = _$SignedDownloadModelCopyWithImpl;
@useResult
$Res call({
 String? url, num? expiresIn
});




}
/// @nodoc
class _$SignedDownloadModelCopyWithImpl<$Res>
    implements $SignedDownloadModelCopyWith<$Res> {
  _$SignedDownloadModelCopyWithImpl(this._self, this._then);

  final SignedDownloadModel _self;
  final $Res Function(SignedDownloadModel) _then;

/// Create a copy of SignedDownloadModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = freezed,Object? expiresIn = freezed,}) {
  return _then(_self.copyWith(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignedDownloadModel].
extension SignedDownloadModelPatterns on SignedDownloadModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignedDownloadModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignedDownloadModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignedDownloadModel value)  $default,){
final _that = this;
switch (_that) {
case _SignedDownloadModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignedDownloadModel value)?  $default,){
final _that = this;
switch (_that) {
case _SignedDownloadModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? url,  num? expiresIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignedDownloadModel() when $default != null:
return $default(_that.url,_that.expiresIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? url,  num? expiresIn)  $default,) {final _that = this;
switch (_that) {
case _SignedDownloadModel():
return $default(_that.url,_that.expiresIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? url,  num? expiresIn)?  $default,) {final _that = this;
switch (_that) {
case _SignedDownloadModel() when $default != null:
return $default(_that.url,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignedDownloadModel implements SignedDownloadModel {
   _SignedDownloadModel({this.url, this.expiresIn});
  factory _SignedDownloadModel.fromJson(Map<String, dynamic> json) => _$SignedDownloadModelFromJson(json);

@override final  String? url;
@override final  num? expiresIn;

/// Create a copy of SignedDownloadModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignedDownloadModelCopyWith<_SignedDownloadModel> get copyWith => __$SignedDownloadModelCopyWithImpl<_SignedDownloadModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignedDownloadModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedDownloadModel&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,expiresIn);

@override
String toString() {
  return 'SignedDownloadModel(url: $url, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$SignedDownloadModelCopyWith<$Res> implements $SignedDownloadModelCopyWith<$Res> {
  factory _$SignedDownloadModelCopyWith(_SignedDownloadModel value, $Res Function(_SignedDownloadModel) _then) = __$SignedDownloadModelCopyWithImpl;
@override @useResult
$Res call({
 String? url, num? expiresIn
});




}
/// @nodoc
class __$SignedDownloadModelCopyWithImpl<$Res>
    implements _$SignedDownloadModelCopyWith<$Res> {
  __$SignedDownloadModelCopyWithImpl(this._self, this._then);

  final _SignedDownloadModel _self;
  final $Res Function(_SignedDownloadModel) _then;

/// Create a copy of SignedDownloadModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = freezed,Object? expiresIn = freezed,}) {
  return _then(_SignedDownloadModel(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}

// dart format on
