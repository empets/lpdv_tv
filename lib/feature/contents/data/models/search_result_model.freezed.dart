// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchHitModel {

 String? get id; String? get title; String? get type; String? get categoryId; String? get intervenantId; int? get publishedAt;
/// Create a copy of SearchHitModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchHitModelCopyWith<SearchHitModel> get copyWith => _$SearchHitModelCopyWithImpl<SearchHitModel>(this as SearchHitModel, _$identity);

  /// Serializes this SearchHitModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchHitModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.intervenantId, intervenantId) || other.intervenantId == intervenantId)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,categoryId,intervenantId,publishedAt);

@override
String toString() {
  return 'SearchHitModel(id: $id, title: $title, type: $type, categoryId: $categoryId, intervenantId: $intervenantId, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class $SearchHitModelCopyWith<$Res>  {
  factory $SearchHitModelCopyWith(SearchHitModel value, $Res Function(SearchHitModel) _then) = _$SearchHitModelCopyWithImpl;
@useResult
$Res call({
 String? id, String? title, String? type, String? categoryId, String? intervenantId, int? publishedAt
});




}
/// @nodoc
class _$SearchHitModelCopyWithImpl<$Res>
    implements $SearchHitModelCopyWith<$Res> {
  _$SearchHitModelCopyWithImpl(this._self, this._then);

  final SearchHitModel _self;
  final $Res Function(SearchHitModel) _then;

/// Create a copy of SearchHitModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? type = freezed,Object? categoryId = freezed,Object? intervenantId = freezed,Object? publishedAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,intervenantId: freezed == intervenantId ? _self.intervenantId : intervenantId // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchHitModel].
extension SearchHitModelPatterns on SearchHitModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchHitModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchHitModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchHitModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchHitModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchHitModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchHitModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? title,  String? type,  String? categoryId,  String? intervenantId,  int? publishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchHitModel() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.categoryId,_that.intervenantId,_that.publishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? title,  String? type,  String? categoryId,  String? intervenantId,  int? publishedAt)  $default,) {final _that = this;
switch (_that) {
case _SearchHitModel():
return $default(_that.id,_that.title,_that.type,_that.categoryId,_that.intervenantId,_that.publishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? title,  String? type,  String? categoryId,  String? intervenantId,  int? publishedAt)?  $default,) {final _that = this;
switch (_that) {
case _SearchHitModel() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.categoryId,_that.intervenantId,_that.publishedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchHitModel implements SearchHitModel {
   _SearchHitModel({this.id, this.title, this.type, this.categoryId, this.intervenantId, this.publishedAt});
  factory _SearchHitModel.fromJson(Map<String, dynamic> json) => _$SearchHitModelFromJson(json);

@override final  String? id;
@override final  String? title;
@override final  String? type;
@override final  String? categoryId;
@override final  String? intervenantId;
@override final  int? publishedAt;

/// Create a copy of SearchHitModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchHitModelCopyWith<_SearchHitModel> get copyWith => __$SearchHitModelCopyWithImpl<_SearchHitModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchHitModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchHitModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.intervenantId, intervenantId) || other.intervenantId == intervenantId)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,categoryId,intervenantId,publishedAt);

@override
String toString() {
  return 'SearchHitModel(id: $id, title: $title, type: $type, categoryId: $categoryId, intervenantId: $intervenantId, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class _$SearchHitModelCopyWith<$Res> implements $SearchHitModelCopyWith<$Res> {
  factory _$SearchHitModelCopyWith(_SearchHitModel value, $Res Function(_SearchHitModel) _then) = __$SearchHitModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? title, String? type, String? categoryId, String? intervenantId, int? publishedAt
});




}
/// @nodoc
class __$SearchHitModelCopyWithImpl<$Res>
    implements _$SearchHitModelCopyWith<$Res> {
  __$SearchHitModelCopyWithImpl(this._self, this._then);

  final _SearchHitModel _self;
  final $Res Function(_SearchHitModel) _then;

/// Create a copy of SearchHitModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? type = freezed,Object? categoryId = freezed,Object? intervenantId = freezed,Object? publishedAt = freezed,}) {
  return _then(_SearchHitModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,intervenantId: freezed == intervenantId ? _self.intervenantId : intervenantId // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$SearchMetaModel {

 int? get total; int? get page; int? get perPage; String? get query;
/// Create a copy of SearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchMetaModelCopyWith<SearchMetaModel> get copyWith => _$SearchMetaModelCopyWithImpl<SearchMetaModel>(this as SearchMetaModel, _$identity);

  /// Serializes this SearchMetaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchMetaModel&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.query, query) || other.query == query));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,perPage,query);

@override
String toString() {
  return 'SearchMetaModel(total: $total, page: $page, perPage: $perPage, query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchMetaModelCopyWith<$Res>  {
  factory $SearchMetaModelCopyWith(SearchMetaModel value, $Res Function(SearchMetaModel) _then) = _$SearchMetaModelCopyWithImpl;
@useResult
$Res call({
 int? total, int? page, int? perPage, String? query
});




}
/// @nodoc
class _$SearchMetaModelCopyWithImpl<$Res>
    implements $SearchMetaModelCopyWith<$Res> {
  _$SearchMetaModelCopyWithImpl(this._self, this._then);

  final SearchMetaModel _self;
  final $Res Function(SearchMetaModel) _then;

/// Create a copy of SearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? page = freezed,Object? perPage = freezed,Object? query = freezed,}) {
  return _then(_self.copyWith(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,perPage: freezed == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchMetaModel].
extension SearchMetaModelPatterns on SearchMetaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchMetaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchMetaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchMetaModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchMetaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchMetaModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchMetaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? total,  int? page,  int? perPage,  String? query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchMetaModel() when $default != null:
return $default(_that.total,_that.page,_that.perPage,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? total,  int? page,  int? perPage,  String? query)  $default,) {final _that = this;
switch (_that) {
case _SearchMetaModel():
return $default(_that.total,_that.page,_that.perPage,_that.query);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? total,  int? page,  int? perPage,  String? query)?  $default,) {final _that = this;
switch (_that) {
case _SearchMetaModel() when $default != null:
return $default(_that.total,_that.page,_that.perPage,_that.query);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchMetaModel implements SearchMetaModel {
   _SearchMetaModel({this.total, this.page, this.perPage, this.query});
  factory _SearchMetaModel.fromJson(Map<String, dynamic> json) => _$SearchMetaModelFromJson(json);

@override final  int? total;
@override final  int? page;
@override final  int? perPage;
@override final  String? query;

/// Create a copy of SearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchMetaModelCopyWith<_SearchMetaModel> get copyWith => __$SearchMetaModelCopyWithImpl<_SearchMetaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchMetaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchMetaModel&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.query, query) || other.query == query));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,perPage,query);

@override
String toString() {
  return 'SearchMetaModel(total: $total, page: $page, perPage: $perPage, query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchMetaModelCopyWith<$Res> implements $SearchMetaModelCopyWith<$Res> {
  factory _$SearchMetaModelCopyWith(_SearchMetaModel value, $Res Function(_SearchMetaModel) _then) = __$SearchMetaModelCopyWithImpl;
@override @useResult
$Res call({
 int? total, int? page, int? perPage, String? query
});




}
/// @nodoc
class __$SearchMetaModelCopyWithImpl<$Res>
    implements _$SearchMetaModelCopyWith<$Res> {
  __$SearchMetaModelCopyWithImpl(this._self, this._then);

  final _SearchMetaModel _self;
  final $Res Function(_SearchMetaModel) _then;

/// Create a copy of SearchMetaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? page = freezed,Object? perPage = freezed,Object? query = freezed,}) {
  return _then(_SearchMetaModel(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,perPage: freezed == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SearchResultModel {

 List<SearchHitModel> get data; SearchMetaModel get meta;
/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultModelCopyWith<SearchResultModel> get copyWith => _$SearchResultModelCopyWithImpl<SearchResultModel>(this as SearchResultModel, _$identity);

  /// Serializes this SearchResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultModel&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),meta);

@override
String toString() {
  return 'SearchResultModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $SearchResultModelCopyWith<$Res>  {
  factory $SearchResultModelCopyWith(SearchResultModel value, $Res Function(SearchResultModel) _then) = _$SearchResultModelCopyWithImpl;
@useResult
$Res call({
 List<SearchHitModel> data, SearchMetaModel meta
});


$SearchMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class _$SearchResultModelCopyWithImpl<$Res>
    implements $SearchResultModelCopyWith<$Res> {
  _$SearchResultModelCopyWithImpl(this._self, this._then);

  final SearchResultModel _self;
  final $Res Function(SearchResultModel) _then;

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<SearchHitModel>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as SearchMetaModel,
  ));
}
/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchMetaModelCopyWith<$Res> get meta {
  
  return $SearchMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchResultModel].
extension SearchResultModelPatterns on SearchResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResultModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SearchHitModel> data,  SearchMetaModel meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
return $default(_that.data,_that.meta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SearchHitModel> data,  SearchMetaModel meta)  $default,) {final _that = this;
switch (_that) {
case _SearchResultModel():
return $default(_that.data,_that.meta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SearchHitModel> data,  SearchMetaModel meta)?  $default,) {final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
return $default(_that.data,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchResultModel implements SearchResultModel {
   _SearchResultModel({required final  List<SearchHitModel> data, required this.meta}): _data = data;
  factory _SearchResultModel.fromJson(Map<String, dynamic> json) => _$SearchResultModelFromJson(json);

 final  List<SearchHitModel> _data;
@override List<SearchHitModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  SearchMetaModel meta;

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultModelCopyWith<_SearchResultModel> get copyWith => __$SearchResultModelCopyWithImpl<_SearchResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultModel&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),meta);

@override
String toString() {
  return 'SearchResultModel(data: $data, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$SearchResultModelCopyWith<$Res> implements $SearchResultModelCopyWith<$Res> {
  factory _$SearchResultModelCopyWith(_SearchResultModel value, $Res Function(_SearchResultModel) _then) = __$SearchResultModelCopyWithImpl;
@override @useResult
$Res call({
 List<SearchHitModel> data, SearchMetaModel meta
});


@override $SearchMetaModelCopyWith<$Res> get meta;

}
/// @nodoc
class __$SearchResultModelCopyWithImpl<$Res>
    implements _$SearchResultModelCopyWith<$Res> {
  __$SearchResultModelCopyWithImpl(this._self, this._then);

  final _SearchResultModel _self;
  final $Res Function(_SearchResultModel) _then;

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? meta = null,}) {
  return _then(_SearchResultModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<SearchHitModel>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as SearchMetaModel,
  ));
}

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchMetaModelCopyWith<$Res> get meta {
  
  return $SearchMetaModelCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}

// dart format on
