// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingPlanSummary {

 String get id; String get slug; String get title; String? get description; int get durationDays; ReadingPlanSummaryProgress? get progress;
/// Create a copy of ReadingPlanSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanSummaryCopyWith<ReadingPlanSummary> get copyWith => _$ReadingPlanSummaryCopyWithImpl<ReadingPlanSummary>(this as ReadingPlanSummary, _$identity);

  /// Serializes this ReadingPlanSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,progress);

@override
String toString() {
  return 'ReadingPlanSummary(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, progress: $progress)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanSummaryCopyWith<$Res>  {
  factory $ReadingPlanSummaryCopyWith(ReadingPlanSummary value, $Res Function(ReadingPlanSummary) _then) = _$ReadingPlanSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String title, String? description, int durationDays, ReadingPlanSummaryProgress? progress
});


$ReadingPlanSummaryProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$ReadingPlanSummaryCopyWithImpl<$Res>
    implements $ReadingPlanSummaryCopyWith<$Res> {
  _$ReadingPlanSummaryCopyWithImpl(this._self, this._then);

  final ReadingPlanSummary _self;
  final $Res Function(ReadingPlanSummary) _then;

/// Create a copy of ReadingPlanSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? description = freezed,Object? durationDays = null,Object? progress = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ReadingPlanSummaryProgress?,
  ));
}
/// Create a copy of ReadingPlanSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanSummaryProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ReadingPlanSummaryProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingPlanSummary].
extension ReadingPlanSummaryPatterns on ReadingPlanSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanSummary value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String? description,  int durationDays,  ReadingPlanSummaryProgress? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanSummary() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String? description,  int durationDays,  ReadingPlanSummaryProgress? progress)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummary():
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String title,  String? description,  int durationDays,  ReadingPlanSummaryProgress? progress)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummary() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanSummary implements ReadingPlanSummary {
   _ReadingPlanSummary({required this.id, required this.slug, required this.title, this.description, this.durationDays = 0, this.progress});
  factory _ReadingPlanSummary.fromJson(Map<String, dynamic> json) => _$ReadingPlanSummaryFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String title;
@override final  String? description;
@override@JsonKey() final  int durationDays;
@override final  ReadingPlanSummaryProgress? progress;

/// Create a copy of ReadingPlanSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanSummaryCopyWith<_ReadingPlanSummary> get copyWith => __$ReadingPlanSummaryCopyWithImpl<_ReadingPlanSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,progress);

@override
String toString() {
  return 'ReadingPlanSummary(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanSummaryCopyWith<$Res> implements $ReadingPlanSummaryCopyWith<$Res> {
  factory _$ReadingPlanSummaryCopyWith(_ReadingPlanSummary value, $Res Function(_ReadingPlanSummary) _then) = __$ReadingPlanSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String title, String? description, int durationDays, ReadingPlanSummaryProgress? progress
});


@override $ReadingPlanSummaryProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class __$ReadingPlanSummaryCopyWithImpl<$Res>
    implements _$ReadingPlanSummaryCopyWith<$Res> {
  __$ReadingPlanSummaryCopyWithImpl(this._self, this._then);

  final _ReadingPlanSummary _self;
  final $Res Function(_ReadingPlanSummary) _then;

/// Create a copy of ReadingPlanSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? description = freezed,Object? durationDays = null,Object? progress = freezed,}) {
  return _then(_ReadingPlanSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ReadingPlanSummaryProgress?,
  ));
}

/// Create a copy of ReadingPlanSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanSummaryProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ReadingPlanSummaryProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// @nodoc
mixin _$ReadingPlanSummaryProgress {

 int get currentDay; int get completedCount;
/// Create a copy of ReadingPlanSummaryProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanSummaryProgressCopyWith<ReadingPlanSummaryProgress> get copyWith => _$ReadingPlanSummaryProgressCopyWithImpl<ReadingPlanSummaryProgress>(this as ReadingPlanSummaryProgress, _$identity);

  /// Serializes this ReadingPlanSummaryProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanSummaryProgress&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,completedCount);

@override
String toString() {
  return 'ReadingPlanSummaryProgress(currentDay: $currentDay, completedCount: $completedCount)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanSummaryProgressCopyWith<$Res>  {
  factory $ReadingPlanSummaryProgressCopyWith(ReadingPlanSummaryProgress value, $Res Function(ReadingPlanSummaryProgress) _then) = _$ReadingPlanSummaryProgressCopyWithImpl;
@useResult
$Res call({
 int currentDay, int completedCount
});




}
/// @nodoc
class _$ReadingPlanSummaryProgressCopyWithImpl<$Res>
    implements $ReadingPlanSummaryProgressCopyWith<$Res> {
  _$ReadingPlanSummaryProgressCopyWithImpl(this._self, this._then);

  final ReadingPlanSummaryProgress _self;
  final $Res Function(ReadingPlanSummaryProgress) _then;

/// Create a copy of ReadingPlanSummaryProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentDay = null,Object? completedCount = null,}) {
  return _then(_self.copyWith(
currentDay: null == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanSummaryProgress].
extension ReadingPlanSummaryProgressPatterns on ReadingPlanSummaryProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanSummaryProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanSummaryProgress value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanSummaryProgress value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentDay,  int completedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgress() when $default != null:
return $default(_that.currentDay,_that.completedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentDay,  int completedCount)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgress():
return $default(_that.currentDay,_that.completedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentDay,  int completedCount)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgress() when $default != null:
return $default(_that.currentDay,_that.completedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanSummaryProgress implements ReadingPlanSummaryProgress {
   _ReadingPlanSummaryProgress({this.currentDay = 0, this.completedCount = 0});
  factory _ReadingPlanSummaryProgress.fromJson(Map<String, dynamic> json) => _$ReadingPlanSummaryProgressFromJson(json);

@override@JsonKey() final  int currentDay;
@override@JsonKey() final  int completedCount;

/// Create a copy of ReadingPlanSummaryProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanSummaryProgressCopyWith<_ReadingPlanSummaryProgress> get copyWith => __$ReadingPlanSummaryProgressCopyWithImpl<_ReadingPlanSummaryProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanSummaryProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanSummaryProgress&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,completedCount);

@override
String toString() {
  return 'ReadingPlanSummaryProgress(currentDay: $currentDay, completedCount: $completedCount)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanSummaryProgressCopyWith<$Res> implements $ReadingPlanSummaryProgressCopyWith<$Res> {
  factory _$ReadingPlanSummaryProgressCopyWith(_ReadingPlanSummaryProgress value, $Res Function(_ReadingPlanSummaryProgress) _then) = __$ReadingPlanSummaryProgressCopyWithImpl;
@override @useResult
$Res call({
 int currentDay, int completedCount
});




}
/// @nodoc
class __$ReadingPlanSummaryProgressCopyWithImpl<$Res>
    implements _$ReadingPlanSummaryProgressCopyWith<$Res> {
  __$ReadingPlanSummaryProgressCopyWithImpl(this._self, this._then);

  final _ReadingPlanSummaryProgress _self;
  final $Res Function(_ReadingPlanSummaryProgress) _then;

/// Create a copy of ReadingPlanSummaryProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentDay = null,Object? completedCount = null,}) {
  return _then(_ReadingPlanSummaryProgress(
currentDay: null == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
