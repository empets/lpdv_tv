// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feature_update_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeatureUpdateModel {

 String get id; String? get title; String? get description; bool? get isRequired;
/// Create a copy of FeatureUpdateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeatureUpdateModelCopyWith<FeatureUpdateModel> get copyWith => _$FeatureUpdateModelCopyWithImpl<FeatureUpdateModel>(this as FeatureUpdateModel, _$identity);

  /// Serializes this FeatureUpdateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeatureUpdateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,isRequired);

@override
String toString() {
  return 'FeatureUpdateModel(id: $id, title: $title, description: $description, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class $FeatureUpdateModelCopyWith<$Res>  {
  factory $FeatureUpdateModelCopyWith(FeatureUpdateModel value, $Res Function(FeatureUpdateModel) _then) = _$FeatureUpdateModelCopyWithImpl;
@useResult
$Res call({
 String id, String? title, String? description, bool? isRequired
});




}
/// @nodoc
class _$FeatureUpdateModelCopyWithImpl<$Res>
    implements $FeatureUpdateModelCopyWith<$Res> {
  _$FeatureUpdateModelCopyWithImpl(this._self, this._then);

  final FeatureUpdateModel _self;
  final $Res Function(FeatureUpdateModel) _then;

/// Create a copy of FeatureUpdateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? description = freezed,Object? isRequired = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isRequired: freezed == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeatureUpdateModel].
extension FeatureUpdateModelPatterns on FeatureUpdateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeatureUpdateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeatureUpdateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeatureUpdateModel value)  $default,){
final _that = this;
switch (_that) {
case _FeatureUpdateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeatureUpdateModel value)?  $default,){
final _that = this;
switch (_that) {
case _FeatureUpdateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? title,  String? description,  bool? isRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeatureUpdateModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? title,  String? description,  bool? isRequired)  $default,) {final _that = this;
switch (_that) {
case _FeatureUpdateModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? title,  String? description,  bool? isRequired)?  $default,) {final _that = this;
switch (_that) {
case _FeatureUpdateModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.isRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeatureUpdateModel implements FeatureUpdateModel {
   _FeatureUpdateModel({required this.id, this.title, this.description, this.isRequired});
  factory _FeatureUpdateModel.fromJson(Map<String, dynamic> json) => _$FeatureUpdateModelFromJson(json);

@override final  String id;
@override final  String? title;
@override final  String? description;
@override final  bool? isRequired;

/// Create a copy of FeatureUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeatureUpdateModelCopyWith<_FeatureUpdateModel> get copyWith => __$FeatureUpdateModelCopyWithImpl<_FeatureUpdateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeatureUpdateModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeatureUpdateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,isRequired);

@override
String toString() {
  return 'FeatureUpdateModel(id: $id, title: $title, description: $description, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class _$FeatureUpdateModelCopyWith<$Res> implements $FeatureUpdateModelCopyWith<$Res> {
  factory _$FeatureUpdateModelCopyWith(_FeatureUpdateModel value, $Res Function(_FeatureUpdateModel) _then) = __$FeatureUpdateModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String? title, String? description, bool? isRequired
});




}
/// @nodoc
class __$FeatureUpdateModelCopyWithImpl<$Res>
    implements _$FeatureUpdateModelCopyWith<$Res> {
  __$FeatureUpdateModelCopyWithImpl(this._self, this._then);

  final _FeatureUpdateModel _self;
  final $Res Function(_FeatureUpdateModel) _then;

/// Create a copy of FeatureUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? description = freezed,Object? isRequired = freezed,}) {
  return _then(_FeatureUpdateModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isRequired: freezed == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
