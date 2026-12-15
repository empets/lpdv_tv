// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_chat_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LiveChatMessageModel {

 String get id; String get liveId; String get userId; String get userName; String get body; String get createdAt;
/// Create a copy of LiveChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveChatMessageModelCopyWith<LiveChatMessageModel> get copyWith => _$LiveChatMessageModelCopyWithImpl<LiveChatMessageModel>(this as LiveChatMessageModel, _$identity);

  /// Serializes this LiveChatMessageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveChatMessageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.liveId, liveId) || other.liveId == liveId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,liveId,userId,userName,body,createdAt);

@override
String toString() {
  return 'LiveChatMessageModel(id: $id, liveId: $liveId, userId: $userId, userName: $userName, body: $body, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $LiveChatMessageModelCopyWith<$Res>  {
  factory $LiveChatMessageModelCopyWith(LiveChatMessageModel value, $Res Function(LiveChatMessageModel) _then) = _$LiveChatMessageModelCopyWithImpl;
@useResult
$Res call({
 String id, String liveId, String userId, String userName, String body, String createdAt
});




}
/// @nodoc
class _$LiveChatMessageModelCopyWithImpl<$Res>
    implements $LiveChatMessageModelCopyWith<$Res> {
  _$LiveChatMessageModelCopyWithImpl(this._self, this._then);

  final LiveChatMessageModel _self;
  final $Res Function(LiveChatMessageModel) _then;

/// Create a copy of LiveChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? liveId = null,Object? userId = null,Object? userName = null,Object? body = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,liveId: null == liveId ? _self.liveId : liveId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveChatMessageModel].
extension LiveChatMessageModelPatterns on LiveChatMessageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveChatMessageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveChatMessageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveChatMessageModel value)  $default,){
final _that = this;
switch (_that) {
case _LiveChatMessageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveChatMessageModel value)?  $default,){
final _that = this;
switch (_that) {
case _LiveChatMessageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String liveId,  String userId,  String userName,  String body,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveChatMessageModel() when $default != null:
return $default(_that.id,_that.liveId,_that.userId,_that.userName,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String liveId,  String userId,  String userName,  String body,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _LiveChatMessageModel():
return $default(_that.id,_that.liveId,_that.userId,_that.userName,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String liveId,  String userId,  String userName,  String body,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LiveChatMessageModel() when $default != null:
return $default(_that.id,_that.liveId,_that.userId,_that.userName,_that.body,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveChatMessageModel implements LiveChatMessageModel {
   _LiveChatMessageModel({required this.id, required this.liveId, required this.userId, required this.userName, required this.body, required this.createdAt});
  factory _LiveChatMessageModel.fromJson(Map<String, dynamic> json) => _$LiveChatMessageModelFromJson(json);

@override final  String id;
@override final  String liveId;
@override final  String userId;
@override final  String userName;
@override final  String body;
@override final  String createdAt;

/// Create a copy of LiveChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveChatMessageModelCopyWith<_LiveChatMessageModel> get copyWith => __$LiveChatMessageModelCopyWithImpl<_LiveChatMessageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveChatMessageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveChatMessageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.liveId, liveId) || other.liveId == liveId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,liveId,userId,userName,body,createdAt);

@override
String toString() {
  return 'LiveChatMessageModel(id: $id, liveId: $liveId, userId: $userId, userName: $userName, body: $body, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$LiveChatMessageModelCopyWith<$Res> implements $LiveChatMessageModelCopyWith<$Res> {
  factory _$LiveChatMessageModelCopyWith(_LiveChatMessageModel value, $Res Function(_LiveChatMessageModel) _then) = __$LiveChatMessageModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String liveId, String userId, String userName, String body, String createdAt
});




}
/// @nodoc
class __$LiveChatMessageModelCopyWithImpl<$Res>
    implements _$LiveChatMessageModelCopyWith<$Res> {
  __$LiveChatMessageModelCopyWithImpl(this._self, this._then);

  final _LiveChatMessageModel _self;
  final $Res Function(_LiveChatMessageModel) _then;

/// Create a copy of LiveChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? liveId = null,Object? userId = null,Object? userName = null,Object? body = null,Object? createdAt = null,}) {
  return _then(_LiveChatMessageModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,liveId: null == liveId ? _self.liveId : liveId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
