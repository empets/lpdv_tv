// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_collections_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentCollectionsModel {

 bool? get favorite; bool? get watchLater; List<String>? get playlistIds;
/// Create a copy of ContentCollectionsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentCollectionsModelCopyWith<ContentCollectionsModel> get copyWith => _$ContentCollectionsModelCopyWithImpl<ContentCollectionsModel>(this as ContentCollectionsModel, _$identity);

  /// Serializes this ContentCollectionsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentCollectionsModel&&(identical(other.favorite, favorite) || other.favorite == favorite)&&(identical(other.watchLater, watchLater) || other.watchLater == watchLater)&&const DeepCollectionEquality().equals(other.playlistIds, playlistIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,favorite,watchLater,const DeepCollectionEquality().hash(playlistIds));

@override
String toString() {
  return 'ContentCollectionsModel(favorite: $favorite, watchLater: $watchLater, playlistIds: $playlistIds)';
}


}

/// @nodoc
abstract mixin class $ContentCollectionsModelCopyWith<$Res>  {
  factory $ContentCollectionsModelCopyWith(ContentCollectionsModel value, $Res Function(ContentCollectionsModel) _then) = _$ContentCollectionsModelCopyWithImpl;
@useResult
$Res call({
 bool? favorite, bool? watchLater, List<String>? playlistIds
});




}
/// @nodoc
class _$ContentCollectionsModelCopyWithImpl<$Res>
    implements $ContentCollectionsModelCopyWith<$Res> {
  _$ContentCollectionsModelCopyWithImpl(this._self, this._then);

  final ContentCollectionsModel _self;
  final $Res Function(ContentCollectionsModel) _then;

/// Create a copy of ContentCollectionsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favorite = freezed,Object? watchLater = freezed,Object? playlistIds = freezed,}) {
  return _then(_self.copyWith(
favorite: freezed == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as bool?,watchLater: freezed == watchLater ? _self.watchLater : watchLater // ignore: cast_nullable_to_non_nullable
as bool?,playlistIds: freezed == playlistIds ? _self.playlistIds : playlistIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentCollectionsModel].
extension ContentCollectionsModelPatterns on ContentCollectionsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentCollectionsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentCollectionsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentCollectionsModel value)  $default,){
final _that = this;
switch (_that) {
case _ContentCollectionsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentCollectionsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ContentCollectionsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? favorite,  bool? watchLater,  List<String>? playlistIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentCollectionsModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? favorite,  bool? watchLater,  List<String>? playlistIds)  $default,) {final _that = this;
switch (_that) {
case _ContentCollectionsModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? favorite,  bool? watchLater,  List<String>? playlistIds)?  $default,) {final _that = this;
switch (_that) {
case _ContentCollectionsModel() when $default != null:
return $default(_that.favorite,_that.watchLater,_that.playlistIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentCollectionsModel implements ContentCollectionsModel {
   _ContentCollectionsModel({this.favorite, this.watchLater, final  List<String>? playlistIds}): _playlistIds = playlistIds;
  factory _ContentCollectionsModel.fromJson(Map<String, dynamic> json) => _$ContentCollectionsModelFromJson(json);

@override final  bool? favorite;
@override final  bool? watchLater;
 final  List<String>? _playlistIds;
@override List<String>? get playlistIds {
  final value = _playlistIds;
  if (value == null) return null;
  if (_playlistIds is EqualUnmodifiableListView) return _playlistIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ContentCollectionsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentCollectionsModelCopyWith<_ContentCollectionsModel> get copyWith => __$ContentCollectionsModelCopyWithImpl<_ContentCollectionsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentCollectionsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentCollectionsModel&&(identical(other.favorite, favorite) || other.favorite == favorite)&&(identical(other.watchLater, watchLater) || other.watchLater == watchLater)&&const DeepCollectionEquality().equals(other._playlistIds, _playlistIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,favorite,watchLater,const DeepCollectionEquality().hash(_playlistIds));

@override
String toString() {
  return 'ContentCollectionsModel(favorite: $favorite, watchLater: $watchLater, playlistIds: $playlistIds)';
}


}

/// @nodoc
abstract mixin class _$ContentCollectionsModelCopyWith<$Res> implements $ContentCollectionsModelCopyWith<$Res> {
  factory _$ContentCollectionsModelCopyWith(_ContentCollectionsModel value, $Res Function(_ContentCollectionsModel) _then) = __$ContentCollectionsModelCopyWithImpl;
@override @useResult
$Res call({
 bool? favorite, bool? watchLater, List<String>? playlistIds
});




}
/// @nodoc
class __$ContentCollectionsModelCopyWithImpl<$Res>
    implements _$ContentCollectionsModelCopyWith<$Res> {
  __$ContentCollectionsModelCopyWithImpl(this._self, this._then);

  final _ContentCollectionsModel _self;
  final $Res Function(_ContentCollectionsModel) _then;

/// Create a copy of ContentCollectionsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favorite = freezed,Object? watchLater = freezed,Object? playlistIds = freezed,}) {
  return _then(_ContentCollectionsModel(
favorite: freezed == favorite ? _self.favorite : favorite // ignore: cast_nullable_to_non_nullable
as bool?,watchLater: freezed == watchLater ? _self.watchLater : watchLater // ignore: cast_nullable_to_non_nullable
as bool?,playlistIds: freezed == playlistIds ? _self._playlistIds : playlistIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$FavoriteToggleModel {

 bool? get on;
/// Create a copy of FavoriteToggleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteToggleModelCopyWith<FavoriteToggleModel> get copyWith => _$FavoriteToggleModelCopyWithImpl<FavoriteToggleModel>(this as FavoriteToggleModel, _$identity);

  /// Serializes this FavoriteToggleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteToggleModel&&(identical(other.on, on) || other.on == on));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,on);

@override
String toString() {
  return 'FavoriteToggleModel(on: $on)';
}


}

/// @nodoc
abstract mixin class $FavoriteToggleModelCopyWith<$Res>  {
  factory $FavoriteToggleModelCopyWith(FavoriteToggleModel value, $Res Function(FavoriteToggleModel) _then) = _$FavoriteToggleModelCopyWithImpl;
@useResult
$Res call({
 bool? on
});




}
/// @nodoc
class _$FavoriteToggleModelCopyWithImpl<$Res>
    implements $FavoriteToggleModelCopyWith<$Res> {
  _$FavoriteToggleModelCopyWithImpl(this._self, this._then);

  final FavoriteToggleModel _self;
  final $Res Function(FavoriteToggleModel) _then;

/// Create a copy of FavoriteToggleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? on = freezed,}) {
  return _then(_self.copyWith(
on: freezed == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoriteToggleModel].
extension FavoriteToggleModelPatterns on FavoriteToggleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteToggleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteToggleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteToggleModel value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteToggleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteToggleModel value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteToggleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? on)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteToggleModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? on)  $default,) {final _that = this;
switch (_that) {
case _FavoriteToggleModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? on)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteToggleModel() when $default != null:
return $default(_that.on);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavoriteToggleModel implements FavoriteToggleModel {
   _FavoriteToggleModel({this.on});
  factory _FavoriteToggleModel.fromJson(Map<String, dynamic> json) => _$FavoriteToggleModelFromJson(json);

@override final  bool? on;

/// Create a copy of FavoriteToggleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteToggleModelCopyWith<_FavoriteToggleModel> get copyWith => __$FavoriteToggleModelCopyWithImpl<_FavoriteToggleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoriteToggleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteToggleModel&&(identical(other.on, on) || other.on == on));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,on);

@override
String toString() {
  return 'FavoriteToggleModel(on: $on)';
}


}

/// @nodoc
abstract mixin class _$FavoriteToggleModelCopyWith<$Res> implements $FavoriteToggleModelCopyWith<$Res> {
  factory _$FavoriteToggleModelCopyWith(_FavoriteToggleModel value, $Res Function(_FavoriteToggleModel) _then) = __$FavoriteToggleModelCopyWithImpl;
@override @useResult
$Res call({
 bool? on
});




}
/// @nodoc
class __$FavoriteToggleModelCopyWithImpl<$Res>
    implements _$FavoriteToggleModelCopyWith<$Res> {
  __$FavoriteToggleModelCopyWithImpl(this._self, this._then);

  final _FavoriteToggleModel _self;
  final $Res Function(_FavoriteToggleModel) _then;

/// Create a copy of FavoriteToggleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? on = freezed,}) {
  return _then(_FavoriteToggleModel(
on: freezed == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
