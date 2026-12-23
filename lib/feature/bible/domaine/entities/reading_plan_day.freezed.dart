// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_day.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingPlanDay {

 int get dayNumber; String? get title; List<ReadingPlanRef> get references; String? get notes;
/// Create a copy of ReadingPlanDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanDayCopyWith<ReadingPlanDay> get copyWith => _$ReadingPlanDayCopyWithImpl<ReadingPlanDay>(this as ReadingPlanDay, _$identity);

  /// Serializes this ReadingPlanDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanDay&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dayNumber,title,const DeepCollectionEquality().hash(references),notes);

@override
String toString() {
  return 'ReadingPlanDay(dayNumber: $dayNumber, title: $title, references: $references, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanDayCopyWith<$Res>  {
  factory $ReadingPlanDayCopyWith(ReadingPlanDay value, $Res Function(ReadingPlanDay) _then) = _$ReadingPlanDayCopyWithImpl;
@useResult
$Res call({
 int dayNumber, String? title, List<ReadingPlanRef> references, String? notes
});




}
/// @nodoc
class _$ReadingPlanDayCopyWithImpl<$Res>
    implements $ReadingPlanDayCopyWith<$Res> {
  _$ReadingPlanDayCopyWithImpl(this._self, this._then);

  final ReadingPlanDay _self;
  final $Res Function(ReadingPlanDay) _then;

/// Create a copy of ReadingPlanDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dayNumber = null,Object? title = freezed,Object? references = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanRef>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanDay].
extension ReadingPlanDayPatterns on ReadingPlanDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanDay value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanDay value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int dayNumber,  String? title,  List<ReadingPlanRef> references,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanDay() when $default != null:
return $default(_that.dayNumber,_that.title,_that.references,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int dayNumber,  String? title,  List<ReadingPlanRef> references,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDay():
return $default(_that.dayNumber,_that.title,_that.references,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int dayNumber,  String? title,  List<ReadingPlanRef> references,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDay() when $default != null:
return $default(_that.dayNumber,_that.title,_that.references,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanDay implements ReadingPlanDay {
   _ReadingPlanDay({required this.dayNumber, this.title, final  List<ReadingPlanRef> references = const <ReadingPlanRef>[], this.notes}): _references = references;
  factory _ReadingPlanDay.fromJson(Map<String, dynamic> json) => _$ReadingPlanDayFromJson(json);

@override final  int dayNumber;
@override final  String? title;
 final  List<ReadingPlanRef> _references;
@override@JsonKey() List<ReadingPlanRef> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

@override final  String? notes;

/// Create a copy of ReadingPlanDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanDayCopyWith<_ReadingPlanDay> get copyWith => __$ReadingPlanDayCopyWithImpl<_ReadingPlanDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanDay&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._references, _references)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dayNumber,title,const DeepCollectionEquality().hash(_references),notes);

@override
String toString() {
  return 'ReadingPlanDay(dayNumber: $dayNumber, title: $title, references: $references, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanDayCopyWith<$Res> implements $ReadingPlanDayCopyWith<$Res> {
  factory _$ReadingPlanDayCopyWith(_ReadingPlanDay value, $Res Function(_ReadingPlanDay) _then) = __$ReadingPlanDayCopyWithImpl;
@override @useResult
$Res call({
 int dayNumber, String? title, List<ReadingPlanRef> references, String? notes
});




}
/// @nodoc
class __$ReadingPlanDayCopyWithImpl<$Res>
    implements _$ReadingPlanDayCopyWith<$Res> {
  __$ReadingPlanDayCopyWithImpl(this._self, this._then);

  final _ReadingPlanDay _self;
  final $Res Function(_ReadingPlanDay) _then;

/// Create a copy of ReadingPlanDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = null,Object? title = freezed,Object? references = null,Object? notes = freezed,}) {
  return _then(_ReadingPlanDay(
dayNumber: null == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanRef>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
