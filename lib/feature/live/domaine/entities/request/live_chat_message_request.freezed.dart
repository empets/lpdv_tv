// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_chat_message_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LiveChatMessageRequest {

 String get liveId; String get body;
/// Create a copy of LiveChatMessageRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveChatMessageRequestCopyWith<LiveChatMessageRequest> get copyWith => _$LiveChatMessageRequestCopyWithImpl<LiveChatMessageRequest>(this as LiveChatMessageRequest, _$identity);

  /// Serializes this LiveChatMessageRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveChatMessageRequest&&(identical(other.liveId, liveId) || other.liveId == liveId)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,liveId,body);

@override
String toString() {
  return 'LiveChatMessageRequest(liveId: $liveId, body: $body)';
}


}

/// @nodoc
abstract mixin class $LiveChatMessageRequestCopyWith<$Res>  {
  factory $LiveChatMessageRequestCopyWith(LiveChatMessageRequest value, $Res Function(LiveChatMessageRequest) _then) = _$LiveChatMessageRequestCopyWithImpl;
@useResult
$Res call({
 String liveId, String body
});




}
/// @nodoc
class _$LiveChatMessageRequestCopyWithImpl<$Res>
    implements $LiveChatMessageRequestCopyWith<$Res> {
  _$LiveChatMessageRequestCopyWithImpl(this._self, this._then);

  final LiveChatMessageRequest _self;
  final $Res Function(LiveChatMessageRequest) _then;

/// Create a copy of LiveChatMessageRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? liveId = null,Object? body = null,}) {
  return _then(_self.copyWith(
liveId: null == liveId ? _self.liveId : liveId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveChatMessageRequest].
extension LiveChatMessageRequestPatterns on LiveChatMessageRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveChatMessageRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveChatMessageRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveChatMessageRequest value)  $default,){
final _that = this;
switch (_that) {
case _LiveChatMessageRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveChatMessageRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LiveChatMessageRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String liveId,  String body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveChatMessageRequest() when $default != null:
return $default(_that.liveId,_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String liveId,  String body)  $default,) {final _that = this;
switch (_that) {
case _LiveChatMessageRequest():
return $default(_that.liveId,_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String liveId,  String body)?  $default,) {final _that = this;
switch (_that) {
case _LiveChatMessageRequest() when $default != null:
return $default(_that.liveId,_that.body);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LiveChatMessageRequest implements LiveChatMessageRequest {
   _LiveChatMessageRequest({required this.liveId, required this.body});
  factory _LiveChatMessageRequest.fromJson(Map<String, dynamic> json) => _$LiveChatMessageRequestFromJson(json);

@override final  String liveId;
@override final  String body;

/// Create a copy of LiveChatMessageRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveChatMessageRequestCopyWith<_LiveChatMessageRequest> get copyWith => __$LiveChatMessageRequestCopyWithImpl<_LiveChatMessageRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LiveChatMessageRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveChatMessageRequest&&(identical(other.liveId, liveId) || other.liveId == liveId)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,liveId,body);

@override
String toString() {
  return 'LiveChatMessageRequest(liveId: $liveId, body: $body)';
}


}

/// @nodoc
abstract mixin class _$LiveChatMessageRequestCopyWith<$Res> implements $LiveChatMessageRequestCopyWith<$Res> {
  factory _$LiveChatMessageRequestCopyWith(_LiveChatMessageRequest value, $Res Function(_LiveChatMessageRequest) _then) = __$LiveChatMessageRequestCopyWithImpl;
@override @useResult
$Res call({
 String liveId, String body
});




}
/// @nodoc
class __$LiveChatMessageRequestCopyWithImpl<$Res>
    implements _$LiveChatMessageRequestCopyWith<$Res> {
  __$LiveChatMessageRequestCopyWithImpl(this._self, this._then);

  final _LiveChatMessageRequest _self;
  final $Res Function(_LiveChatMessageRequest) _then;

/// Create a copy of LiveChatMessageRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? liveId = null,Object? body = null,}) {
  return _then(_LiveChatMessageRequest(
liveId: null == liveId ? _self.liveId : liveId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
