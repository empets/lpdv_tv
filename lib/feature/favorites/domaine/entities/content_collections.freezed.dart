// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_collections.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContentCollections {

 bool get favorite; bool get watchLater; List<String> get playlistIds;
/// Create a copy of ContentCollections
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentCollectionsCopyWith<ContentCollections> get copyWith => _$ContentCollectionsCopyWithImpl<ContentCollections>(this as ContentCollections, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentCollections&&(identical(other.favorite, favorite) || other.favorite == favorite)&&(identical(other.watchLater, watchLater) || other.watchLater == watchLater)&&const DeepCollectionEquality().equals(other.playlistIds, playlistIds));
}


@override
int get hashCode => Object.hash(runtimeType,favorite,watchLater,const DeepCollectionEquality().hash(playlistIds));

@override
String toString() {
  return 'ContentCollections(favorite: $favorite, watchLater: $watchLater, playlistIds: $playlistIds)';
}


}

/// @nodoc
abstract mixin class $ContentCollectionsCopyWith<$Res>  {
  factory $ContentCollectionsCopyWith(ContentCollections value, $Res Function(ContentCollections) _then) = _$ContentCollectionsCopyWithImpl;
@useResult
$Res call({
 bool favorite, bool watchLater, List<String> playlistIds
});




}
/// @nodoc
class _$ContentCollectionsCopyWithImpl<$Res>
    implements $ContentCollectionsCopyWith<$Res> {
  _$ContentCollectionsCopyWithImpl(this._self, this._then);

  final ContentCollections _self;
  final $Res Function(ContentCollections) _then;

/// Create a copy of ContentCollections
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favorite = null,Object? watchLater = null,Object? playlistIds = null,}) {
  return _then(_self.copyWith(
favorite: null == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as bool,watchLater: null == watchLater ? _self.watchLater : watchLater // ignore: cast_nullable_to_non_nullable
as bool,playlistIds: null == playlistIds ? _self.playlistIds : playlistIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentCollections].
extension ContentCollectionsPatterns on ContentCollections {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentCollections value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentCollections() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentCollections value)  $default,){
final _that = this;
switch (_that) {
case _ContentCollections():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentCollections value)?  $default,){
final _that = this;
switch (_that) {
case _ContentCollections() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool favorite,  bool watchLater,  List<String> playlistIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentCollections() when $default != null:
return $default(_that.favorite,_that.watchLater,_that.playlistIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool favorite,  bool watchLater,  List<String> playlistIds)  $default,) {final _that = this;
switch (_that) {
case _ContentCollections():
return $default(_that.favorite,_that.watchLater,_that.playlistIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool favorite,  bool watchLater,  List<String> playlistIds)?  $default,) {final _that = this;
switch (_that) {
case _ContentCollections() when $default != null:
return $default(_that.favorite,_that.watchLater,_that.playlistIds);case _:
  return null;

}
}

}

/// @nodoc


class _ContentCollections implements ContentCollections {
   _ContentCollections({required this.favorite, required this.watchLater, required final  List<String> playlistIds}): _playlistIds = playlistIds;
  

@override final  bool favorite;
@override final  bool watchLater;
 final  List<String> _playlistIds;
@override List<String> get playlistIds {
  if (_playlistIds is EqualUnmodifiableListView) return _playlistIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playlistIds);
}


/// Create a copy of ContentCollections
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentCollectionsCopyWith<_ContentCollections> get copyWith => __$ContentCollectionsCopyWithImpl<_ContentCollections>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentCollections&&(identical(other.favorite, favorite) || other.favorite == favorite)&&(identical(other.watchLater, watchLater) || other.watchLater == watchLater)&&const DeepCollectionEquality().equals(other._playlistIds, _playlistIds));
}


@override
int get hashCode => Object.hash(runtimeType,favorite,watchLater,const DeepCollectionEquality().hash(_playlistIds));

@override
String toString() {
  return 'ContentCollections(favorite: $favorite, watchLater: $watchLater, playlistIds: $playlistIds)';
}


}

