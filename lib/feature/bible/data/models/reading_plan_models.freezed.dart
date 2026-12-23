// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingPlanSummaryProgressModel {

 int? get currentDay; int? get completedCount;
/// Create a copy of ReadingPlanSummaryProgressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanSummaryProgressModelCopyWith<ReadingPlanSummaryProgressModel> get copyWith => _$ReadingPlanSummaryProgressModelCopyWithImpl<ReadingPlanSummaryProgressModel>(this as ReadingPlanSummaryProgressModel, _$identity);

  /// Serializes this ReadingPlanSummaryProgressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanSummaryProgressModel&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,completedCount);

@override
String toString() {
  return 'ReadingPlanSummaryProgressModel(currentDay: $currentDay, completedCount: $completedCount)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanSummaryProgressModelCopyWith<$Res>  {
  factory $ReadingPlanSummaryProgressModelCopyWith(ReadingPlanSummaryProgressModel value, $Res Function(ReadingPlanSummaryProgressModel) _then) = _$ReadingPlanSummaryProgressModelCopyWithImpl;
@useResult
$Res call({
 int? currentDay, int? completedCount
});




}
/// @nodoc
class _$ReadingPlanSummaryProgressModelCopyWithImpl<$Res>
    implements $ReadingPlanSummaryProgressModelCopyWith<$Res> {
  _$ReadingPlanSummaryProgressModelCopyWithImpl(this._self, this._then);

  final ReadingPlanSummaryProgressModel _self;
  final $Res Function(ReadingPlanSummaryProgressModel) _then;

/// Create a copy of ReadingPlanSummaryProgressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentDay = freezed,Object? completedCount = freezed,}) {
  return _then(_self.copyWith(
currentDay: freezed == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int?,completedCount: freezed == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanSummaryProgressModel].
extension ReadingPlanSummaryProgressModelPatterns on ReadingPlanSummaryProgressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanSummaryProgressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanSummaryProgressModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanSummaryProgressModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? currentDay,  int? completedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgressModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? currentDay,  int? completedCount)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgressModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? currentDay,  int? completedCount)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryProgressModel() when $default != null:
return $default(_that.currentDay,_that.completedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanSummaryProgressModel implements ReadingPlanSummaryProgressModel {
   _ReadingPlanSummaryProgressModel({this.currentDay, this.completedCount});
  factory _ReadingPlanSummaryProgressModel.fromJson(Map<String, dynamic> json) => _$ReadingPlanSummaryProgressModelFromJson(json);

@override final  int? currentDay;
@override final  int? completedCount;

/// Create a copy of ReadingPlanSummaryProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanSummaryProgressModelCopyWith<_ReadingPlanSummaryProgressModel> get copyWith => __$ReadingPlanSummaryProgressModelCopyWithImpl<_ReadingPlanSummaryProgressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanSummaryProgressModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanSummaryProgressModel&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,completedCount);

@override
String toString() {
  return 'ReadingPlanSummaryProgressModel(currentDay: $currentDay, completedCount: $completedCount)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanSummaryProgressModelCopyWith<$Res> implements $ReadingPlanSummaryProgressModelCopyWith<$Res> {
  factory _$ReadingPlanSummaryProgressModelCopyWith(_ReadingPlanSummaryProgressModel value, $Res Function(_ReadingPlanSummaryProgressModel) _then) = __$ReadingPlanSummaryProgressModelCopyWithImpl;
@override @useResult
$Res call({
 int? currentDay, int? completedCount
});




}
/// @nodoc
class __$ReadingPlanSummaryProgressModelCopyWithImpl<$Res>
    implements _$ReadingPlanSummaryProgressModelCopyWith<$Res> {
  __$ReadingPlanSummaryProgressModelCopyWithImpl(this._self, this._then);

  final _ReadingPlanSummaryProgressModel _self;
  final $Res Function(_ReadingPlanSummaryProgressModel) _then;

/// Create a copy of ReadingPlanSummaryProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentDay = freezed,Object? completedCount = freezed,}) {
  return _then(_ReadingPlanSummaryProgressModel(
currentDay: freezed == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int?,completedCount: freezed == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ReadingPlanSummaryModel {

 String? get id; String? get slug; String? get title; String? get description; int? get durationDays; ReadingPlanSummaryProgressModel? get progress;
/// Create a copy of ReadingPlanSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanSummaryModelCopyWith<ReadingPlanSummaryModel> get copyWith => _$ReadingPlanSummaryModelCopyWithImpl<ReadingPlanSummaryModel>(this as ReadingPlanSummaryModel, _$identity);

  /// Serializes this ReadingPlanSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,progress);

@override
String toString() {
  return 'ReadingPlanSummaryModel(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, progress: $progress)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanSummaryModelCopyWith<$Res>  {
  factory $ReadingPlanSummaryModelCopyWith(ReadingPlanSummaryModel value, $Res Function(ReadingPlanSummaryModel) _then) = _$ReadingPlanSummaryModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? slug, String? title, String? description, int? durationDays, ReadingPlanSummaryProgressModel? progress
});


$ReadingPlanSummaryProgressModelCopyWith<$Res>? get progress;

}
/// @nodoc
class _$ReadingPlanSummaryModelCopyWithImpl<$Res>
    implements $ReadingPlanSummaryModelCopyWith<$Res> {
  _$ReadingPlanSummaryModelCopyWithImpl(this._self, this._then);

  final ReadingPlanSummaryModel _self;
  final $Res Function(ReadingPlanSummaryModel) _then;

/// Create a copy of ReadingPlanSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? description = freezed,Object? durationDays = freezed,Object? progress = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ReadingPlanSummaryProgressModel?,
  ));
}
/// Create a copy of ReadingPlanSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanSummaryProgressModelCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ReadingPlanSummaryProgressModelCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingPlanSummaryModel].
extension ReadingPlanSummaryModelPatterns on ReadingPlanSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  String? description,  int? durationDays,  ReadingPlanSummaryProgressModel? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  String? description,  int? durationDays,  ReadingPlanSummaryProgressModel? progress)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? slug,  String? title,  String? description,  int? durationDays,  ReadingPlanSummaryProgressModel? progress)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanSummaryModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanSummaryModel implements ReadingPlanSummaryModel {
   _ReadingPlanSummaryModel({this.id, this.slug, this.title, this.description, this.durationDays, this.progress});
  factory _ReadingPlanSummaryModel.fromJson(Map<String, dynamic> json) => _$ReadingPlanSummaryModelFromJson(json);

@override final  String? id;
@override final  String? slug;
@override final  String? title;
@override final  String? description;
@override final  int? durationDays;
@override final  ReadingPlanSummaryProgressModel? progress;

/// Create a copy of ReadingPlanSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanSummaryModelCopyWith<_ReadingPlanSummaryModel> get copyWith => __$ReadingPlanSummaryModelCopyWithImpl<_ReadingPlanSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,progress);

@override
String toString() {
  return 'ReadingPlanSummaryModel(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanSummaryModelCopyWith<$Res> implements $ReadingPlanSummaryModelCopyWith<$Res> {
  factory _$ReadingPlanSummaryModelCopyWith(_ReadingPlanSummaryModel value, $Res Function(_ReadingPlanSummaryModel) _then) = __$ReadingPlanSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? slug, String? title, String? description, int? durationDays, ReadingPlanSummaryProgressModel? progress
});


