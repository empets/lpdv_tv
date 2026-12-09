// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegisterState {

 TextFormz get name; EmailFormz get email; PasswordTextFormz get password; ContactFormz get phone; TextFormz get birthDate; TextFormz get city; TextFormz get country; TextFormz get churchId; TextFormz get conversionDate; AuthRegisterRespons? get authRegisterRespons; FormzSubmissionStatus get status; String get errorMessage; bool get isValide;
/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterStateCopyWith<RegisterState> get copyWith => _$RegisterStateCopyWithImpl<RegisterState>(this as RegisterState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterState&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.conversionDate, conversionDate) || other.conversionDate == conversionDate)&&(identical(other.authRegisterRespons, authRegisterRespons) || other.authRegisterRespons == authRegisterRespons)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isValide, isValide) || other.isValide == isValide));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,password,phone,birthDate,city,country,churchId,conversionDate,authRegisterRespons,status,errorMessage,isValide);

@override
String toString() {
  return 'RegisterState(name: $name, email: $email, password: $password, phone: $phone, birthDate: $birthDate, city: $city, country: $country, churchId: $churchId, conversionDate: $conversionDate, authRegisterRespons: $authRegisterRespons, status: $status, errorMessage: $errorMessage, isValide: $isValide)';
}


}

/// @nodoc
abstract mixin class $RegisterStateCopyWith<$Res>  {
  factory $RegisterStateCopyWith(RegisterState value, $Res Function(RegisterState) _then) = _$RegisterStateCopyWithImpl;
@useResult
$Res call({
 TextFormz name, EmailFormz email, PasswordTextFormz password, ContactFormz phone, TextFormz birthDate, TextFormz city, TextFormz country, TextFormz churchId, TextFormz conversionDate, AuthRegisterRespons? authRegisterRespons, FormzSubmissionStatus status, String errorMessage, bool isValide
});


$AuthRegisterResponsCopyWith<$Res>? get authRegisterRespons;

}
/// @nodoc
class _$RegisterStateCopyWithImpl<$Res>
    implements $RegisterStateCopyWith<$Res> {
  _$RegisterStateCopyWithImpl(this._self, this._then);

  final RegisterState _self;
  final $Res Function(RegisterState) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? password = null,Object? phone = null,Object? birthDate = null,Object? city = null,Object? country = null,Object? churchId = null,Object? conversionDate = null,Object? authRegisterRespons = freezed,Object? status = null,Object? errorMessage = null,Object? isValide = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as TextFormz,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailFormz,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as PasswordTextFormz,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as ContactFormz,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as TextFormz,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as TextFormz,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as TextFormz,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as TextFormz,conversionDate: null == conversionDate ? _self.conversionDate : conversionDate // ignore: cast_nullable_to_non_nullable
as TextFormz,authRegisterRespons: freezed == authRegisterRespons ? _self.authRegisterRespons : authRegisterRespons // ignore: cast_nullable_to_non_nullable
as AuthRegisterRespons?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FormzSubmissionStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,isValide: null == isValide ? _self.isValide : isValide // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthRegisterResponsCopyWith<$Res>? get authRegisterRespons {
    if (_self.authRegisterRespons == null) {
    return null;
  }

  return $AuthRegisterResponsCopyWith<$Res>(_self.authRegisterRespons!, (value) {
    return _then(_self.copyWith(authRegisterRespons: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegisterState].
extension RegisterStatePatterns on RegisterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterState value)  $default,){
final _that = this;
switch (_that) {
case _RegisterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterState value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextFormz name,  EmailFormz email,  PasswordTextFormz password,  ContactFormz phone,  TextFormz birthDate,  TextFormz city,  TextFormz country,  TextFormz churchId,  TextFormz conversionDate,  AuthRegisterRespons? authRegisterRespons,  FormzSubmissionStatus status,  String errorMessage,  bool isValide)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.phone,_that.birthDate,_that.city,_that.country,_that.churchId,_that.conversionDate,_that.authRegisterRespons,_that.status,_that.errorMessage,_that.isValide);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextFormz name,  EmailFormz email,  PasswordTextFormz password,  ContactFormz phone,  TextFormz birthDate,  TextFormz city,  TextFormz country,  TextFormz churchId,  TextFormz conversionDate,  AuthRegisterRespons? authRegisterRespons,  FormzSubmissionStatus status,  String errorMessage,  bool isValide)  $default,) {final _that = this;
switch (_that) {
case _RegisterState():
return $default(_that.name,_that.email,_that.password,_that.phone,_that.birthDate,_that.city,_that.country,_that.churchId,_that.conversionDate,_that.authRegisterRespons,_that.status,_that.errorMessage,_that.isValide);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextFormz name,  EmailFormz email,  PasswordTextFormz password,  ContactFormz phone,  TextFormz birthDate,  TextFormz city,  TextFormz country,  TextFormz churchId,  TextFormz conversionDate,  AuthRegisterRespons? authRegisterRespons,  FormzSubmissionStatus status,  String errorMessage,  bool isValide)?  $default,) {final _that = this;
switch (_that) {
case _RegisterState() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.phone,_that.birthDate,_that.city,_that.country,_that.churchId,_that.conversionDate,_that.authRegisterRespons,_that.status,_that.errorMessage,_that.isValide);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterState implements RegisterState {
   _RegisterState({required this.name, required this.email, required this.password, required this.phone, required this.birthDate, required this.city, required this.country, required this.churchId, required this.conversionDate, this.authRegisterRespons, required this.status, required this.errorMessage, required this.isValide});
  

@override final  TextFormz name;
@override final  EmailFormz email;
@override final  PasswordTextFormz password;
@override final  ContactFormz phone;
@override final  TextFormz birthDate;
@override final  TextFormz city;
@override final  TextFormz country;
@override final  TextFormz churchId;
@override final  TextFormz conversionDate;
@override final  AuthRegisterRespons? authRegisterRespons;
@override final  FormzSubmissionStatus status;
@override final  String errorMessage;
@override final  bool isValide;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterStateCopyWith<_RegisterState> get copyWith => __$RegisterStateCopyWithImpl<_RegisterState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterState&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.conversionDate, conversionDate) || other.conversionDate == conversionDate)&&(identical(other.authRegisterRespons, authRegisterRespons) || other.authRegisterRespons == authRegisterRespons)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isValide, isValide) || other.isValide == isValide));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,password,phone,birthDate,city,country,churchId,conversionDate,authRegisterRespons,status,errorMessage,isValide);

