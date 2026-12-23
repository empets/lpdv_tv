// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReadingPlanDetailState {

 ApiState<ReadingPlanDetail> get detail; bool get isStarting; Set<int> get pendingDays; String? get actionError;
/// Create a copy of ReadingPlanDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanDetailStateCopyWith<ReadingPlanDetailState> get copyWith => _$ReadingPlanDetailStateCopyWithImpl<ReadingPlanDetailState>(this as ReadingPlanDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanDetailState&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.isStarting, isStarting) || other.isStarting == isStarting)&&const DeepCollectionEquality().equals(other.pendingDays, pendingDays)&&(identical(other.actionError, actionError) || other.actionError == actionError));
}


@override
int get hashCode => Object.hash(runtimeType,detail,isStarting,const DeepCollectionEquality().hash(pendingDays),actionError);

@override
String toString() {
  return 'ReadingPlanDetailState(detail: $detail, isStarting: $isStarting, pendingDays: $pendingDays, actionError: $actionError)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanDetailStateCopyWith<$Res>  {
  factory $ReadingPlanDetailStateCopyWith(ReadingPlanDetailState value, $Res Function(ReadingPlanDetailState) _then) = _$ReadingPlanDetailStateCopyWithImpl;
@useResult
$Res call({
 ApiState<ReadingPlanDetail> detail, bool isStarting, Set<int> pendingDays, String? actionError
});


$ApiStateCopyWith<ReadingPlanDetail, $Res> get detail;

}
/// @nodoc
class _$ReadingPlanDetailStateCopyWithImpl<$Res>
    implements $ReadingPlanDetailStateCopyWith<$Res> {
  _$ReadingPlanDetailStateCopyWithImpl(this._self, this._then);

  final ReadingPlanDetailState _self;
  final $Res Function(ReadingPlanDetailState) _then;

/// Create a copy of ReadingPlanDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? detail = null,Object? isStarting = null,Object? pendingDays = null,Object? actionError = freezed,}) {
  return _then(_self.copyWith(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as ApiState<ReadingPlanDetail>,isStarting: null == isStarting ? _self.isStarting : isStarting // ignore: cast_nullable_to_non_nullable
as bool,pendingDays: null == pendingDays ? _self.pendingDays : pendingDays // ignore: cast_nullable_to_non_nullable
as Set<int>,actionError: freezed == actionError ? _self.actionError : actionError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReadingPlanDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<ReadingPlanDetail, $Res> get detail {
  
  return $ApiStateCopyWith<ReadingPlanDetail, $Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingPlanDetailState].
extension ReadingPlanDetailStatePatterns on ReadingPlanDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanDetailState value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiState<ReadingPlanDetail> detail,  bool isStarting,  Set<int> pendingDays,  String? actionError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanDetailState() when $default != null:
return $default(_that.detail,_that.isStarting,_that.pendingDays,_that.actionError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiState<ReadingPlanDetail> detail,  bool isStarting,  Set<int> pendingDays,  String? actionError)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDetailState():
return $default(_that.detail,_that.isStarting,_that.pendingDays,_that.actionError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiState<ReadingPlanDetail> detail,  bool isStarting,  Set<int> pendingDays,  String? actionError)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDetailState() when $default != null:
return $default(_that.detail,_that.isStarting,_that.pendingDays,_that.actionError);case _:
  return null;

}
}

}

/// @nodoc


class _ReadingPlanDetailState implements ReadingPlanDetailState {
   _ReadingPlanDetailState({this.detail = const ApiState<ReadingPlanDetail>.initial(), this.isStarting = false, final  Set<int> pendingDays = const <int>{}, this.actionError}): _pendingDays = pendingDays;
  

@override@JsonKey() final  ApiState<ReadingPlanDetail> detail;
@override@JsonKey() final  bool isStarting;
 final  Set<int> _pendingDays;
@override@JsonKey() Set<int> get pendingDays {
  if (_pendingDays is EqualUnmodifiableSetView) return _pendingDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingDays);
}

@override final  String? actionError;

/// Create a copy of ReadingPlanDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanDetailStateCopyWith<_ReadingPlanDetailState> get copyWith => __$ReadingPlanDetailStateCopyWithImpl<_ReadingPlanDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanDetailState&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.isStarting, isStarting) || other.isStarting == isStarting)&&const DeepCollectionEquality().equals(other._pendingDays, _pendingDays)&&(identical(other.actionError, actionError) || other.actionError == actionError));
}


@override
int get hashCode => Object.hash(runtimeType,detail,isStarting,const DeepCollectionEquality().hash(_pendingDays),actionError);

@override
String toString() {
  return 'ReadingPlanDetailState(detail: $detail, isStarting: $isStarting, pendingDays: $pendingDays, actionError: $actionError)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanDetailStateCopyWith<$Res> implements $ReadingPlanDetailStateCopyWith<$Res> {
  factory _$ReadingPlanDetailStateCopyWith(_ReadingPlanDetailState value, $Res Function(_ReadingPlanDetailState) _then) = __$ReadingPlanDetailStateCopyWithImpl;
@override @useResult
$Res call({
 ApiState<ReadingPlanDetail> detail, bool isStarting, Set<int> pendingDays, String? actionError
});


@override $ApiStateCopyWith<ReadingPlanDetail, $Res> get detail;

}
/// @nodoc
class __$ReadingPlanDetailStateCopyWithImpl<$Res>
    implements _$ReadingPlanDetailStateCopyWith<$Res> {
  __$ReadingPlanDetailStateCopyWithImpl(this._self, this._then);

  final _ReadingPlanDetailState _self;
  final $Res Function(_ReadingPlanDetailState) _then;

/// Create a copy of ReadingPlanDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? detail = null,Object? isStarting = null,Object? pendingDays = null,Object? actionError = freezed,}) {
  return _then(_ReadingPlanDetailState(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as ApiState<ReadingPlanDetail>,isStarting: null == isStarting ? _self.isStarting : isStarting // ignore: cast_nullable_to_non_nullable
as bool,pendingDays: null == pendingDays ? _self._pendingDays : pendingDays // ignore: cast_nullable_to_non_nullable
as Set<int>,actionError: freezed == actionError ? _self.actionError : actionError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReadingPlanDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<ReadingPlanDetail, $Res> get detail {
  
  return $ApiStateCopyWith<ReadingPlanDetail, $Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}

// dart format on