@override $ReadingPlanSummaryProgressModelCopyWith<$Res>? get progress;

}
/// @nodoc
class __$ReadingPlanSummaryModelCopyWithImpl<$Res>
    implements _$ReadingPlanSummaryModelCopyWith<$Res> {
  __$ReadingPlanSummaryModelCopyWithImpl(this._self, this._then);

  final _ReadingPlanSummaryModel _self;
  final $Res Function(_ReadingPlanSummaryModel) _then;

/// Create a copy of ReadingPlanSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? description = freezed,Object? durationDays = freezed,Object? progress = freezed,}) {
  return _then(_ReadingPlanSummaryModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ReadingPlanSummaryProgressModel?,
  ));
}

/// Create a copy of ReadingPlanSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanSummaryProgressModelCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ReadingPlanSummaryProgressModelCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// @nodoc
mixin _$ReadingPlanRefModel {

 String? get book; String? get chapters;
/// Create a copy of ReadingPlanRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanRefModelCopyWith<ReadingPlanRefModel> get copyWith => _$ReadingPlanRefModelCopyWithImpl<ReadingPlanRefModel>(this as ReadingPlanRefModel, _$identity);

  /// Serializes this ReadingPlanRefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanRefModel&&(identical(other.book, book) || other.book == book)&&(identical(other.chapters, chapters) || other.chapters == chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,chapters);

@override
String toString() {
  return 'ReadingPlanRefModel(book: $book, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanRefModelCopyWith<$Res>  {
  factory $ReadingPlanRefModelCopyWith(ReadingPlanRefModel value, $Res Function(ReadingPlanRefModel) _then) = _$ReadingPlanRefModelCopyWithImpl;
@useResult
$Res call({
 String? book, String? chapters
});




}
/// @nodoc
class _$ReadingPlanRefModelCopyWithImpl<$Res>
    implements $ReadingPlanRefModelCopyWith<$Res> {
  _$ReadingPlanRefModelCopyWithImpl(this._self, this._then);

  final ReadingPlanRefModel _self;
  final $Res Function(ReadingPlanRefModel) _then;

/// Create a copy of ReadingPlanRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = freezed,Object? chapters = freezed,}) {
  return _then(_self.copyWith(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,chapters: freezed == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanRefModel].
extension ReadingPlanRefModelPatterns on ReadingPlanRefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanRefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanRefModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanRefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanRefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? book,  String? chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanRefModel() when $default != null:
return $default(_that.book,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? book,  String? chapters)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanRefModel():
return $default(_that.book,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? book,  String? chapters)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanRefModel() when $default != null:
return $default(_that.book,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanRefModel implements ReadingPlanRefModel {
   _ReadingPlanRefModel({this.book, this.chapters});
  factory _ReadingPlanRefModel.fromJson(Map<String, dynamic> json) => _$ReadingPlanRefModelFromJson(json);

@override final  String? book;
@override final  String? chapters;

/// Create a copy of ReadingPlanRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanRefModelCopyWith<_ReadingPlanRefModel> get copyWith => __$ReadingPlanRefModelCopyWithImpl<_ReadingPlanRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanRefModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanRefModel&&(identical(other.book, book) || other.book == book)&&(identical(other.chapters, chapters) || other.chapters == chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,book,chapters);

@override
String toString() {
  return 'ReadingPlanRefModel(book: $book, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanRefModelCopyWith<$Res> implements $ReadingPlanRefModelCopyWith<$Res> {
  factory _$ReadingPlanRefModelCopyWith(_ReadingPlanRefModel value, $Res Function(_ReadingPlanRefModel) _then) = __$ReadingPlanRefModelCopyWithImpl;
@override @useResult
$Res call({
 String? book, String? chapters
});




}
/// @nodoc
class __$ReadingPlanRefModelCopyWithImpl<$Res>
    implements _$ReadingPlanRefModelCopyWith<$Res> {
  __$ReadingPlanRefModelCopyWithImpl(this._self, this._then);

  final _ReadingPlanRefModel _self;
  final $Res Function(_ReadingPlanRefModel) _then;

/// Create a copy of ReadingPlanRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = freezed,Object? chapters = freezed,}) {
  return _then(_ReadingPlanRefModel(
book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,chapters: freezed == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ReadingPlanDayModel {

 int? get dayNumber; String? get title; List<ReadingPlanRefModel>? get references; String? get notes;
/// Create a copy of ReadingPlanDayModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanDayModelCopyWith<ReadingPlanDayModel> get copyWith => _$ReadingPlanDayModelCopyWithImpl<ReadingPlanDayModel>(this as ReadingPlanDayModel, _$identity);

  /// Serializes this ReadingPlanDayModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanDayModel&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dayNumber,title,const DeepCollectionEquality().hash(references),notes);

@override
String toString() {
  return 'ReadingPlanDayModel(dayNumber: $dayNumber, title: $title, references: $references, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanDayModelCopyWith<$Res>  {
  factory $ReadingPlanDayModelCopyWith(ReadingPlanDayModel value, $Res Function(ReadingPlanDayModel) _then) = _$ReadingPlanDayModelCopyWithImpl;
@useResult
$Res call({
 int? dayNumber, String? title, List<ReadingPlanRefModel>? references, String? notes
});




}
/// @nodoc
class _$ReadingPlanDayModelCopyWithImpl<$Res>
    implements $ReadingPlanDayModelCopyWith<$Res> {
  _$ReadingPlanDayModelCopyWithImpl(this._self, this._then);

  final ReadingPlanDayModel _self;
  final $Res Function(ReadingPlanDayModel) _then;

/// Create a copy of ReadingPlanDayModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dayNumber = freezed,Object? title = freezed,Object? references = freezed,Object? notes = freezed,}) {
  return _then(_self.copyWith(
dayNumber: freezed == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,references: freezed == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanRefModel>?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanDayModel].
extension ReadingPlanDayModelPatterns on ReadingPlanDayModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanDayModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanDayModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanDayModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDayModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanDayModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDayModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? dayNumber,  String? title,  List<ReadingPlanRefModel>? references,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanDayModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? dayNumber,  String? title,  List<ReadingPlanRefModel>? references,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDayModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? dayNumber,  String? title,  List<ReadingPlanRefModel>? references,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDayModel() when $default != null:
return $default(_that.dayNumber,_that.title,_that.references,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanDayModel implements ReadingPlanDayModel {
   _ReadingPlanDayModel({this.dayNumber, this.title, final  List<ReadingPlanRefModel>? references, this.notes}): _references = references;
  factory _ReadingPlanDayModel.fromJson(Map<String, dynamic> json) => _$ReadingPlanDayModelFromJson(json);

@override final  int? dayNumber;
@override final  String? title;
 final  List<ReadingPlanRefModel>? _references;
@override List<ReadingPlanRefModel>? get references {
  final value = _references;
  if (value == null) return null;
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? notes;

/// Create a copy of ReadingPlanDayModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanDayModelCopyWith<_ReadingPlanDayModel> get copyWith => __$ReadingPlanDayModelCopyWithImpl<_ReadingPlanDayModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanDayModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanDayModel&&(identical(other.dayNumber, dayNumber) || other.dayNumber == dayNumber)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._references, _references)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dayNumber,title,const DeepCollectionEquality().hash(_references),notes);

@override
String toString() {
  return 'ReadingPlanDayModel(dayNumber: $dayNumber, title: $title, references: $references, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanDayModelCopyWith<$Res> implements $ReadingPlanDayModelCopyWith<$Res> {
  factory _$ReadingPlanDayModelCopyWith(_ReadingPlanDayModel value, $Res Function(_ReadingPlanDayModel) _then) = __$ReadingPlanDayModelCopyWithImpl;
@override @useResult
$Res call({
 int? dayNumber, String? title, List<ReadingPlanRefModel>? references, String? notes
});




}
/// @nodoc
class __$ReadingPlanDayModelCopyWithImpl<$Res>
    implements _$ReadingPlanDayModelCopyWith<$Res> {
  __$ReadingPlanDayModelCopyWithImpl(this._self, this._then);

  final _ReadingPlanDayModel _self;
  final $Res Function(_ReadingPlanDayModel) _then;

/// Create a copy of ReadingPlanDayModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayNumber = freezed,Object? title = freezed,Object? references = freezed,Object? notes = freezed,}) {
  return _then(_ReadingPlanDayModel(
dayNumber: freezed == dayNumber ? _self.dayNumber : dayNumber // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,references: freezed == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanRefModel>?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ReadingPlanProgressModel {

 int? get currentDay; List<int>? get completedDays;
/// Create a copy of ReadingPlanProgressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanProgressModelCopyWith<ReadingPlanProgressModel> get copyWith => _$ReadingPlanProgressModelCopyWithImpl<ReadingPlanProgressModel>(this as ReadingPlanProgressModel, _$identity);

  /// Serializes this ReadingPlanProgressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanProgressModel&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&const DeepCollectionEquality().equals(other.completedDays, completedDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,const DeepCollectionEquality().hash(completedDays));

@override
String toString() {
  return 'ReadingPlanProgressModel(currentDay: $currentDay, completedDays: $completedDays)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanProgressModelCopyWith<$Res>  {
  factory $ReadingPlanProgressModelCopyWith(ReadingPlanProgressModel value, $Res Function(ReadingPlanProgressModel) _then) = _$ReadingPlanProgressModelCopyWithImpl;
@useResult
$Res call({
 int? currentDay, List<int>? completedDays
});




}
/// @nodoc
class _$ReadingPlanProgressModelCopyWithImpl<$Res>
    implements $ReadingPlanProgressModelCopyWith<$Res> {
  _$ReadingPlanProgressModelCopyWithImpl(this._self, this._then);

  final ReadingPlanProgressModel _self;
  final $Res Function(ReadingPlanProgressModel) _then;

/// Create a copy of ReadingPlanProgressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentDay = freezed,Object? completedDays = freezed,}) {
  return _then(_self.copyWith(
currentDay: freezed == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int?,completedDays: freezed == completedDays ? _self.completedDays : completedDays // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingPlanProgressModel].
extension ReadingPlanProgressModelPatterns on ReadingPlanProgressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanProgressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanProgressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanProgressModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanProgressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanProgressModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanProgressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? currentDay,  List<int>? completedDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanProgressModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? currentDay,  List<int>? completedDays)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanProgressModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? currentDay,  List<int>? completedDays)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanProgressModel() when $default != null:
return $default(_that.currentDay,_that.completedDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanProgressModel implements ReadingPlanProgressModel {
   _ReadingPlanProgressModel({this.currentDay, final  List<int>? completedDays}): _completedDays = completedDays;
  factory _ReadingPlanProgressModel.fromJson(Map<String, dynamic> json) => _$ReadingPlanProgressModelFromJson(json);

@override final  int? currentDay;
 final  List<int>? _completedDays;
@override List<int>? get completedDays {
  final value = _completedDays;
  if (value == null) return null;
  if (_completedDays is EqualUnmodifiableListView) return _completedDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ReadingPlanProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanProgressModelCopyWith<_ReadingPlanProgressModel> get copyWith => __$ReadingPlanProgressModelCopyWithImpl<_ReadingPlanProgressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanProgressModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanProgressModel&&(identical(other.currentDay, currentDay) || other.currentDay == currentDay)&&const DeepCollectionEquality().equals(other._completedDays, _completedDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentDay,const DeepCollectionEquality().hash(_completedDays));

@override
String toString() {
  return 'ReadingPlanProgressModel(currentDay: $currentDay, completedDays: $completedDays)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanProgressModelCopyWith<$Res> implements $ReadingPlanProgressModelCopyWith<$Res> {
  factory _$ReadingPlanProgressModelCopyWith(_ReadingPlanProgressModel value, $Res Function(_ReadingPlanProgressModel) _then) = __$ReadingPlanProgressModelCopyWithImpl;
@override @useResult
$Res call({
 int? currentDay, List<int>? completedDays
});




}
/// @nodoc
class __$ReadingPlanProgressModelCopyWithImpl<$Res>
    implements _$ReadingPlanProgressModelCopyWith<$Res> {
  __$ReadingPlanProgressModelCopyWithImpl(this._self, this._then);

  final _ReadingPlanProgressModel _self;
  final $Res Function(_ReadingPlanProgressModel) _then;

/// Create a copy of ReadingPlanProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentDay = freezed,Object? completedDays = freezed,}) {
  return _then(_ReadingPlanProgressModel(
currentDay: freezed == currentDay ? _self.currentDay : currentDay // ignore: cast_nullable_to_non_nullable
as int?,completedDays: freezed == completedDays ? _self._completedDays : completedDays // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}


}


/// @nodoc
mixin _$ReadingPlanDetailModel {

 String? get id; String? get slug; String? get title; String? get description; int? get durationDays; List<ReadingPlanDayModel>? get days; ReadingPlanProgressModel? get userProgress;
/// Create a copy of ReadingPlanDetailModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingPlanDetailModelCopyWith<ReadingPlanDetailModel> get copyWith => _$ReadingPlanDetailModelCopyWithImpl<ReadingPlanDetailModel>(this as ReadingPlanDetailModel, _$identity);

  /// Serializes this ReadingPlanDetailModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingPlanDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&const DeepCollectionEquality().equals(other.days, days)&&(identical(other.userProgress, userProgress) || other.userProgress == userProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,const DeepCollectionEquality().hash(days),userProgress);

@override
String toString() {
  return 'ReadingPlanDetailModel(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, days: $days, userProgress: $userProgress)';
}


}

/// @nodoc
abstract mixin class $ReadingPlanDetailModelCopyWith<$Res>  {
  factory $ReadingPlanDetailModelCopyWith(ReadingPlanDetailModel value, $Res Function(ReadingPlanDetailModel) _then) = _$ReadingPlanDetailModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? slug, String? title, String? description, int? durationDays, List<ReadingPlanDayModel>? days, ReadingPlanProgressModel? userProgress
});


$ReadingPlanProgressModelCopyWith<$Res>? get userProgress;

}
/// @nodoc
class _$ReadingPlanDetailModelCopyWithImpl<$Res>
    implements $ReadingPlanDetailModelCopyWith<$Res> {
  _$ReadingPlanDetailModelCopyWithImpl(this._self, this._then);

  final ReadingPlanDetailModel _self;
  final $Res Function(ReadingPlanDetailModel) _then;

/// Create a copy of ReadingPlanDetailModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? description = freezed,Object? durationDays = freezed,Object? days = freezed,Object? userProgress = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanDayModel>?,userProgress: freezed == userProgress ? _self.userProgress : userProgress // ignore: cast_nullable_to_non_nullable
as ReadingPlanProgressModel?,
  ));
}
/// Create a copy of ReadingPlanDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanProgressModelCopyWith<$Res>? get userProgress {
    if (_self.userProgress == null) {
    return null;
  }

  return $ReadingPlanProgressModelCopyWith<$Res>(_self.userProgress!, (value) {
    return _then(_self.copyWith(userProgress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingPlanDetailModel].
extension ReadingPlanDetailModelPatterns on ReadingPlanDetailModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingPlanDetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingPlanDetailModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingPlanDetailModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDetailModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingPlanDetailModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingPlanDetailModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  String? description,  int? durationDays,  List<ReadingPlanDayModel>? days,  ReadingPlanProgressModel? userProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingPlanDetailModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? slug,  String? title,  String? description,  int? durationDays,  List<ReadingPlanDayModel>? days,  ReadingPlanProgressModel? userProgress)  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDetailModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? slug,  String? title,  String? description,  int? durationDays,  List<ReadingPlanDayModel>? days,  ReadingPlanProgressModel? userProgress)?  $default,) {final _that = this;
switch (_that) {
case _ReadingPlanDetailModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.description,_that.durationDays,_that.days,_that.userProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingPlanDetailModel implements ReadingPlanDetailModel {
   _ReadingPlanDetailModel({this.id, this.slug, this.title, this.description, this.durationDays, final  List<ReadingPlanDayModel>? days, this.userProgress}): _days = days;
  factory _ReadingPlanDetailModel.fromJson(Map<String, dynamic> json) => _$ReadingPlanDetailModelFromJson(json);

@override final  String? id;
@override final  String? slug;
@override final  String? title;
@override final  String? description;
@override final  int? durationDays;
 final  List<ReadingPlanDayModel>? _days;
@override List<ReadingPlanDayModel>? get days {
  final value = _days;
  if (value == null) return null;
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  ReadingPlanProgressModel? userProgress;

/// Create a copy of ReadingPlanDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingPlanDetailModelCopyWith<_ReadingPlanDetailModel> get copyWith => __$ReadingPlanDetailModelCopyWithImpl<_ReadingPlanDetailModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingPlanDetailModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingPlanDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&const DeepCollectionEquality().equals(other._days, _days)&&(identical(other.userProgress, userProgress) || other.userProgress == userProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,description,durationDays,const DeepCollectionEquality().hash(_days),userProgress);

@override
String toString() {
  return 'ReadingPlanDetailModel(id: $id, slug: $slug, title: $title, description: $description, durationDays: $durationDays, days: $days, userProgress: $userProgress)';
}


}

/// @nodoc
abstract mixin class _$ReadingPlanDetailModelCopyWith<$Res> implements $ReadingPlanDetailModelCopyWith<$Res> {
  factory _$ReadingPlanDetailModelCopyWith(_ReadingPlanDetailModel value, $Res Function(_ReadingPlanDetailModel) _then) = __$ReadingPlanDetailModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? slug, String? title, String? description, int? durationDays, List<ReadingPlanDayModel>? days, ReadingPlanProgressModel? userProgress
});


@override $ReadingPlanProgressModelCopyWith<$Res>? get userProgress;

}
/// @nodoc
class __$ReadingPlanDetailModelCopyWithImpl<$Res>
    implements _$ReadingPlanDetailModelCopyWith<$Res> {
  __$ReadingPlanDetailModelCopyWithImpl(this._self, this._then);

  final _ReadingPlanDetailModel _self;
  final $Res Function(_ReadingPlanDetailModel) _then;

/// Create a copy of ReadingPlanDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slug = freezed,Object? title = freezed,Object? description = freezed,Object? durationDays = freezed,Object? days = freezed,Object? userProgress = freezed,}) {
  return _then(_ReadingPlanDetailModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,days: freezed == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<ReadingPlanDayModel>?,userProgress: freezed == userProgress ? _self.userProgress : userProgress // ignore: cast_nullable_to_non_nullable
as ReadingPlanProgressModel?,
  ));
}

/// Create a copy of ReadingPlanDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadingPlanProgressModelCopyWith<$Res>? get userProgress {
    if (_self.userProgress == null) {
    return null;
  }

  return $ReadingPlanProgressModelCopyWith<$Res>(_self.userProgress!, (value) {
    return _then(_self.copyWith(userProgress: value));
  });
}
}

// dart format on
