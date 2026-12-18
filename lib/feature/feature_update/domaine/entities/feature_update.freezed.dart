// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feature_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeatureUpdate {

 String get id; String get title; String get description; bool get isRequired;
/// Create a copy of FeatureUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeatureUpdateCopyWith<FeatureUpdate> get copyWith => _$FeatureUpdateCopyWithImpl<FeatureUpdate>(this as FeatureUpdate, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeatureUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,isRequired);

@override
String toString() {
  return 'FeatureUpdate(id: $id, title: $title, description: $description, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class $FeatureUpdateCopyWith<$Res>  {
  factory $FeatureUpdateCopyWith(FeatureUpdate value, $Res Function(FeatureUpdate) _then) = _$FeatureUpdateCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, bool isRequired
});




}
/// @nodoc
class _$FeatureUpdateCopyWithImpl<$Res>
    implements $FeatureUpdateCopyWith<$Res> {
  _$FeatureUpdateCopyWithImpl(this._self, this._then);

  final FeatureUpdate _self;
  final $Res Function(FeatureUpdate) _then;

/// Create a copy of FeatureUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? isRequired = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FeatureUpdate].
extension FeatureUpdatePatterns on FeatureUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeatureUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeatureUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeatureUpdate value)  $default,){
final _that = this;
switch (_that) {
case _FeatureUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeatureUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _FeatureUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  bool isRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeatureUpdate() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.isRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  bool isRequired)  $default,) {final _that = this;
switch (_that) {
case _FeatureUpdate():
return $default(_that.id,_that.title,_that.description,_that.isRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  bool isRequired)?  $default,) {final _that = this;
switch (_that) {
case _FeatureUpdate() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.isRequired);case _:
  return null;

}
}

}

/// @nodoc


class _FeatureUpdate implements FeatureUpdate {
  const _FeatureUpdate({required this.id, required this.title, required this.description, required this.isRequired});
  

@override final  String id;
@override final  String title;
@override final  String description;
@override final  bool isRequired;

/// Create a copy of FeatureUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeatureUpdateCopyWith<_FeatureUpdate> get copyWith => __$FeatureUpdateCopyWithImpl<_FeatureUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeatureUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,isRequired);

@override
String toString() {
  return 'FeatureUpdate(id: $id, title: $title, description: $description, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class _$FeatureUpdateCopyWith<$Res> implements $FeatureUpdateCopyWith<$Res> {
  factory _$FeatureUpdateCopyWith(_FeatureUpdate value, $Res Function(_FeatureUpdate) _then) = __$FeatureUpdateCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, bool isRequired
});




}
/// @nodoc
class __$FeatureUpdateCopyWithImpl<$Res>
    implements _$FeatureUpdateCopyWith<$Res> {
  __$FeatureUpdateCopyWithImpl(this._self, this._then);

  final _FeatureUpdate _self;
  final $Res Function(_FeatureUpdate) _then;

/// Create a copy of FeatureUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? isRequired = null,}) {
  return _then(_FeatureUpdate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
