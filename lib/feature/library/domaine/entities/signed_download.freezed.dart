// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signed_download.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignedDownload {

 String get url; int get expiresIn;
/// Create a copy of SignedDownload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignedDownloadCopyWith<SignedDownload> get copyWith => _$SignedDownloadCopyWithImpl<SignedDownload>(this as SignedDownload, _$identity);

  /// Serializes this SignedDownload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedDownload&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,expiresIn);

@override
String toString() {
  return 'SignedDownload(url: $url, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class $SignedDownloadCopyWith<$Res>  {
  factory $SignedDownloadCopyWith(SignedDownload value, $Res Function(SignedDownload) _then) = _$SignedDownloadCopyWithImpl;
@useResult
$Res call({
 String url, int expiresIn
});




}
/// @nodoc
class _$SignedDownloadCopyWithImpl<$Res>
    implements $SignedDownloadCopyWith<$Res> {
  _$SignedDownloadCopyWithImpl(this._self, this._then);

  final SignedDownload _self;
  final $Res Function(SignedDownload) _then;

/// Create a copy of SignedDownload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? expiresIn = null,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SignedDownload].
extension SignedDownloadPatterns on SignedDownload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignedDownload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignedDownload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignedDownload value)  $default,){
final _that = this;
switch (_that) {
case _SignedDownload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignedDownload value)?  $default,){
final _that = this;
switch (_that) {
case _SignedDownload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  int expiresIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignedDownload() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  int expiresIn)  $default,) {final _that = this;
switch (_that) {
case _SignedDownload():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  int expiresIn)?  $default,) {final _that = this;
switch (_that) {
case _SignedDownload() when $default != null:
return $default(_that.url,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignedDownload implements SignedDownload {
   _SignedDownload({required this.url, required this.expiresIn});
  factory _SignedDownload.fromJson(Map<String, dynamic> json) => _$SignedDownloadFromJson(json);

@override final  String url;
@override final  int expiresIn;

/// Create a copy of SignedDownload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignedDownloadCopyWith<_SignedDownload> get copyWith => __$SignedDownloadCopyWithImpl<_SignedDownload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignedDownloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedDownload&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,expiresIn);

@override
String toString() {
  return 'SignedDownload(url: $url, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$SignedDownloadCopyWith<$Res> implements $SignedDownloadCopyWith<$Res> {
  factory _$SignedDownloadCopyWith(_SignedDownload value, $Res Function(_SignedDownload) _then) = __$SignedDownloadCopyWithImpl;
@override @useResult
$Res call({
 String url, int expiresIn
});




}
/// @nodoc
class __$SignedDownloadCopyWithImpl<$Res>
    implements _$SignedDownloadCopyWith<$Res> {
  __$SignedDownloadCopyWithImpl(this._self, this._then);

  final _SignedDownload _self;
  final $Res Function(_SignedDownload) _then;

/// Create a copy of SignedDownload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? expiresIn = null,}) {
  return _then(_SignedDownload(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
