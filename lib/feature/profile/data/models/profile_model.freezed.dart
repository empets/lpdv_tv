// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyProfileModel {

 String get id; String get name; String get email; String? get username; String? get avatarUrl; String? get coverUrl; String? get bio; String? get phone; String? get phone2; String? get birthDate; String? get address; String? get city; String? get country; String? get nationality; String? get churchId; String? get conversionDate; int get followersCount; int get followingCount;
/// Create a copy of MyProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyProfileModelCopyWith<MyProfileModel> get copyWith => _$MyProfileModelCopyWithImpl<MyProfileModel>(this as MyProfileModel, _$identity);

  /// Serializes this MyProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.phone2, phone2) || other.phone2 == phone2)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.nationality, nationality) || other.nationality == nationality)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.conversionDate, conversionDate) || other.conversionDate == conversionDate)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,username,avatarUrl,coverUrl,bio,phone,phone2,birthDate,address,city,country,nationality,churchId,conversionDate,followersCount,followingCount);

@override
String toString() {
  return 'MyProfileModel(id: $id, name: $name, email: $email, username: $username, avatarUrl: $avatarUrl, coverUrl: $coverUrl, bio: $bio, phone: $phone, phone2: $phone2, birthDate: $birthDate, address: $address, city: $city, country: $country, nationality: $nationality, churchId: $churchId, conversionDate: $conversionDate, followersCount: $followersCount, followingCount: $followingCount)';
}


}

