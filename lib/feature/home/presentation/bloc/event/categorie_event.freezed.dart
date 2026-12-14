// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'categorie_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategorieContentEvent {

 String? get idOrSlug;
/// Create a copy of CategorieContentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorieContentEventCopyWith<CategorieContentEvent> get copyWith => _$CategorieContentEventCopyWithImpl<CategorieContentEvent>(this as CategorieContentEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorieContentEvent&&(identical(other.idOrSlug, idOrSlug) || other.idOrSlug == idOrSlug));
}


@override
int get hashCode => Object.hash(runtimeType,idOrSlug);

@override
String toString() {
  return 'CategorieContentEvent(idOrSlug: $idOrSlug)';
}


}

/// @nodoc
abstract mixin class $CategorieContentEventCopyWith<$Res>  {
  factory $CategorieContentEventCopyWith(CategorieContentEvent value, $Res Function(CategorieContentEvent) _then) = _$CategorieContentEventCopyWithImpl;
@useResult
$Res call({
 String? idOrSlug
});




}
/// @nodoc
class _$CategorieContentEventCopyWithImpl<$Res>
    implements $CategorieContentEventCopyWith<$Res> {
  _$CategorieContentEventCopyWithImpl(this._self, this._then);

  final CategorieContentEvent _self;
  final $Res Function(CategorieContentEvent) _then;

/// Create a copy of CategorieContentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idOrSlug = freezed,}) {
  return _then(_self.copyWith(
idOrSlug: freezed == idOrSlug ? _self.idOrSlug : idOrSlug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategorieContentEvent].
extension CategorieContentEventPatterns on CategorieContentEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchContentCategorieContentEvent value)?  fetchContent,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchContentCategorieContentEvent() when fetchContent != null:
return fetchContent(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchContentCategorieContentEvent value)  fetchContent,}){
final _that = this;
switch (_that) {
case FetchContentCategorieContentEvent():
return fetchContent(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchContentCategorieContentEvent value)?  fetchContent,}){
final _that = this;
switch (_that) {
case FetchContentCategorieContentEvent() when fetchContent != null:
return fetchContent(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? idOrSlug)?  fetchContent,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchContentCategorieContentEvent() when fetchContent != null:
return fetchContent(_that.idOrSlug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? idOrSlug)  fetchContent,}) {final _that = this;
switch (_that) {
case FetchContentCategorieContentEvent():
return fetchContent(_that.idOrSlug);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? idOrSlug)?  fetchContent,}) {final _that = this;
switch (_that) {
case FetchContentCategorieContentEvent() when fetchContent != null:
return fetchContent(_that.idOrSlug);case _:
  return null;

}
}

}

/// @nodoc


class FetchContentCategorieContentEvent implements CategorieContentEvent {
   FetchContentCategorieContentEvent(this.idOrSlug);
  

@override final  String? idOrSlug;

/// Create a copy of CategorieContentEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchContentCategorieContentEventCopyWith<FetchContentCategorieContentEvent> get copyWith => _$FetchContentCategorieContentEventCopyWithImpl<FetchContentCategorieContentEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchContentCategorieContentEvent&&(identical(other.idOrSlug, idOrSlug) || other.idOrSlug == idOrSlug));
}


@override
int get hashCode => Object.hash(runtimeType,idOrSlug);

@override
String toString() {
  return 'CategorieContentEvent.fetchContent(idOrSlug: $idOrSlug)';
}


}

/// @nodoc
abstract mixin class $FetchContentCategorieContentEventCopyWith<$Res> implements $CategorieContentEventCopyWith<$Res> {
  factory $FetchContentCategorieContentEventCopyWith(FetchContentCategorieContentEvent value, $Res Function(FetchContentCategorieContentEvent) _then) = _$FetchContentCategorieContentEventCopyWithImpl;
@override @useResult
$Res call({
 String? idOrSlug
});




}
/// @nodoc
class _$FetchContentCategorieContentEventCopyWithImpl<$Res>
    implements $FetchContentCategorieContentEventCopyWith<$Res> {
  _$FetchContentCategorieContentEventCopyWithImpl(this._self, this._then);

  final FetchContentCategorieContentEvent _self;
  final $Res Function(FetchContentCategorieContentEvent) _then;

/// Create a copy of CategorieContentEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idOrSlug = freezed,}) {
  return _then(FetchContentCategorieContentEvent(
freezed == idOrSlug ? _self.idOrSlug : idOrSlug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
