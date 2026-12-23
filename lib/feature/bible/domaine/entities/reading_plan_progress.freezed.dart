// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingPlanProgress {

 int get currentDay; List<int> get completedDays;
/// Create a copy of ReadingPlanProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanProgressCopyWith<ReadingPlanProgress> get copyWith => _$ReadingPlanProgressCopyWithImpl<ReadingPlanProgress>(this as ReadingPlanProgress, _$identity);

  /// Serializes this ReadingPlanProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanProgress&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&const DeepCollectionEquality().equals(other.completedDays, completedDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,const DeepCollectionEquality().hash(completedDays));

@override
String toString() {
  return 'ReadingPlanProgress(currentDay: $currentDay, completedDays: $completedDays)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanProgressCopyWith<$Res>  {
  factory $ReadingPlanProgressCopyWith(ReadingPlanProgress value, $Res Function(ReadingPlanProgress) _then) = _$ReadingPlanProgressCopyWithImpl;
@useResult
$Res call({
 int currentDay, List<int> completedDays
});




}
/// @nodoc
class _$ReadingPlanProgressCopyWithImpl<$Res>
    implements $ReadingPlanProgressCopyWith<$Res> {
  _$ReadingPlanProgressCopyWithImpl(this._self, this._then);

  final ReadingPlanProgress _self;
  final $Res Function(ReadingPlanProgress) _then;

/// Create a copy of ReadingPlanProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentDay = null,Object? completedDays = null,}) {
  return _then(_self.copyWith(
currentDay: null == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int,completedDays: null == completedDays ? _self.completedDays : completedDays // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanProgress].
extension ReadingPlanProgressPatterns on ReadingPlanProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanProgress value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanProgress value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentDay,  List<int> completedDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanProgress() when $default != null:
return $default(_that.currentDay,_that.completedDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentDay,  List<int> completedDays)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanProgress():
return $default(_that.currentDay,_that.completedDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentDay,  List<int> completedDays)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanProgress() when $default != null:
return $default(_that.currentDay,_that.completedDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanProgress implements ReadingPlanProgress {
   _ReadingPlanProgress({this.currentDay = 0, final  List<int> completedDays = const <int>[]}): _completedDays = completedDays;
  factory _ReadingPlanProgress.fromJson(Map<String, dynamic> json) => _$ReadingPlanProgressFromJson(json);

@override@JsonKey() final  int currentDay;
 final  List<int> _completedDays;
@override@JsonKey() List<int> get completedDays {
  if (_completedDays is EqualUnmodifiableListView) return _completedDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completedDays);
}


/// Create a copy of ReadingPlanProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanProgressCopyWith<_ReadingPlanProgress> get copyWith => __$ReadingPlanProgressCopyWithImpl<_ReadingPlanProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanProgress&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&const DeepCollectionEquality().equals(other._completedDays, _completedDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,const DeepCollectionEquality().hash(_completedDays));

@override
String toString() {
  return 'ReadingPlanProgress(currentDay: $currentDay, completedDays: $completedDays)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanProgressCopyWith<$Res> implements $ReadingPlanProgressCopyWith<$Res> {
  factory _$ReadingPlanProgressCopyWith(_ReadingPlanProgress value, $Res Function(_ReadingPlanProgress) _then) = __$ReadingPlanProgressCopyWithImpl;
@override @useResult
$Res call({
 int currentDay, List<int> completedDays
});




}
/// @nodoc
class __$ReadingPlanProgressCopyWithImpl<$Res>
    implements _$ReadingPlanProgressCopyWith<$Res> {
  __$ReadingPlanProgressCopyWithImpl(this._self, this._then);

  final _ReadingPlanProgress _self;
  final $Res Function(_ReadingPlanProgress) _then;

/// Create a copy of ReadingPlanProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentDay = null,Object? completedDays = null,}) {
  return _then(_ReadingPlanProgress(
currentDay: null == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int,completedDays: null == completedDays ? _self._completedDays : completedDays // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
