// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingPlanDetail {

 String get id; String get slug; String get title; String? get description; int get durationDays; List<ReadingPlanDay> get days; ReadingPlanProgress? get userProgress;
/// Create a copy of ReadingPlanDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanDetailCopyWith<ReadingPlanDetail> get copyWith => _$ReadingPlanDetailCopyWithImpl<ReadingPlanDetail>(this as ReadingPlanDetail, _$identity);

  /// Serializes this ReadingPlanDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&const DeepCollectionEquality().equals(other.days, days)&&(identical(other.userProgress, userProgress) || other.userProgress == userProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,const DeepCollectionEquality().hash(days),userProgress);

@override
String toString() {
  return 'ReadingPlanDetail(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, days: $days, userProgress: $userProgress)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanDetailCopyWith<$Res>  {
  factory $ReadingPlanDetailCopyWith(ReadingPlanDetail value, $Res Function(ReadingPlanDetail) _then) = _$ReadingPlanDetailCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String title, String? description, int durationDays, List<ReadingPlanDay> days, ReadingPlanProgress? userProgress
});


$ReadingPlanProgressCopyWith<$Res>? get userProgress;

}
/// @nodoc
class _$ReadingPlanDetailCopyWithImpl<$Res>
    implements $ReadingPlanDetailCopyWith<$Res> {
  _$ReadingPlanDetailCopyWithImpl(this._self, this._then);

  final ReadingPlanDetail _self;
  final $Res Function(ReadingPlanDetail) _then;

/// Create a copy of ReadingPlanDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? description = freezed,Object? durationDays = null,Object? days = null,Object? userProgress = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanDay>,userProgress: freezed == userProgress ? _self.userProgress : userProgress // ignore: cast_nullable_to_non_nullable
as ReadingPlanProgress?,
  ));
}
/// Create a copy of ReadingPlanDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanProgressCopyWith<$Res>? get userProgress {
    if (_self.userProgress == null) {
    return null;
  }

  return $ReadingPlanProgressCopyWith<$Res>(_self.userProgress!, (value) {
    return _then(_self.copyWith(userProgress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingPlanDetail].
extension ReadingPlanDetailPatterns on ReadingPlanDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanDetail value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String? description,  int durationDays,  List<ReadingPlanDay> days,  ReadingPlanProgress? userProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanDetail() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.days,_that.userProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String? description,  int durationDays,  List<ReadingPlanDay> days,  ReadingPlanProgress? userProgress)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDetail():
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.days,_that.userProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String title,  String? description,  int durationDays,  List<ReadingPlanDay> days,  ReadingPlanProgress? userProgress)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDetail() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.days,_that.userProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanDetail implements ReadingPlanDetail {
   _ReadingPlanDetail({required this.id, required this.slug, required this.title, this.description, this.durationDays = 0, final  List<ReadingPlanDay> days = const <ReadingPlanDay>[], this.userProgress}): _days = days;
  factory _ReadingPlanDetail.fromJson(Map<String, dynamic> json) => _$ReadingPlanDetailFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String title;
@override final  String? description;
@override@JsonKey() final  int durationDays;
 final  List<ReadingPlanDay> _days;
@override@JsonKey() List<ReadingPlanDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  ReadingPlanProgress? userProgress;

/// Create a copy of ReadingPlanDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanDetailCopyWith<_ReadingPlanDetail> get copyWith => __$ReadingPlanDetailCopyWithImpl<_ReadingPlanDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&const DeepCollectionEquality().equals(other._days, _days)&&(identical(other.userProgress, userProgress) || other.userProgress == userProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,const DeepCollectionEquality().hash(_days),userProgress);

@override
String toString() {
  return 'ReadingPlanDetail(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, days: $days, userProgress: $userProgress)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanDetailCopyWith<$Res> implements $ReadingPlanDetailCopyWith<$Res> {
  factory _$ReadingPlanDetailCopyWith(_ReadingPlanDetail value, $Res Function(_ReadingPlanDetail) _then) = __$ReadingPlanDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String title, String? description, int durationDays, List<ReadingPlanDay> days, ReadingPlanProgress? userProgress
});


@override $ReadingPlanProgressCopyWith<$Res>? get userProgress;

}
/// @nodoc
class __$ReadingPlanDetailCopyWithImpl<$Res>
    implements _$ReadingPlanDetailCopyWith<$Res> {
  __$ReadingPlanDetailCopyWithImpl(this._self, this._then);

  final _ReadingPlanDetail _self;
  final $Res Function(_ReadingPlanDetail) _then;

/// Create a copy of ReadingPlanDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? description = freezed,Object? durationDays = null,Object? days = null,Object? userProgress = freezed,}) {
  return _then(_ReadingPlanDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanDay>,userProgress: freezed == userProgress ? _self.userProgress : userProgress // ignore: cast_nullable_to_non_nullable
as ReadingPlanProgress?,
  ));
}

/// Create a copy of ReadingPlanDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanProgressCopyWith<$Res>? get userProgress {
    if (_self.userProgress == null) {
    return null;
  }

  return $ReadingPlanProgressCopyWith<$Res>(_self.userProgress!, (value) {
    return _then(_self.copyWith(userProgress: value));
  });
}
}

// dart format on
