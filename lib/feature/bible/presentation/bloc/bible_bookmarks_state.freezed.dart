// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_bookmarks_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BibleBookmarksState {

 ApiState<List<VerseRef>> get marks; Set<String> get pendingKeys; String? get actionError;
/// Create a copy of BibleBookmarksState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleBookmarksStateCopyWith<BibleBookmarksState> get copyWith => _$BibleBookmarksStateCopyWithImpl<BibleBookmarksState>(this as BibleBookmarksState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleBookmarksState&&(identical(other.marks, marks) || other.marks == marks)&&const DeepCollectionEquality().equals(other.pendingKeys, pendingKeys)&&(identical(other.actionError, actionError) || other.actionError == actionError));
}


@override
int get hashCode => Object.hash(runtimeType,marks,const DeepCollectionEquality().hash(pendingKeys),actionError);

@override
String toString() {
  return 'BibleBookmarksState(marks: $marks, pendingKeys: $pendingKeys, actionError: $actionError)';
}


}

/// @nodoc
abstract mixin class $BibleBookmarksStateCopyWith<$Res>  {
  factory $BibleBookmarksStateCopyWith(BibleBookmarksState value, $Res Function(BibleBookmarksState) _then) = _$BibleBookmarksStateCopyWithImpl;
@useResult
$Res call({
 ApiState<List<VerseRef>> marks, Set<String> pendingKeys, String? actionError
});


$ApiStateCopyWith<List<VerseRef>, $Res> get marks;

}
/// @nodoc
class _$BibleBookmarksStateCopyWithImpl<$Res>
    implements $BibleBookmarksStateCopyWith<$Res> {
  _$BibleBookmarksStateCopyWithImpl(this._self, this._then);

  final BibleBookmarksState _self;
  final $Res Function(BibleBookmarksState) _then;

/// Create a copy of BibleBookmarksState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? marks = null,Object? pendingKeys = null,Object? actionError = freezed,}) {
  return _then(_self.copyWith(
marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as ApiState<List<VerseRef>>,pendingKeys: null == pendingKeys ? _self.pendingKeys : pendingKeys // ignore: cast_nullable_to_non_nullable
as Set<String>,actionError: freezed == actionError ? _self.actionError : actionError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BibleBookmarksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<VerseRef>, $Res> get marks {
  
  return $ApiStateCopyWith<List<VerseRef>, $Res>(_self.marks, (value) {
    return _then(_self.copyWith(marks: value));
  });
}
}


/// Adds pattern-matching-related methods to [BibleBookmarksState].
extension BibleBookmarksStatePatterns on BibleBookmarksState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleBookmarksState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleBookmarksState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleBookmarksState value)  $default,){
final _that = this;
switch (_that) {
case _BibleBookmarksState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleBookmarksState value)?  $default,){
final _that = this;
switch (_that) {
case _BibleBookmarksState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiState<List<VerseRef>> marks,  Set<String> pendingKeys,  String? actionError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleBookmarksState() when $default != null:
return $default(_that.marks,_that.pendingKeys,_that.actionError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiState<List<VerseRef>> marks,  Set<String> pendingKeys,  String? actionError)  $default,) {final _that = this;
switch (_that) {
case _BibleBookmarksState():
return $default(_that.marks,_that.pendingKeys,_that.actionError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiState<List<VerseRef>> marks,  Set<String> pendingKeys,  String? actionError)?  $default,) {final _that = this;
switch (_that) {
case _BibleBookmarksState() when $default != null:
return $default(_that.marks,_that.pendingKeys,_that.actionError);case _:
  return null;

}
}

}

/// @nodoc


class _BibleBookmarksState implements BibleBookmarksState {
   _BibleBookmarksState({this.marks = const ApiState<List<VerseRef>>.initial(), final  Set<String> pendingKeys = const <String>{}, this.actionError}): _pendingKeys = pendingKeys;
  

@override@JsonKey() final  ApiState<List<VerseRef>> marks;
 final  Set<String> _pendingKeys;
@override@JsonKey() Set<String> get pendingKeys {
  if (_pendingKeys is EqualUnmodifiableSetView) return _pendingKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingKeys);
}

@override final  String? actionError;

/// Create a copy of BibleBookmarksState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleBookmarksStateCopyWith<_BibleBookmarksState> get copyWith => __$BibleBookmarksStateCopyWithImpl<_BibleBookmarksState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleBookmarksState&&(identical(other.marks, marks) || other.marks == marks)&&const DeepCollectionEquality().equals(other._pendingKeys, _pendingKeys)&&(identical(other.actionError, actionError) || other.actionError == actionError));
}


@override
int get hashCode => Object.hash(runtimeType,marks,const DeepCollectionEquality().hash(_pendingKeys),actionError);

@override
String toString() {
  return 'BibleBookmarksState(marks: $marks, pendingKeys: $pendingKeys, actionError: $actionError)';
}


}

/// @nodoc
abstract mixin class _$BibleBookmarksStateCopyWith<$Res> implements $BibleBookmarksStateCopyWith<$Res> {
  factory _$BibleBookmarksStateCopyWith(_BibleBookmarksState value, $Res Function(_BibleBookmarksState) _then) = __$BibleBookmarksStateCopyWithImpl;
@override @useResult
$Res call({
 ApiState<List<VerseRef>> marks, Set<String> pendingKeys, String? actionError
});


@override $ApiStateCopyWith<List<VerseRef>, $Res> get marks;

}
/// @nodoc
class __$BibleBookmarksStateCopyWithImpl<$Res>
    implements _$BibleBookmarksStateCopyWith<$Res> {
  __$BibleBookmarksStateCopyWithImpl(this._self, this._then);

  final _BibleBookmarksState _self;
  final $Res Function(_BibleBookmarksState) _then;

/// Create a copy of BibleBookmarksState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? marks = null,Object? pendingKeys = null,Object? actionError = freezed,}) {
  return _then(_BibleBookmarksState(
marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as ApiState<List<VerseRef>>,pendingKeys: null == pendingKeys ? _self._pendingKeys : pendingKeys // ignore: cast_nullable_to_non_nullable
as Set<String>,actionError: freezed == actionError ? _self.actionError : actionError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BibleBookmarksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<VerseRef>, $Res> get marks {
  
  return $ApiStateCopyWith<List<VerseRef>, $Res>(_self.marks, (value) {
    return _then(_self.copyWith(marks: value));
  });
}
}

// dart format on