/// @nodoc
abstract mixin class $MyProfileModelCopyWith<$Res>  {
  factory $MyProfileModelCopyWith(MyProfileModel value, $Res Function(MyProfileModel) _then) = _$MyProfileModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String? username, String? avatarUrl, String? coverUrl, String? bio, String? phone, String? phone2, String? birthDate, String? address, String? city, String? country, String? nationality, String? churchId, String? conversionDate, int followersCount, int followingCount
});




}
/// @nodoc
class _$MyProfileModelCopyWithImpl<$Res>
    implements $MyProfileModelCopyWith<$Res> {
  _$MyProfileModelCopyWithImpl(this._self, this._then);

  final MyProfileModel _self;
  final $Res Function(MyProfileModel) _then;

/// Create a copy of MyProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? username = freezed,Object? avatarUrl = freezed,Object? coverUrl = freezed,Object? bio = freezed,Object? phone = freezed,Object? phone2 = freezed,Object? birthDate = freezed,Object? address = freezed,Object? city = freezed,Object? country = freezed,Object? nationality = freezed,Object? churchId = freezed,Object? conversionDate = freezed,Object? followersCount = null,Object? followingCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,phone2: freezed == phone2 ? _self.phone2 : phone2 // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,nationality: freezed == nationality ? _self.nationality : nationality // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,conversionDate: freezed == conversionDate ? _self.conversionDate : conversionDate // ignore: cast_nullable_to_non_nullable
as String?,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MyProfileModel].
extension MyProfileModelPatterns on MyProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _MyProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _MyProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String? username,  String? avatarUrl,  String? coverUrl,  String? bio,  String? phone,  String? phone2,  String? birthDate,  String? address,  String? city,  String? country,  String? nationality,  String? churchId,  String? conversionDate,  int followersCount,  int followingCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyProfileModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.coverUrl,_that.bio,_that.phone,_that.phone2,_that.birthDate,_that.address,_that.city,_that.country,_that.nationality,_that.churchId,_that.conversionDate,_that.followersCount,_that.followingCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String? username,  String? avatarUrl,  String? coverUrl,  String? bio,  String? phone,  String? phone2,  String? birthDate,  String? address,  String? city,  String? country,  String? nationality,  String? churchId,  String? conversionDate,  int followersCount,  int followingCount)  $default,) {final _that = this;
switch (_that) {
case _MyProfileModel():
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.coverUrl,_that.bio,_that.phone,_that.phone2,_that.birthDate,_that.address,_that.city,_that.country,_that.nationality,_that.churchId,_that.conversionDate,_that.followersCount,_that.followingCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String? username,  String? avatarUrl,  String? coverUrl,  String? bio,  String? phone,  String? phone2,  String? birthDate,  String? address,  String? city,  String? country,  String? nationality,  String? churchId,  String? conversionDate,  int followersCount,  int followingCount)?  $default,) {final _that = this;
switch (_that) {
case _MyProfileModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.username,_that.avatarUrl,_that.coverUrl,_that.bio,_that.phone,_that.phone2,_that.birthDate,_that.address,_that.city,_that.country,_that.nationality,_that.churchId,_that.conversionDate,_that.followersCount,_that.followingCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyProfileModel implements MyProfileModel {
   _MyProfileModel({required this.id, required this.name, required this.email, this.username, this.avatarUrl, this.coverUrl, this.bio, this.phone, this.phone2, this.birthDate, this.address, this.city, this.country, this.nationality, this.churchId, this.conversionDate, required this.followersCount, required this.followingCount});
  factory _MyProfileModel.fromJson(Map<String, dynamic> json) => _$MyProfileModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String? username;
@override final  String? avatarUrl;
@override final  String? coverUrl;
@override final  String? bio;
@override final  String? phone;
@override final  String? phone2;
@override final  String? birthDate;
@override final  String? address;
@override final  String? city;
@override final  String? country;
@override final  String? nationality;
@override final  String? churchId;
@override final  String? conversionDate;
@override final  int followersCount;
@override final  int followingCount;

/// Create a copy of MyProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyProfileModelCopyWith<_MyProfileModel> get copyWith => __$MyProfileModelCopyWithImpl<_MyProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.phone2, phone2) || other.phone2 == phone2)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.nationality, nationality) || other.nationality == nationality)&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.conversionDate, conversionDate) || other.conversionDate == conversionDate)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,username,avatarUrl,coverUrl,bio,phone,phone2,birthDate,address,city,country,nationality,churchId,conversionDate,followersCount,followingCount);

@override
String toString() {
  return 'MyProfileModel(id: $id, name: $name, email: $email, username: $username, avatarUrl: $avatarUrl, coverUrl: $coverUrl, bio: $bio, phone: $phone, phone2: $phone2, birthDate: $birthDate, address: $address, city: $city, country: $country, nationality: $nationality, churchId: $churchId, conversionDate: $conversionDate, followersCount: $followersCount, followingCount: $followingCount)';
}


}

/// @nodoc
abstract mixin class _$MyProfileModelCopyWith<$Res> implements $MyProfileModelCopyWith<$Res> {
  factory _$MyProfileModelCopyWith(_MyProfileModel value, $Res Function(_MyProfileModel) _then) = __$MyProfileModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String? username, String? avatarUrl, String? coverUrl, String? bio, String? phone, String? phone2, String? birthDate, String? address, String? city, String? country, String? nationality, String? churchId, String? conversionDate, int followersCount, int followingCount
});




}
/// @nodoc
class __$MyProfileModelCopyWithImpl<$Res>
    implements _$MyProfileModelCopyWith<$Res> {
  __$MyProfileModelCopyWithImpl(this._self, this._then);

  final _MyProfileModel _self;
  final $Res Function(_MyProfileModel) _then;

/// Create a copy of MyProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? username = freezed,Object? avatarUrl = freezed,Object? coverUrl = freezed,Object? bio = freezed,Object? phone = freezed,Object? phone2 = freezed,Object? birthDate = freezed,Object? address = freezed,Object? city = freezed,Object? country = freezed,Object? nationality = freezed,Object? churchId = freezed,Object? conversionDate = freezed,Object? followersCount = null,Object? followingCount = null,}) {
  return _then(_MyProfileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,phone2: freezed == phone2 ? _self.phone2 : phone2 // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,nationality: freezed == nationality ? _self.nationality : nationality // ignore: cast_nullable_to_non_nullable
as String?,churchId: freezed == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String?,conversionDate: freezed == conversionDate ? _self.conversionDate : conversionDate // ignore: cast_nullable_to_non_nullable
as String?,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ProfileSummaryModel {

 String get id; String get name; String? get username; String? get avatarUrl; String? get bio;
/// Create a copy of ProfileSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileSummaryModelCopyWith<ProfileSummaryModel> get copyWith => _$ProfileSummaryModelCopyWithImpl<ProfileSummaryModel>(this as ProfileSummaryModel, _$identity);

  /// Serializes this ProfileSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,avatarUrl,bio);

@override
String toString() {
  return 'ProfileSummaryModel(id: $id, name: $name, username: $username, avatarUrl: $avatarUrl, bio: $bio)';
}


}

/// @nodoc
abstract mixin class $ProfileSummaryModelCopyWith<$Res>  {
  factory $ProfileSummaryModelCopyWith(ProfileSummaryModel value, $Res Function(ProfileSummaryModel) _then) = _$ProfileSummaryModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? username, String? avatarUrl, String? bio
});




}
/// @nodoc
class _$ProfileSummaryModelCopyWithImpl<$Res>
    implements $ProfileSummaryModelCopyWith<$Res> {
  _$ProfileSummaryModelCopyWithImpl(this._self, this._then);

  final ProfileSummaryModel _self;
  final $Res Function(ProfileSummaryModel) _then;

/// Create a copy of ProfileSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? username = freezed,Object? avatarUrl = freezed,Object? bio = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileSummaryModel].
extension ProfileSummaryModelPatterns on ProfileSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? username,  String? avatarUrl,  String? bio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileSummaryModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.avatarUrl,_that.bio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? username,  String? avatarUrl,  String? bio)  $default,) {final _that = this;
switch (_that) {
case _ProfileSummaryModel():
return $default(_that.id,_that.name,_that.username,_that.avatarUrl,_that.bio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? username,  String? avatarUrl,  String? bio)?  $default,) {final _that = this;
switch (_that) {
case _ProfileSummaryModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.avatarUrl,_that.bio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileSummaryModel implements ProfileSummaryModel {
   _ProfileSummaryModel({required this.id, required this.name, this.username, this.avatarUrl, this.bio});
  factory _ProfileSummaryModel.fromJson(Map<String, dynamic> json) => _$ProfileSummaryModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? username;
@override final  String? avatarUrl;
@override final  String? bio;

/// Create a copy of ProfileSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileSummaryModelCopyWith<_ProfileSummaryModel> get copyWith => __$ProfileSummaryModelCopyWithImpl<_ProfileSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,avatarUrl,bio);

@override
String toString() {
  return 'ProfileSummaryModel(id: $id, name: $name, username: $username, avatarUrl: $avatarUrl, bio: $bio)';
}


}

/// @nodoc
abstract mixin class _$ProfileSummaryModelCopyWith<$Res> implements $ProfileSummaryModelCopyWith<$Res> {
  factory _$ProfileSummaryModelCopyWith(_ProfileSummaryModel value, $Res Function(_ProfileSummaryModel) _then) = __$ProfileSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? username, String? avatarUrl, String? bio
});




}
/// @nodoc
class __$ProfileSummaryModelCopyWithImpl<$Res>
    implements _$ProfileSummaryModelCopyWith<$Res> {
  __$ProfileSummaryModelCopyWithImpl(this._self, this._then);

  final _ProfileSummaryModel _self;
  final $Res Function(_ProfileSummaryModel) _then;

/// Create a copy of ProfileSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? username = freezed,Object? avatarUrl = freezed,Object? bio = freezed,}) {
  return _then(_ProfileSummaryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PublicProfileModel {

 String get id; String get name; String? get username; String? get avatarUrl; String? get coverUrl; String? get bio; String? get city; String? get country; int get followersCount; int get followingCount; bool get isFollowing; bool get isSelf;
/// Create a copy of PublicProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublicProfileModelCopyWith<PublicProfileModel> get copyWith => _$PublicProfileModelCopyWithImpl<PublicProfileModel>(this as PublicProfileModel, _$identity);

  /// Serializes this PublicProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublicProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing)&&(identical(other.isSelf, isSelf) || other.isSelf == isSelf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,avatarUrl,coverUrl,bio,city,country,followersCount,followingCount,isFollowing,isSelf);

@override
String toString() {
  return 'PublicProfileModel(id: $id, name: $name, username: $username, avatarUrl: $avatarUrl, coverUrl: $coverUrl, bio: $bio, city: $city, country: $country, followersCount: $followersCount, followingCount: $followingCount, isFollowing: $isFollowing, isSelf: $isSelf)';
}


}

/// @nodoc
abstract mixin class $PublicProfileModelCopyWith<$Res>  {
  factory $PublicProfileModelCopyWith(PublicProfileModel value, $Res Function(PublicProfileModel) _then) = _$PublicProfileModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? username, String? avatarUrl, String? coverUrl, String? bio, String? city, String? country, int followersCount, int followingCount, bool isFollowing, bool isSelf
});




}
/// @nodoc
class _$PublicProfileModelCopyWithImpl<$Res>
    implements $PublicProfileModelCopyWith<$Res> {
  _$PublicProfileModelCopyWithImpl(this._self, this._then);

  final PublicProfileModel _self;
  final $Res Function(PublicProfileModel) _then;

/// Create a copy of PublicProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? username = freezed,Object? avatarUrl = freezed,Object? coverUrl = freezed,Object? bio = freezed,Object? city = freezed,Object? country = freezed,Object? followersCount = null,Object? followingCount = null,Object? isFollowing = null,Object? isSelf = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,isSelf: null == isSelf ? _self.isSelf : isSelf // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PublicProfileModel].
extension PublicProfileModelPatterns on PublicProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublicProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublicProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublicProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _PublicProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublicProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _PublicProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? username,  String? avatarUrl,  String? coverUrl,  String? bio,  String? city,  String? country,  int followersCount,  int followingCount,  bool isFollowing,  bool isSelf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublicProfileModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.avatarUrl,_that.coverUrl,_that.bio,_that.city,_that.country,_that.followersCount,_that.followingCount,_that.isFollowing,_that.isSelf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? username,  String? avatarUrl,  String? coverUrl,  String? bio,  String? city,  String? country,  int followersCount,  int followingCount,  bool isFollowing,  bool isSelf)  $default,) {final _that = this;
switch (_that) {
case _PublicProfileModel():
return $default(_that.id,_that.name,_that.username,_that.avatarUrl,_that.coverUrl,_that.bio,_that.city,_that.country,_that.followersCount,_that.followingCount,_that.isFollowing,_that.isSelf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? username,  String? avatarUrl,  String? coverUrl,  String? bio,  String? city,  String? country,  int followersCount,  int followingCount,  bool isFollowing,  bool isSelf)?  $default,) {final _that = this;
switch (_that) {
case _PublicProfileModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.avatarUrl,_that.coverUrl,_that.bio,_that.city,_that.country,_that.followersCount,_that.followingCount,_that.isFollowing,_that.isSelf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublicProfileModel implements PublicProfileModel {
   _PublicProfileModel({required this.id, required this.name, this.username, this.avatarUrl, this.coverUrl, this.bio, this.city, this.country, required this.followersCount, required this.followingCount, required this.isFollowing, required this.isSelf});
  factory _PublicProfileModel.fromJson(Map<String, dynamic> json) => _$PublicProfileModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? username;
@override final  String? avatarUrl;
@override final  String? coverUrl;
@override final  String? bio;
@override final  String? city;
@override final  String? country;
@override final  int followersCount;
@override final  int followingCount;
@override final  bool isFollowing;
@override final  bool isSelf;

/// Create a copy of PublicProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublicProfileModelCopyWith<_PublicProfileModel> get copyWith => __$PublicProfileModelCopyWithImpl<_PublicProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublicProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublicProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing)&&(identical(other.isSelf, isSelf) || other.isSelf == isSelf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,avatarUrl,coverUrl,bio,city,country,followersCount,followingCount,isFollowing,isSelf);

@override
String toString() {
  return 'PublicProfileModel(id: $id, name: $name, username: $username, avatarUrl: $avatarUrl, coverUrl: $coverUrl, bio: $bio, city: $city, country: $country, followersCount: $followersCount, followingCount: $followingCount, isFollowing: $isFollowing, isSelf: $isSelf)';
}


}

/// @nodoc
abstract mixin class _$PublicProfileModelCopyWith<$Res> implements $PublicProfileModelCopyWith<$Res> {
  factory _$PublicProfileModelCopyWith(_PublicProfileModel value, $Res Function(_PublicProfileModel) _then) = __$PublicProfileModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? username, String? avatarUrl, String? coverUrl, String? bio, String? city, String? country, int followersCount, int followingCount, bool isFollowing, bool isSelf
});




}
/// @nodoc
class __$PublicProfileModelCopyWithImpl<$Res>
    implements _$PublicProfileModelCopyWith<$Res> {
  __$PublicProfileModelCopyWithImpl(this._self, this._then);

  final _PublicProfileModel _self;
  final $Res Function(_PublicProfileModel) _then;

/// Create a copy of PublicProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? username = freezed,Object? avatarUrl = freezed,Object? coverUrl = freezed,Object? bio = freezed,Object? city = freezed,Object? country = freezed,Object? followersCount = null,Object? followingCount = null,Object? isFollowing = null,Object? isSelf = null,}) {
  return _then(_PublicProfileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,isSelf: null == isSelf ? _self.isSelf : isSelf // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FollowStatusModel {

 bool get following;
/// Create a copy of FollowStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FollowStatusModelCopyWith<FollowStatusModel> get copyWith => _$FollowStatusModelCopyWithImpl<FollowStatusModel>(this as FollowStatusModel, _$identity);

  /// Serializes this FollowStatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FollowStatusModel&&(identical(other.following, following) || other.following == following));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,following);

@override
String toString() {
  return 'FollowStatusModel(following: $following)';
}


}

/// @nodoc
abstract mixin class $FollowStatusModelCopyWith<$Res>  {
  factory $FollowStatusModelCopyWith(FollowStatusModel value, $Res Function(FollowStatusModel) _then) = _$FollowStatusModelCopyWithImpl;
@useResult
$Res call({
 bool following
});




}
/// @nodoc
class _$FollowStatusModelCopyWithImpl<$Res>
    implements $FollowStatusModelCopyWith<$Res> {
  _$FollowStatusModelCopyWithImpl(this._self, this._then);

  final FollowStatusModel _self;
  final $Res Function(FollowStatusModel) _then;

/// Create a copy of FollowStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? following = null,}) {
  return _then(_self.copyWith(
following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FollowStatusModel].
extension FollowStatusModelPatterns on FollowStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FollowStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FollowStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FollowStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _FollowStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FollowStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _FollowStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool following)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FollowStatusModel() when $default != null:
return $default(_that.following);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool following)  $default,) {final _that = this;
switch (_that) {
case _FollowStatusModel():
return $default(_that.following);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool following)?  $default,) {final _that = this;
switch (_that) {
case _FollowStatusModel() when $default != null:
return $default(_that.following);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FollowStatusModel implements FollowStatusModel {
   _FollowStatusModel({required this.following});
  factory _FollowStatusModel.fromJson(Map<String, dynamic> json) => _$FollowStatusModelFromJson(json);

@override final  bool following;

/// Create a copy of FollowStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowStatusModelCopyWith<_FollowStatusModel> get copyWith => __$FollowStatusModelCopyWithImpl<_FollowStatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FollowStatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowStatusModel&&(identical(other.following, following) || other.following == following));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,following);

@override
String toString() {
  return 'FollowStatusModel(following: $following)';
}


}

/// @nodoc
abstract mixin class _$FollowStatusModelCopyWith<$Res> implements $FollowStatusModelCopyWith<$Res> {
  factory _$FollowStatusModelCopyWith(_FollowStatusModel value, $Res Function(_FollowStatusModel) _then) = __$FollowStatusModelCopyWithImpl;
@override @useResult
$Res call({
 bool following
});




}
/// @nodoc
class __$FollowStatusModelCopyWithImpl<$Res>
    implements _$FollowStatusModelCopyWith<$Res> {
  __$FollowStatusModelCopyWithImpl(this._self, this._then);

  final _FollowStatusModel _self;
  final $Res Function(_FollowStatusModel) _then;

/// Create a copy of FollowStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? following = null,}) {
  return _then(_FollowStatusModel(
following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