@override
String toString() {
  return 'RegisterState(name: $name, email: $email, password: $password, phone: $phone, birthDate: $birthDate, city: $city, country: $country, churchId: $churchId, conversionDate: $conversionDate, authRegisterRespons: $authRegisterRespons, status: $status, errorMessage: $errorMessage, isValide: $isValide)';
}


}

/// @nodoc
abstract mixin class _$RegisterStateCopyWith<$Res> implements $RegisterStateCopyWith<$Res> {
  factory _$RegisterStateCopyWith(_RegisterState value, $Res Function(_RegisterState) _then) = __$RegisterStateCopyWithImpl;
@override @useResult
$Res call({
 TextFormz name, EmailFormz email, PasswordTextFormz password, ContactFormz phone, TextFormz birthDate, TextFormz city, TextFormz country, TextFormz churchId, TextFormz conversionDate, AuthRegisterRespons? authRegisterRespons, FormzSubmissionStatus status, String errorMessage, bool isValide
});


@override $AuthRegisterResponsCopyWith<$Res>? get authRegisterRespons;

}
/// @nodoc
class __$RegisterStateCopyWithImpl<$Res>
    implements _$RegisterStateCopyWith<$Res> {
  __$RegisterStateCopyWithImpl(this._self, this._then);

  final _RegisterState _self;
  final $Res Function(_RegisterState) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? password = null,Object? phone = null,Object? birthDate = null,Object? city = null,Object? country = null,Object? churchId = null,Object? conversionDate = null,Object? authRegisterRespons = freezed,Object? status = null,Object? errorMessage = null,Object? isValide = null,}) {
  return _then(_RegisterState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as TextFormz,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailFormz,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as PasswordTextFormz,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as ContactFormz,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as TextFormz,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as TextFormz,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as TextFormz,churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as TextFormz,conversionDate: null == conversionDate ? _self.conversionDate : conversionDate // ignore: cast_nullable_to_non_nullable
as TextFormz,authRegisterRespons: freezed == authRegisterRespons ? _self.authRegisterRespons : authRegisterRespons // ignore: cast_nullable_to_non_nullable
as AuthRegisterRespons?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FormzSubmissionStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,isValide: null == isValide ? _self.isValide : isValide // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthRegisterResponsCopyWith<$Res>? get authRegisterRespons {
    if (_self.authRegisterRespons == null) {
    return null;
  }

  return $AuthRegisterResponsCopyWith<$Res>(_self.authRegisterRespons!, (value) {
    return _then(_self.copyWith(authRegisterRespons: value));
  });
}
}

/// @nodoc
mixin _$LoginState {

 EmailFormz get email; PasswordTextFormz get password; AuthLoginRespons? get authLoginRespons; FormzSubmissionStatus get status; String get errorMessage; bool get isValide;
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginStateCopyWith<LoginState> get copyWith => _$LoginStateCopyWithImpl<LoginState>(this as LoginState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.authLoginRespons, authLoginRespons) || other.authLoginRespons == authLoginRespons)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isValide, isValide) || other.isValide == isValide));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,authLoginRespons,status,errorMessage,isValide);

@override
String toString() {
  return 'LoginState(email: $email, password: $password, authLoginRespons: $authLoginRespons, status: $status, errorMessage: $errorMessage, isValide: $isValide)';
}


}

