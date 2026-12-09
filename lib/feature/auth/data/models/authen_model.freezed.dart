// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authen_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthRegisterResponsModel {

 String? get accessToken; String? get refreshToken; AuthRegisterUserResponsModel get user;
/// Create a copy of AuthRegisterResponsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthRegisterResponsModelCopyWith<AuthRegisterResponsModel> get copyWith => _$AuthRegisterResponsModelCopyWithImpl<AuthRegisterResponsModel>(this as AuthRegisterResponsModel, _$identity);

  /// Serializes this AuthRegisterResponsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRegisterResponsModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,user);

@override
String toString() {
  return 'AuthRegisterResponsModel(accessToken: $accessToken, refreshToken: $refreshToken, user: $user)';
}


}

/// @nodoc
abstract mixin class $AuthRegisterResponsModelCopyWith<$Res>  {
  factory $AuthRegisterResponsModelCopyWith(AuthRegisterResponsModel value, $Res Function(AuthRegisterResponsModel) _then) = _$AuthRegisterResponsModelCopyWithImpl;
@useResult
$Res call({
 String? accessToken, String? refreshToken, AuthRegisterUserResponsModel user
});


$AuthRegisterUserResponsModelCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthRegisterResponsModelCopyWithImpl<$Res>
    implements $AuthRegisterResponsModelCopyWith<$Res> {
  _$AuthRegisterResponsModelCopyWithImpl(this._self, this._then);

  final AuthRegisterResponsModel _self;
  final $Res Function(AuthRegisterResponsModel) _then;

/// Create a copy of AuthRegisterResponsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = freezed,Object? refreshToken = freezed,Object? user = null,}) {
  return _then(_self.copyWith(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthRegisterUserResponsModel,
  ));
}
/// Create a copy of AuthRegisterResponsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthRegisterUserResponsModelCopyWith<$Res> get user {
  
  return $AuthRegisterUserResponsModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthRegisterResponsModel].
