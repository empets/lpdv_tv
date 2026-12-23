// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BibleSearchState {

 String get query; ApiState<List<BibleVerse>> get results; int get total; int get page; bool get isLoadingMore; String? get loadMoreError;
/// Create a copy of BibleSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleSearchStateCopyWith<BibleSearchState> get copyWith => _$BibleSearchStateCopyWithImpl<BibleSearchState>(this as BibleSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleSearchState&&(identical(other.query, query) || other.query == query)&&(identical(other.results, results) || other.results == results)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError));
}


@override
int get hashCode => Object.hash(runtimeType,query,results,total,page,isLoadingMore,loadMoreError);

@override
String toString() {
  return 'BibleSearchState(query: $query, results: $results, total: $total, page: $page, isLoadingMore: $isLoadingMore, loadMoreError: $loadMoreError)';
}


}

/// @nodoc
abstract mixin class $BibleSearchStateCopyWith<$Res>  {
  factory $BibleSearchStateCopyWith(BibleSearchState value, $Res Function(BibleSearchState) _then) = _$BibleSearchStateCopyWithImpl;
@useResult
$Res call({
 String query, ApiState<List<BibleVerse>> results, int total, int page, bool isLoadingMore, String? loadMoreError
});


$ApiStateCopyWith<List<BibleVerse>, $Res> get results;

}
/// @nodoc
class _$BibleSearchStateCopyWithImpl<$Res>
    implements $BibleSearchStateCopyWith<$Res> {
  _$BibleSearchStateCopyWithImpl(this._self, this._then);

  final BibleSearchState _self;
  final $Res Function(BibleSearchState) _then;

/// Create a copy of BibleSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? results = null,Object? total = null,Object? page = null,Object? isLoadingMore = null,Object? loadMoreError = freezed,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleVerse>>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BibleSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleVerse>, $Res> get results {
  
  return $ApiStateCopyWith<List<BibleVerse>, $Res>(_self.results, (value) {
    return _then(_self.copyWith(results: value));
  });
}
}


/// Adds pattern-matching-related methods to [BibleSearchState].
extension BibleSearchStatePatterns on BibleSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleSearchState value)  $default,){
final _that = this;
switch (_that) {
case _BibleSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _BibleSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  ApiState<List<BibleVerse>> results,  int total,  int page,  bool isLoadingMore,  String? loadMoreError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleSearchState() when $default != null:
return $default(_that.query,_that.results,_that.total,_that.page,_that.isLoadingMore,_that.loadMoreError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  ApiState<List<BibleVerse>> results,  int total,  int page,  bool isLoadingMore,  String? loadMoreError)  $default,) {final _that = this;
switch (_that) {
case _BibleSearchState():
return $default(_that.query,_that.results,_that.total,_that.page,_that.isLoadingMore,_that.loadMoreError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  ApiState<List<BibleVerse>> results,  int total,  int page,  bool isLoadingMore,  String? loadMoreError)?  $default,) {final _that = this;
switch (_that) {
case _BibleSearchState() when $default != null:
return $default(_that.query,_that.results,_that.total,_that.page,_that.isLoadingMore,_that.loadMoreError);case _:
  return null;

}
}

}

/// @nodoc


class _BibleSearchState implements BibleSearchState {
   _BibleSearchState({this.query = '', this.results = const ApiState<List<BibleVerse>>.initial(), this.total = 0, this.page = 0, this.isLoadingMore = false, this.loadMoreError});
  

@override@JsonKey() final  String query;
@override@JsonKey() final  ApiState<List<BibleVerse>> results;
@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  bool isLoadingMore;
@override final  String? loadMoreError;

/// Create a copy of BibleSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleSearchStateCopyWith<_BibleSearchState> get copyWith => __$BibleSearchStateCopyWithImpl<_BibleSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleSearchState&&(identical(other.query, query) || other.query == query)&&(identical(other.results, results) || other.results == results)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreError, loadMoreError) || other.loadMoreError == loadMoreError));
}


@override
int get hashCode => Object.hash(runtimeType,query,results,total,page,isLoadingMore,loadMoreError);

@override
String toString() {
  return 'BibleSearchState(query: $query, results: $results, total: $total, page: $page, isLoadingMore: $isLoadingMore, loadMoreError: $loadMoreError)';
}


}

/// @nodoc
abstract mixin class _$BibleSearchStateCopyWith<$Res> implements $BibleSearchStateCopyWith<$Res> {
  factory _$BibleSearchStateCopyWith(_BibleSearchState value, $Res Function(_BibleSearchState) _then) = __$BibleSearchStateCopyWithImpl;
@override @useResult
$Res call({
 String query, ApiState<List<BibleVerse>> results, int total, int page, bool isLoadingMore, String? loadMoreError
});


@override $ApiStateCopyWith<List<BibleVerse>, $Res> get results;

}
/// @nodoc
class __$BibleSearchStateCopyWithImpl<$Res>
    implements _$BibleSearchStateCopyWith<$Res> {
  __$BibleSearchStateCopyWithImpl(this._self, this._then);

  final _BibleSearchState _self;
  final $Res Function(_BibleSearchState) _then;

/// Create a copy of BibleSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? results = null,Object? total = null,Object? page = null,Object? isLoadingMore = null,Object? loadMoreError = freezed,}) {
  return _then(_BibleSearchState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleVerse>>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreError: freezed == loadMoreError ? _self.loadMoreError : loadMoreError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BibleSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleVerse>, $Res> get results {
  
  return $ApiStateCopyWith<List<BibleVerse>, $Res>(_self.results, (value) {
    return _then(_self.copyWith(results: value));
  });
}
}

// dart format on