/// @nodoc
abstract mixin class $LoginStateCopyWith<$Res>  {
  factory $LoginStateCopyWith(LoginState value, $Res Function(LoginState) _then) = _$LoginStateCopyWithImpl;
@useResult
$Res call({
 EmailFormz email, PasswordTextFormz password, AuthLoginRespons? authLoginRespons, FormzSubmissionStatus status, String errorMessage, bool isValide
});


$AuthLoginResponsCopyWith<$Res>? get authLoginRespons;

}
/// @nodoc
class _$LoginStateCopyWithImpl<$Res>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._self, this._then);

  final LoginState _self;
  final $Res Function(LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? password = null,Object? authLoginRespons = freezed,Object? status = null,Object? errorMessage = null,Object? isValide = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailFormz,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as PasswordTextFormz,authLoginRespons: freezed == authLoginRespons ? _self.authLoginRespons : authLoginRespons // ignore: cast_nullable_to_non_nullable
as AuthLoginRespons?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FormzSubmissionStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,isValide: null == isValide ? _self.isValide : isValide // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthLoginResponsCopyWith<$Res>? get authLoginRespons {
    if (_self.authLoginRespons == null) {
    return null;
  }

  return $AuthLoginResponsCopyWith<$Res>(_self.authLoginRespons!, (value) {
    return _then(_self.copyWith(authLoginRespons: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SLoginState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SLoginState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SLoginState value)  $default,){
final _that = this;
switch (_that) {
case _SLoginState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SLoginState value)?  $default,){
final _that = this;
switch (_that) {
case _SLoginState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EmailFormz email,  PasswordTextFormz password,  AuthLoginRespons? authLoginRespons,  FormzSubmissionStatus status,  String errorMessage,  bool isValide)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SLoginState() when $default != null:
return $default(_that.email,_that.password,_that.authLoginRespons,_that.status,_that.errorMessage,_that.isValide);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EmailFormz email,  PasswordTextFormz password,  AuthLoginRespons? authLoginRespons,  FormzSubmissionStatus status,  String errorMessage,  bool isValide)  $default,) {final _that = this;
switch (_that) {
case _SLoginState():
return $default(_that.email,_that.password,_that.authLoginRespons,_that.status,_that.errorMessage,_that.isValide);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EmailFormz email,  PasswordTextFormz password,  AuthLoginRespons? authLoginRespons,  FormzSubmissionStatus status,  String errorMessage,  bool isValide)?  $default,) {final _that = this;
switch (_that) {
case _SLoginState() when $default != null:
return $default(_that.email,_that.password,_that.authLoginRespons,_that.status,_that.errorMessage,_that.isValide);case _:
  return null;

}
}

}

/// @nodoc


class _SLoginState implements LoginState {
   _SLoginState({required this.email, required this.password, this.authLoginRespons, required this.status, required this.errorMessage, required this.isValide});
  

@override final  EmailFormz email;
@override final  PasswordTextFormz password;
@override final  AuthLoginRespons? authLoginRespons;
@override final  FormzSubmissionStatus status;
@override final  String errorMessage;
@override final  bool isValide;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SLoginStateCopyWith<_SLoginState> get copyWith => __$SLoginStateCopyWithImpl<_SLoginState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SLoginState&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.authLoginRespons, authLoginRespons) || other.authLoginRespons == authLoginRespons)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isValide, isValide) || other.isValide == isValide));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,authLoginRespons,status,errorMessage,isValide);

@override
String toString() {
  return 'LoginState(email: $email, password: $password, authLoginRespons: $authLoginRespons, status: $status, errorMessage: $errorMessage, isValide: $isValide)';
}


}

/// @nodoc
abstract mixin class _$SLoginStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$SLoginStateCopyWith(_SLoginState value, $Res Function(_SLoginState) _then) = __$SLoginStateCopyWithImpl;
@override @useResult
$Res call({
 EmailFormz email, PasswordTextFormz password, AuthLoginRespons? authLoginRespons, FormzSubmissionStatus status, String errorMessage, bool isValide
});


@override $AuthLoginResponsCopyWith<$Res>? get authLoginRespons;

}
/// @nodoc
class __$SLoginStateCopyWithImpl<$Res>
    implements _$SLoginStateCopyWith<$Res> {
  __$SLoginStateCopyWithImpl(this._self, this._then);

  final _SLoginState _self;
  final $Res Function(_SLoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? authLoginRespons = freezed,Object? status = null,Object? errorMessage = null,Object? isValide = null,}) {
  return _then(_SLoginState(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailFormz,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as PasswordTextFormz,authLoginRespons: freezed == authLoginRespons ? _self.authLoginRespons : authLoginRespons // ignore: cast_nullable_to_non_nullable
as AuthLoginRespons?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FormzSubmissionStatus,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,isValide: null == isValide ? _self.isValide : isValide // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthLoginResponsCopyWith<$Res>? get authLoginRespons {
    if (_self.authLoginRespons == null) {
    return null;
  }

  return $AuthLoginResponsCopyWith<$Res>(_self.authLoginRespons!, (value) {
    return _then(_self.copyWith(authLoginRespons: value));
  });
}
}

// dart format on