extension AuthRegisterResponsModelPatterns on AuthRegisterResponsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthRegisterResponsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthRegisterResponsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthRegisterResponsModel value)  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterResponsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthRegisterResponsModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterResponsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? accessToken,  String? refreshToken,  AuthRegisterUserResponsModel user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthRegisterResponsModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? accessToken,  String? refreshToken,  AuthRegisterUserResponsModel user)  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterResponsModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? accessToken,  String? refreshToken,  AuthRegisterUserResponsModel user)?  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterResponsModel() when $default != null:
return $default(_that.accessToken,_that.refreshToken,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthRegisterResponsModel implements AuthRegisterResponsModel {
   _AuthRegisterResponsModel({required this.accessToken, required this.refreshToken, required this.user});
  factory _AuthRegisterResponsModel.fromJson(Map<String, dynamic> json) => _$AuthRegisterResponsModelFromJson(json);

@override final  String? accessToken;
@override final  String? refreshToken;
@override final  AuthRegisterUserResponsModel user;

/// Create a copy of AuthRegisterResponsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRegisterResponsModelCopyWith<_AuthRegisterResponsModel> get copyWith => __$AuthRegisterResponsModelCopyWithImpl<_AuthRegisterResponsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthRegisterResponsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRegisterResponsModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,user);

@override
String toString() {
  return 'AuthRegisterResponsModel(accessToken: $accessToken, refreshToken: $refreshToken, user: $user)';
}


}

/// @nodoc
abstract mixin class _$AuthRegisterResponsModelCopyWith<$Res> implements $AuthRegisterResponsModelCopyWith<$Res> {
  factory _$AuthRegisterResponsModelCopyWith(_AuthRegisterResponsModel value, $Res Function(_AuthRegisterResponsModel) _then) = __$AuthRegisterResponsModelCopyWithImpl;
@override @useResult
$Res call({
 String? accessToken, String? refreshToken, AuthRegisterUserResponsModel user
});


@override $AuthRegisterUserResponsModelCopyWith<$Res> get user;

}
/// @nodoc
class __$AuthRegisterResponsModelCopyWithImpl<$Res>
    implements _$AuthRegisterResponsModelCopyWith<$Res> {
  __$AuthRegisterResponsModelCopyWithImpl(this._self, this._then);

  final _AuthRegisterResponsModel _self;
  final $Res Function(_AuthRegisterResponsModel) _then;

/// Create a copy of AuthRegisterResponsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = freezed,Object? refreshToken = freezed,Object? user = null,}) {
  return _then(_AuthRegisterResponsModel(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthRegisterUserResponsModel,
  ));
}

/// Create a copy of AuthRegisterResponsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthRegisterUserResponsModelCopyWith<$Res> get user {
  
  return $AuthRegisterUserResponsModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$AuthRegisterUserResponsModel {

 String? get id; String? get name; String? get email; String? get username; String? get avatarUrl; List<String>? get roles;
/// Create a copy of AuthRegisterUserResponsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthRegisterUserResponsModelCopyWith<AuthRegisterUserResponsModel> get copyWith => _$AuthRegisterUserResponsModelCopyWithImpl<AuthRegisterUserResponsModel>(this as AuthRegisterUserResponsModel, _$identity);

  /// Serializes this AuthRegisterUserResponsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRegisterUserResponsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&const DeepCollectionEquality().equals(other.roles, roles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,username,avatarUrl,const DeepCollectionEquality().hash(roles));

@override
String toString() {
  return 'AuthRegisterUserResponsModel(id: $id, name: $name, email: $email, username: $username, avatarUrl: $avatarUrl, roles: $roles)';
}


}

/// @nodoc
abstract mixin class $AuthRegisterUserResponsModelCopyWith<$Res>  {
  factory $AuthRegisterUserResponsModelCopyWith(AuthRegisterUserResponsModel value, $Res Function(AuthRegisterUserResponsModel) _then) = _$AuthRegisterUserResponsModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, String? email, String? username, String? avatarUrl, List<String>? roles
});




}
/// @nodoc
class _$AuthRegisterUserResponsModelCopyWithImpl<$Res>
    implements $AuthRegisterUserResponsModelCopyWith<$Res> {
  _$AuthRegisterUserResponsModelCopyWithImpl(this._self, this._then);

  final AuthRegisterUserResponsModel _self;
  final $Res Function(AuthRegisterUserResponsModel) _then;

/// Create a copy of AuthRegisterUserResponsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? email = freezed,Object? username = freezed,Object? avatarUrl = freezed,Object? roles = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthRegisterUserResponsModel].
extension AuthRegisterUserResponsModelPatterns on AuthRegisterUserResponsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthRegisterUserResponsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthRegisterUserResponsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthRegisterUserResponsModel value)  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterUserResponsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthRegisterUserResponsModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuthRegisterUserResponsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  String? email,  String? username,  String? avatarUrl,  List<String>? roles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthRegisterUserResponsModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  String? email,  String? username,  String? avatarUrl,  List<String>? roles)  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterUserResponsModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  String? email,  String? username,  String? avatarUrl,  List<String>? roles)?  $default,) {final _that = this;
switch (_that) {
case _AuthRegisterUserResponsModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.roles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthRegisterUserResponsModel implements AuthRegisterUserResponsModel {
   _AuthRegisterUserResponsModel({required this.id, required this.name, required this.email, required this.username, required this.avatarUrl, required final  List<String>? roles}): _roles = roles;
  factory _AuthRegisterUserResponsModel.fromJson(Map<String, dynamic> json) => _$AuthRegisterUserResponsModelFromJson(json);

@override final  String? id;
@override final  String? name;
@override final  String? email;
@override final  String? username;
@override final  String? avatarUrl;
 final  List<String>? _roles;
@override List<String>? get roles {
  final value = _roles;
  if (value == null) return null;
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of AuthRegisterUserResponsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRegisterUserResponsModelCopyWith<_AuthRegisterUserResponsModel> get copyWith => __$AuthRegisterUserResponsModelCopyWithImpl<_AuthRegisterUserResponsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthRegisterUserResponsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRegisterUserResponsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&const DeepCollectionEquality().equals(other._roles, _roles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,username,avatarUrl,const DeepCollectionEquality().hash(_roles));

@override
String toString() {
  return 'AuthRegisterUserResponsModel(id: $id, name: $name, email: $email, username: $username, avatarUrl: $avatarUrl, roles: $roles)';
}


}

/// @nodoc
abstract mixin class _$AuthRegisterUserResponsModelCopyWith<$Res> implements $AuthRegisterUserResponsModelCopyWith<$Res> {
  factory _$AuthRegisterUserResponsModelCopyWith(_AuthRegisterUserResponsModel value, $Res Function(_AuthRegisterUserResponsModel) _then) = __$AuthRegisterUserResponsModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, String? email, String? username, String? avatarUrl, List<String>? roles
});




}
/// @nodoc
class __$AuthRegisterUserResponsModelCopyWithImpl<$Res>
    implements _$AuthRegisterUserResponsModelCopyWith<$Res> {
  __$AuthRegisterUserResponsModelCopyWithImpl(this._self, this._then);

  final _AuthRegisterUserResponsModel _self;
  final $Res Function(_AuthRegisterUserResponsModel) _then;

/// Create a copy of AuthRegisterUserResponsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? email = freezed,Object? username = freezed,Object? avatarUrl = freezed,Object? roles = freezed,}) {
  return _then(_AuthRegisterUserResponsModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$AuthLoginResponsModel {

 String? get accessToken; String? get refreshToken;
/// Create a copy of AuthLoginResponsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthLoginResponsModelCopyWith<AuthLoginResponsModel> get copyWith => _$AuthLoginResponsModelCopyWithImpl<AuthLoginResponsModel>(this as AuthLoginResponsModel, _$identity);

  /// Serializes this AuthLoginResponsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthLoginResponsModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken);

@override
String toString() {
  return 'AuthLoginResponsModel(accessToken: $accessToken, refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class $AuthLoginResponsModelCopyWith<$Res>  {
  factory $AuthLoginResponsModelCopyWith(AuthLoginResponsModel value, $Res Function(AuthLoginResponsModel) _then) = _$AuthLoginResponsModelCopyWithImpl;
@useResult
$Res call({
 String? accessToken, String? refreshToken
});




}
/// @nodoc
class _$AuthLoginResponsModelCopyWithImpl<$Res>
    implements $AuthLoginResponsModelCopyWith<$Res> {
  _$AuthLoginResponsModelCopyWithImpl(this._self, this._then);

  final AuthLoginResponsModel _self;
  final $Res Function(AuthLoginResponsModel) _then;

/// Create a copy of AuthLoginResponsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = freezed,Object? refreshToken = freezed,}) {
  return _then(_self.copyWith(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthLoginResponsModel].
extension AuthLoginResponsModelPatterns on AuthLoginResponsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthLoginResponsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthLoginResponsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthLoginResponsModel value)  $default,){
final _that = this;
switch (_that) {
case _AuthLoginResponsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthLoginResponsModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuthLoginResponsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? accessToken,  String? refreshToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthLoginResponsModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? accessToken,  String? refreshToken)  $default,) {final _that = this;
switch (_that) {
case _AuthLoginResponsModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? accessToken,  String? refreshToken)?  $default,) {final _that = this;
switch (_that) {
case _AuthLoginResponsModel() when $default != null:
return $default(_that.accessToken,_that.refreshToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthLoginResponsModel implements AuthLoginResponsModel {
   _AuthLoginResponsModel({required this.accessToken, required this.refreshToken});
  factory _AuthLoginResponsModel.fromJson(Map<String, dynamic> json) => _$AuthLoginResponsModelFromJson(json);

@override final  String? accessToken;
@override final  String? refreshToken;

/// Create a copy of AuthLoginResponsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthLoginResponsModelCopyWith<_AuthLoginResponsModel> get copyWith => __$AuthLoginResponsModelCopyWithImpl<_AuthLoginResponsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthLoginResponsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLoginResponsModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken);

@override
String toString() {
  return 'AuthLoginResponsModel(accessToken: $accessToken, refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class _$AuthLoginResponsModelCopyWith<$Res> implements $AuthLoginResponsModelCopyWith<$Res> {
  factory _$AuthLoginResponsModelCopyWith(_AuthLoginResponsModel value, $Res Function(_AuthLoginResponsModel) _then) = __$AuthLoginResponsModelCopyWithImpl;
@override @useResult
$Res call({
 String? accessToken, String? refreshToken
});




}
/// @nodoc
class __$AuthLoginResponsModelCopyWithImpl<$Res>
    implements _$AuthLoginResponsModelCopyWith<$Res> {
  __$AuthLoginResponsModelCopyWithImpl(this._self, this._then);

  final _AuthLoginResponsModel _self;
  final $Res Function(_AuthLoginResponsModel) _then;

/// Create a copy of AuthLoginResponsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = freezed,Object? refreshToken = freezed,}) {
  return _then(_AuthLoginResponsModel(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
