// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_respons.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthRegisterRespons {

 String get accessToken; String get refreshToken; AuthRegisterUserRespons get user;
/// Create a copy of AuthRegisterRespons
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthRegisterResponsCopyWith<AuthRegisterRespons> get copyWith => _$AuthRegisterResponsCopyWithImpl<AuthRegisterRespons>(this as AuthRegisterRespons, _$identity);

  /// Serializes this AuthRegisterRespons to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRegisterRespons&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,user);

@override
String toString() {
  return 'AuthRegisterRespons(accessToken: $accessToken, refreshToken: $refreshToken, user: $user)';
}


}

/// @nodoc
abstract mixin class $AuthRegisterResponsCopyWith<$Res>  {
  factory $AuthRegisterResponsCopyWith(AuthRegisterRespons value, $Res Function(AuthRegisterRespons) _then) = _$AuthRegisterResponsCopyWithImpl;
@useResult
$Res call({
 String accessToken, String refreshToken, AuthRegisterUserRespons user
});


$AuthRegisterUserResponsCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthRegisterResponsCopyWithImpl<$Res>
    implements $AuthRegisterResponsCopyWith<$Res> {
  _$AuthRegisterResponsCopyWithImpl(this._self, this._then);

  final AuthRegisterRespons _self;
  final $Res Function(AuthRegisterRespons) _then;

/// Create a copy of AuthRegisterRespons
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? refreshToken = null,Object? user = null,}) {
  return _then(_self.copyWith(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthRegisterUserRespons,
  ));
}
/// Create a copy of AuthRegisterRespons
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthRegisterUserResponsCopyWith<$Res> get user {
  
  return $AuthRegisterUserResponsCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthRegisterRespons].
extension AuthRegisterResponsPatterns on AuthRegisterRespons {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthRegisterRespons value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthRegisterRespons() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthRegisterRespons value)  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterRespons():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthRegisterRespons value)?  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterRespons() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String refreshToken,  AuthRegisterUserRespons user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthRegisterRespons() when $default != null:
return $default(_that.accessToken,_that.refreshToken,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String refreshToken,  AuthRegisterUserRespons user)  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterRespons():
return $default(_that.accessToken,_that.refreshToken,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String refreshToken,  AuthRegisterUserRespons user)?  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterRespons() when $default != null:
return $default(_that.accessToken,_that.refreshToken,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthRegisterRespons implements AuthRegisterRespons {
   _AuthRegisterRespons({required this.accessToken, required this.refreshToken, required this.user});
  factory _AuthRegisterRespons.fromJson(Map<String, dynamic> json) => _$AuthRegisterResponsFromJson(json);

@override final  String accessToken;
@override final  String refreshToken;
@override final  AuthRegisterUserRespons user;

/// Create a copy of AuthRegisterRespons
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRegisterResponsCopyWith<_AuthRegisterRespons> get copyWith => __$AuthRegisterResponsCopyWithImpl<_AuthRegisterRespons>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthRegisterResponsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRegisterRespons&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,user);

@override
String toString() {
  return 'AuthRegisterRespons(accessToken: $accessToken, refreshToken: $refreshToken, user: $user)';
}


}

/// @nodoc
abstract mixin class _$AuthRegisterResponsCopyWith<$Res> implements $AuthRegisterResponsCopyWith<$Res> {
  factory _$AuthRegisterResponsCopyWith(_AuthRegisterRespons value, $Res Function(_AuthRegisterRespons) _then) = __$AuthRegisterResponsCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String refreshToken, AuthRegisterUserRespons user
});


@override $AuthRegisterUserResponsCopyWith<$Res> get user;

}
/// @nodoc
class __$AuthRegisterResponsCopyWithImpl<$Res>
    implements _$AuthRegisterResponsCopyWith<$Res> {
  __$AuthRegisterResponsCopyWithImpl(this._self, this._then);

  final _AuthRegisterRespons _self;
  final $Res Function(_AuthRegisterRespons) _then;

/// Create a copy of AuthRegisterRespons
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? refreshToken = null,Object? user = null,}) {
  return _then(_AuthRegisterRespons(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthRegisterUserRespons,
  ));
}

