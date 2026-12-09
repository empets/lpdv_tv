// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RequestAuthRegister {

 String get name; String get email; String get password; String get phone; String get birthDate; String get city; String get country; String get churchId; String get conversionDate;
/// Create a copy of RequestAuthRegister
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestAuthRegisterCopyWith<RequestAuthRegister> get copyWith => _$RequestAuthRegisterCopyWithImpl<RequestAuthRegister>(this as RequestAuthRegister, _$identity);

  /// Serializes this RequestAuthRegister to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestAuthRegister&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.conversionDate, conversionDate) || other.conversionDate == conversionDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,password,phone,birthDate,city,country,churchId,conversionDate);

@override
String toString() {
  return 'RequestAuthRegister(name: $name, email: $email, password: $password, phone: $phone, birthDate: $birthDate, city: $city, country: $country, churchId: $churchId, conversionDate: $conversionDate)';
}


}

/// @nodoc
abstract mixin class $RequestAuthRegisterCopyWith<$Res>  {
  factory $RequestAuthRegisterCopyWith(RequestAuthRegister value, $Res Function(RequestAuthRegister) _then) = _$RequestAuthRegisterCopyWithImpl;
@useResult
$Res call({
 String name, String email, String password, String phone, String birthDate, String city, String country, String churchId, String conversionDate
});




}
/// @nodoc
class _$RequestAuthRegisterCopyWithImpl<$Res>
    implements $RequestAuthRegisterCopyWith<$Res> {
  _$RequestAuthRegisterCopyWithImpl(this._self, this._then);

  final RequestAuthRegister _self;
  final $Res Function(RequestAuthRegister) _then;

/// Create a copy of RequestAuthRegister
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? password = null,Object? phone = null,Object? birthDate = null,Object? city = null,Object? country = null,Object? churchId = null,Object? conversionDate = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String,conversionDate: null == conversionDate ? _self.conversionDate : conversionDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RequestAuthRegister].
extension RequestAuthRegisterPatterns on RequestAuthRegister {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestAuthRegister value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestAuthRegister() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestAuthRegister value)  $default,){
final _that = this;
switch (_that) {
case _RequestAuthRegister():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestAuthRegister value)?  $default,){
final _that = this;
switch (_that) {
case _RequestAuthRegister() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  String password,  String phone,  String birthDate,  String city,  String country,  String churchId,  String conversionDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestAuthRegister() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.phone,_that.birthDate,_that.city,_that.country,_that.churchId,_that.conversionDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  String password,  String phone,  String birthDate,  String city,  String country,  String churchId,  String conversionDate)  $default,) {final _that = this;
switch (_that) {
case _RequestAuthRegister():
return $default(_that.name,_that.email,_that.password,_that.phone,_that.birthDate,_that.city,_that.country,_that.churchId,_that.conversionDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  String password,  String phone,  String birthDate,  String city,  String country,  String churchId,  String conversionDate)?  $default,) {final _that = this;
switch (_that) {
case _RequestAuthRegister() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.phone,_that.birthDate,_that.city,_that.country,_that.churchId,_that.conversionDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestAuthRegister implements RequestAuthRegister {
   _RequestAuthRegister({required this.name, required this.email, required this.password, this.phone = "", this.birthDate = "", this.city = "", this.country = "", this.churchId = "00000000-0000-0000-0000-000000000000", this.conversionDate = ""});
  factory _RequestAuthRegister.fromJson(Map<String, dynamic> json) => _$RequestAuthRegisterFromJson(json);

@override final  String name;
@override final  String email;
@override final  String password;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String birthDate;
@override@JsonKey() final  String city;
@override@JsonKey() final  String country;
@override@JsonKey() final  String churchId;
@override@JsonKey() final  String conversionDate;

/// Create a copy of RequestAuthRegister
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestAuthRegisterCopyWith<_RequestAuthRegister> get copyWith => __$RequestAuthRegisterCopyWithImpl<_RequestAuthRegister>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestAuthRegisterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestAuthRegister&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.conversionDate, conversionDate) || other.conversionDate == conversionDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,password,phone,birthDate,city,country,churchId,conversionDate);

@override
String toString() {
  return 'RequestAuthRegister(name: $name, email: $email, password: $password, phone: $phone, birthDate: $birthDate, city: $city, country: $country, churchId: $churchId, conversionDate: $conversionDate)';
}


}

/// @nodoc
abstract mixin class _$RequestAuthRegisterCopyWith<$Res> implements $RequestAuthRegisterCopyWith<$Res> {
  factory _$RequestAuthRegisterCopyWith(_RequestAuthRegister value, $Res Function(_RequestAuthRegister) _then) = __$RequestAuthRegisterCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String password, String phone, String birthDate, String city, String country, String churchId, String conversionDate
});




}
/// @nodoc
class __$RequestAuthRegisterCopyWithImpl<$Res>
    implements _$RequestAuthRegisterCopyWith<$Res> {
  __$RequestAuthRegisterCopyWithImpl(this._self, this._then);

  final _RequestAuthRegister _self;
  final $Res Function(_RequestAuthRegister) _then;

/// Create a copy of RequestAuthRegister
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? password = null,Object? phone = null,Object? birthDate = null,Object? city = null,Object? country = null,Object? churchId = null,Object? conversionDate = null,}) {
  return _then(_RequestAuthRegister(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String,conversionDate: null == conversionDate ? _self.conversionDate : conversionDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RequestAuthLogin {

 String get email; String get password;
/// Create a copy of RequestAuthLogin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestAuthLoginCopyWith<RequestAuthLogin> get copyWith => _$RequestAuthLoginCopyWithImpl<RequestAuthLogin>(this as RequestAuthLogin, _$identity);

  /// Serializes this RequestAuthLogin to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestAuthLogin&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'RequestAuthLogin(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $RequestAuthLoginCopyWith<$Res>  {
  factory $RequestAuthLoginCopyWith(RequestAuthLogin value, $Res Function(RequestAuthLogin) _then) = _$RequestAuthLoginCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class _$RequestAuthLoginCopyWithImpl<$Res>
    implements $RequestAuthLoginCopyWith<$Res> {
  _$RequestAuthLoginCopyWithImpl(this._self, this._then);

  final RequestAuthLogin _self;
  final $Res Function(RequestAuthLogin) _then;

/// Create a copy of RequestAuthLogin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? password = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RequestAuthLogin].
extension RequestAuthLoginPatterns on RequestAuthLogin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestAuthLogin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestAuthLogin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestAuthLogin value)  $default,){
final _that = this;
switch (_that) {
case _RequestAuthLogin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestAuthLogin value)?  $default,){
final _that = this;
switch (_that) {
case _RequestAuthLogin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String password)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestAuthLogin() when $default != null:
return $default(_that.email,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String password)  $default,) {final _that = this;
switch (_that) {
case _RequestAuthLogin():
return $default(_that.email,_that.password);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String password)?  $default,) {final _that = this;
switch (_that) {
case _RequestAuthLogin() when $default != null:
return $default(_that.email,_that.password);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestAuthLogin implements RequestAuthLogin {
   _RequestAuthLogin({required this.email, required this.password});
  factory _RequestAuthLogin.fromJson(Map<String, dynamic> json) => _$RequestAuthLoginFromJson(json);

@override final  String email;
@override final  String password;

/// Create a copy of RequestAuthLogin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestAuthLoginCopyWith<_RequestAuthLogin> get copyWith => __$RequestAuthLoginCopyWithImpl<_RequestAuthLogin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestAuthLoginToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestAuthLogin&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'RequestAuthLogin(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class _$RequestAuthLoginCopyWith<$Res> implements $RequestAuthLoginCopyWith<$Res> {
  factory _$RequestAuthLoginCopyWith(_RequestAuthLogin value, $Res Function(_RequestAuthLogin) _then) = __$RequestAuthLoginCopyWithImpl;
@override @useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class __$RequestAuthLoginCopyWithImpl<$Res>
    implements _$RequestAuthLoginCopyWith<$Res> {
  __$RequestAuthLoginCopyWithImpl(this._self, this._then);

  final _RequestAuthLogin _self;
  final $Res Function(_RequestAuthLogin) _then;

/// Create a copy of RequestAuthLogin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(_RequestAuthLogin(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