/// @nodoc
abstract mixin class _$ContentCollectionsCopyWith<$Res> implements $ContentCollectionsCopyWith<$Res> {
  factory _$ContentCollectionsCopyWith(_ContentCollections value, $Res Function(_ContentCollections) _then) = __$ContentCollectionsCopyWithImpl;
@override @useResult
$Res call({
 bool favorite, bool watchLater, List<String> playlistIds
});




}
/// @nodoc
class __$ContentCollectionsCopyWithImpl<$Res>
    implements _$ContentCollectionsCopyWith<$Res> {
  __$ContentCollectionsCopyWithImpl(this._self, this._then);

  final _ContentCollections _self;
  final $Res Function(_ContentCollections) _then;

/// Create a copy of ContentCollections
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favorite = null,Object? watchLater = null,Object? playlistIds = null,}) {
  return _then(_ContentCollections(
favorite: null == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as bool,watchLater: null == watchLater ? _self.watchLater : watchLater // ignore: cast_nullable_to_non_nullable
as bool,playlistIds: null == playlistIds ? _self._playlistIds : playlistIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$FavoriteToggle {

 bool get on;
/// Create a copy of FavoriteToggle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteToggleCopyWith<FavoriteToggle> get copyWith => _$FavoriteToggleCopyWithImpl<FavoriteToggle>(this as FavoriteToggle, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteToggle&&(identical(other.on, on) || other.on == on));
}


@override
int get hashCode => Object.hash(runtimeType,on);

@override
String toString() {
  return 'FavoriteToggle(on: $on)';
}


}

/// @nodoc
abstract mixin class $FavoriteToggleCopyWith<$Res>  {
  factory $FavoriteToggleCopyWith(FavoriteToggle value, $Res Function(FavoriteToggle) _then) = _$FavoriteToggleCopyWithImpl;
@useResult
$Res call({
 bool on
});




}
/// @nodoc
class _$FavoriteToggleCopyWithImpl<$Res>
    implements $FavoriteToggleCopyWith<$Res> {
  _$FavoriteToggleCopyWithImpl(this._self, this._then);

  final FavoriteToggle _self;
  final $Res Function(FavoriteToggle) _then;

/// Create a copy of FavoriteToggle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? on = null,}) {
  return _then(_self.copyWith(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoriteToggle].
extension FavoriteTogglePatterns on FavoriteToggle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteToggle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteToggle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteToggle value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteToggle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteToggle value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteToggle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool on)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteToggle() when $default != null:
return $default(_that.on);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool on)  $default,) {final _that = this;
switch (_that) {
case _FavoriteToggle():
return $default(_that.on);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool on)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteToggle() when $default != null:
return $default(_that.on);case _:
  return null;

}
}

}

/// @nodoc


class _FavoriteToggle implements FavoriteToggle {
   _FavoriteToggle({required this.on});
  

@override final  bool on;

/// Create a copy of FavoriteToggle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteToggleCopyWith<_FavoriteToggle> get copyWith => __$FavoriteToggleCopyWithImpl<_FavoriteToggle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteToggle&&(identical(other.on, on) || other.on == on));
}


@override
int get hashCode => Object.hash(runtimeType,on);

@override
String toString() {
  return 'FavoriteToggle(on: $on)';
}


}

/// @nodoc
abstract mixin class _$FavoriteToggleCopyWith<$Res> implements $FavoriteToggleCopyWith<$Res> {
  factory _$FavoriteToggleCopyWith(_FavoriteToggle value, $Res Function(_FavoriteToggle) _then) = __$FavoriteToggleCopyWithImpl;
@override @useResult
$Res call({
 bool on
});




}
/// @nodoc
class __$FavoriteToggleCopyWithImpl<$Res>
    implements _$FavoriteToggleCopyWith<$Res> {
  __$FavoriteToggleCopyWithImpl(this._self, this._then);

  final _FavoriteToggle _self;
  final $Res Function(_FavoriteToggle) _then;

/// Create a copy of FavoriteToggle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? on = null,}) {
  return _then(_FavoriteToggle(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