/// Create a copy of AuthRegisterRespons
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthRegisterUserResponsCopyWith<$Res> get user {
  
  return $AuthRegisterUserResponsCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$AuthRegisterUserRespons {

 String get id; String get name; String get email; String get username; String get avatarUrl; List<String> get roles;
/// Create a copy of AuthRegisterUserRespons
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthRegisterUserResponsCopyWith<AuthRegisterUserRespons> get copyWith => _$AuthRegisterUserResponsCopyWithImpl<AuthRegisterUserRespons>(this as AuthRegisterUserRespons, _$identity);

  /// Serializes this AuthRegisterUserRespons to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRegisterUserRespons&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&const DeepCollectionEquality().equals(other.roles, roles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,username,avatarUrl,const DeepCollectionEquality().hash(roles));

@override
String toString() {
  return 'AuthRegisterUserRespons(id: $id, name: $name, email: $email, username: $username, avatarUrl: $avatarUrl, roles: $roles)';
}


}

/// @nodoc
abstract mixin class $AuthRegisterUserResponsCopyWith<$Res>  {
  factory $AuthRegisterUserResponsCopyWith(AuthRegisterUserRespons value, $Res Function(AuthRegisterUserRespons) _then) = _$AuthRegisterUserResponsCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String username, String avatarUrl, List<String> roles
});




}
/// @nodoc
class _$AuthRegisterUserResponsCopyWithImpl<$Res>
    implements $AuthRegisterUserResponsCopyWith<$Res> {
  _$AuthRegisterUserResponsCopyWithImpl(this._self, this._then);

  final AuthRegisterUserRespons _self;
  final $Res Function(AuthRegisterUserRespons) _then;

/// Create a copy of AuthRegisterUserRespons
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? username = null,Object? avatarUrl = null,Object? roles = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthRegisterUserRespons].
extension AuthRegisterUserResponsPatterns on AuthRegisterUserRespons {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthRegisterUserRespons value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthRegisterUserRespons() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthRegisterUserRespons value)  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterUserRespons():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthRegisterUserRespons value)?  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterUserRespons() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String username,  String avatarUrl,  List<String> roles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthRegisterUserRespons() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.roles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String username,  String avatarUrl,  List<String> roles)  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterUserRespons():
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.roles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String username,  String avatarUrl,  List<String> roles)?  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterUserRespons() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.roles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthRegisterUserRespons implements AuthRegisterUserRespons {
   _AuthRegisterUserRespons({required this.id, required this.name, required this.email, required this.username, required this.avatarUrl, required final  List<String> roles}): _roles = roles;
  factory _AuthRegisterUserRespons.fromJson(Map<String, dynamic> json) => _$AuthRegisterUserResponsFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String username;
@override final  String avatarUrl;
 final  List<String> _roles;
@override List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}


/// Create a copy of AuthRegisterUserRespons
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRegisterUserResponsCopyWith<_AuthRegisterUserRespons> get copyWith => __$AuthRegisterUserResponsCopyWithImpl<_AuthRegisterUserRespons>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthRegisterUserResponsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRegisterUserRespons&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&const DeepCollectionEquality().equals(other._roles, _roles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,username,avatarUrl,const DeepCollectionEquality().hash(_roles));

@override
String toString() {
  return 'AuthRegisterUserRespons(id: $id, name: $name, email: $email, username: $username, avatarUrl: $avatarUrl, roles: $roles)';
}


}

/// @nodoc
abstract mixin class _$AuthRegisterUserResponsCopyWith<$Res> implements $AuthRegisterUserResponsCopyWith<$Res> {
  factory _$AuthRegisterUserResponsCopyWith(_AuthRegisterUserRespons value, $Res Function(_AuthRegisterUserRespons) _then) = __$AuthRegisterUserResponsCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String username, String avatarUrl, List<String> roles
});




}
/// @nodoc
class __$AuthRegisterUserResponsCopyWithImpl<$Res>
    implements _$AuthRegisterUserResponsCopyWith<$Res> {
  __$AuthRegisterUserResponsCopyWithImpl(this._self, this._then);

  final _AuthRegisterUserRespons _self;
  final $Res Function(_AuthRegisterUserRespons) _then;

/// Create a copy of AuthRegisterUserRespons
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? username = null,Object? avatarUrl = null,Object? roles = null,}) {
  return _then(_AuthRegisterUserRespons(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AuthLoginRespons {

 String get accessToken; String get refreshToken;
/// Create a copy of AuthLoginRespons
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthLoginResponsCopyWith<AuthLoginRespons> get copyWith => _$AuthLoginResponsCopyWithImpl<AuthLoginRespons>(this as AuthLoginRespons, _$identity);

  /// Serializes this AuthLoginRespons to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthLoginRespons&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken);

@override
String toString() {
  return 'AuthLoginRespons(accessToken: $accessToken, refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class $AuthLoginResponsCopyWith<$Res>  {
  factory $AuthLoginResponsCopyWith(AuthLoginRespons value, $Res Function(AuthLoginRespons) _then) = _$AuthLoginResponsCopyWithImpl;
@useResult
$Res call({
 String accessToken, String refreshToken
});




}
/// @nodoc
class _$AuthLoginResponsCopyWithImpl<$Res>
    implements $AuthLoginResponsCopyWith<$Res> {
  _$AuthLoginResponsCopyWithImpl(this._self, this._then);

  final AuthLoginRespons _self;
  final $Res Function(AuthLoginRespons) _then;

/// Create a copy of AuthLoginRespons
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? refreshToken = null,}) {
  return _then(_self.copyWith(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthLoginRespons].
extension AuthLoginResponsPatterns on AuthLoginRespons {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthLoginRespons value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthLoginRespons() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthLoginRespons value)  $default,){
final _that = this;
switch (_that) {
case _AuthLoginRespons():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthLoginRespons value)?  $default,){
final _that = this;
switch (_that) {
case _AuthLoginRespons() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String refreshToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthLoginRespons() when $default != null:
return $default(_that.accessToken,_that.refreshToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String refreshToken)  $default,) {final _that = this;
switch (_that) {
case _AuthLoginRespons():
return $default(_that.accessToken,_that.refreshToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String refreshToken)?  $default,) {final _that = this;
switch (_that) {
case _AuthLoginRespons() when $default != null:
return $default(_that.accessToken,_that.refreshToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthLoginRespons implements AuthLoginRespons {
   _AuthLoginRespons({required this.accessToken, required this.refreshToken});
  factory _AuthLoginRespons.fromJson(Map<String, dynamic> json) => _$AuthLoginResponsFromJson(json);

@override final  String accessToken;
@override final  String refreshToken;

/// Create a copy of AuthLoginRespons
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthLoginResponsCopyWith<_AuthLoginRespons> get copyWith => __$AuthLoginResponsCopyWithImpl<_AuthLoginRespons>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthLoginResponsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLoginRespons&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken);

@override
String toString() {
  return 'AuthLoginRespons(accessToken: $accessToken, refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class _$AuthLoginResponsCopyWith<$Res> implements $AuthLoginResponsCopyWith<$Res> {
  factory _$AuthLoginResponsCopyWith(_AuthLoginRespons value, $Res Function(_AuthLoginRespons) _then) = __$AuthLoginResponsCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String refreshToken
});




}
/// @nodoc
class __$AuthLoginResponsCopyWithImpl<$Res>
    implements _$AuthLoginResponsCopyWith<$Res> {
  __$AuthLoginResponsCopyWithImpl(this._self, this._then);

  final _AuthLoginRespons _self;
  final $Res Function(_AuthLoginRespons) _then;

/// Create a copy of AuthLoginRespons
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? refreshToken = null,}) {
  return _then(_AuthLoginRespons(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
