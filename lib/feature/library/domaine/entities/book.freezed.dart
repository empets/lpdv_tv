// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookAuthor {

 String get id; String get name; String get slug; BookAuthorIntervenant? get intervenant;
/// Create a copy of BookAuthor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookAuthorCopyWith<BookAuthor> get copyWith => _$BookAuthorCopyWithImpl<BookAuthor>(this as BookAuthor, _$identity);

  /// Serializes this BookAuthor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,intervenant);

@override
String toString() {
  return 'BookAuthor(id: $id, name: $name, slug: $slug, intervenant: $intervenant)';
}


}

/// @nodoc
abstract mixin class $BookAuthorCopyWith<$Res>  {
  factory $BookAuthorCopyWith(BookAuthor value, $Res Function(BookAuthor) _then) = _$BookAuthorCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug, BookAuthorIntervenant? intervenant
});


$BookAuthorIntervenantCopyWith<$Res>? get intervenant;

}
/// @nodoc
class _$BookAuthorCopyWithImpl<$Res>
    implements $BookAuthorCopyWith<$Res> {
  _$BookAuthorCopyWithImpl(this._self, this._then);

  final BookAuthor _self;
  final $Res Function(BookAuthor) _then;

/// Create a copy of BookAuthor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? intervenant = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as BookAuthorIntervenant?,
  ));
}
/// Create a copy of BookAuthor
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorIntervenantCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $BookAuthorIntervenantCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookAuthor].
extension BookAuthorPatterns on BookAuthor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookAuthor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookAuthor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookAuthor value)  $default,){
final _that = this;
switch (_that) {
case _BookAuthor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookAuthor value)?  $default,){
final _that = this;
switch (_that) {
case _BookAuthor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  BookAuthorIntervenant? intervenant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookAuthor() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.intervenant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  BookAuthorIntervenant? intervenant)  $default,) {final _that = this;
switch (_that) {
case _BookAuthor():
return $default(_that.id,_that.name,_that.slug,_that.intervenant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug,  BookAuthorIntervenant? intervenant)?  $default,) {final _that = this;
switch (_that) {
case _BookAuthor() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.intervenant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookAuthor implements BookAuthor {
   _BookAuthor({required this.id, required this.name, required this.slug, this.intervenant});
  factory _BookAuthor.fromJson(Map<String, dynamic> json) => _$BookAuthorFromJson(json);

@override final  String id;
@override final  String name;
@override final  String slug;
@override final  BookAuthorIntervenant? intervenant;

/// Create a copy of BookAuthor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookAuthorCopyWith<_BookAuthor> get copyWith => __$BookAuthorCopyWithImpl<_BookAuthor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookAuthorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.intervenant, intervenant) || other.intervenant == intervenant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,intervenant);

@override
String toString() {
  return 'BookAuthor(id: $id, name: $name, slug: $slug, intervenant: $intervenant)';
}


}

/// @nodoc
abstract mixin class _$BookAuthorCopyWith<$Res> implements $BookAuthorCopyWith<$Res> {
  factory _$BookAuthorCopyWith(_BookAuthor value, $Res Function(_BookAuthor) _then) = __$BookAuthorCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug, BookAuthorIntervenant? intervenant
});


@override $BookAuthorIntervenantCopyWith<$Res>? get intervenant;

}
/// @nodoc
class __$BookAuthorCopyWithImpl<$Res>
    implements _$BookAuthorCopyWith<$Res> {
  __$BookAuthorCopyWithImpl(this._self, this._then);

  final _BookAuthor _self;
  final $Res Function(_BookAuthor) _then;

/// Create a copy of BookAuthor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? intervenant = freezed,}) {
  return _then(_BookAuthor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,intervenant: freezed == intervenant ? _self.intervenant : intervenant // ignore: cast_nullable_to_non_nullable
as BookAuthorIntervenant?,
  ));
}

/// Create a copy of BookAuthor
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorIntervenantCopyWith<$Res>? get intervenant {
    if (_self.intervenant == null) {
    return null;
  }

  return $BookAuthorIntervenantCopyWith<$Res>(_self.intervenant!, (value) {
    return _then(_self.copyWith(intervenant: value));
  });
}
}


/// @nodoc
mixin _$BookAuthorIntervenant {

 String get slug; String get name;
/// Create a copy of BookAuthorIntervenant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookAuthorIntervenantCopyWith<BookAuthorIntervenant> get copyWith => _$BookAuthorIntervenantCopyWithImpl<BookAuthorIntervenant>(this as BookAuthorIntervenant, _$identity);

  /// Serializes this BookAuthorIntervenant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookAuthorIntervenant&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,name);

@override
String toString() {
  return 'BookAuthorIntervenant(slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class $BookAuthorIntervenantCopyWith<$Res>  {
  factory $BookAuthorIntervenantCopyWith(BookAuthorIntervenant value, $Res Function(BookAuthorIntervenant) _then) = _$BookAuthorIntervenantCopyWithImpl;
@useResult
$Res call({
 String slug, String name
});




}
/// @nodoc
class _$BookAuthorIntervenantCopyWithImpl<$Res>
    implements $BookAuthorIntervenantCopyWith<$Res> {
  _$BookAuthorIntervenantCopyWithImpl(this._self, this._then);

  final BookAuthorIntervenant _self;
  final $Res Function(BookAuthorIntervenant) _then;

/// Create a copy of BookAuthorIntervenant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? name = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookAuthorIntervenant].
extension BookAuthorIntervenantPatterns on BookAuthorIntervenant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookAuthorIntervenant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookAuthorIntervenant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookAuthorIntervenant value)  $default,){
final _that = this;
switch (_that) {
case _BookAuthorIntervenant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookAuthorIntervenant value)?  $default,){
final _that = this;
switch (_that) {
case _BookAuthorIntervenant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookAuthorIntervenant() when $default != null:
return $default(_that.slug,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String name)  $default,) {final _that = this;
switch (_that) {
case _BookAuthorIntervenant():
return $default(_that.slug,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String name)?  $default,) {final _that = this;
switch (_that) {
case _BookAuthorIntervenant() when $default != null:
return $default(_that.slug,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookAuthorIntervenant implements BookAuthorIntervenant {
   _BookAuthorIntervenant({required this.slug, required this.name});
  factory _BookAuthorIntervenant.fromJson(Map<String, dynamic> json) => _$BookAuthorIntervenantFromJson(json);

@override final  String slug;
@override final  String name;

/// Create a copy of BookAuthorIntervenant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookAuthorIntervenantCopyWith<_BookAuthorIntervenant> get copyWith => __$BookAuthorIntervenantCopyWithImpl<_BookAuthorIntervenant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookAuthorIntervenantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookAuthorIntervenant&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,name);

@override
String toString() {
  return 'BookAuthorIntervenant(slug: $slug, name: $name)';
}


}

/// @nodoc
abstract mixin class _$BookAuthorIntervenantCopyWith<$Res> implements $BookAuthorIntervenantCopyWith<$Res> {
  factory _$BookAuthorIntervenantCopyWith(_BookAuthorIntervenant value, $Res Function(_BookAuthorIntervenant) _then) = __$BookAuthorIntervenantCopyWithImpl;
@override @useResult
$Res call({
 String slug, String name
});




}
/// @nodoc
class __$BookAuthorIntervenantCopyWithImpl<$Res>
    implements _$BookAuthorIntervenantCopyWith<$Res> {
  __$BookAuthorIntervenantCopyWithImpl(this._self, this._then);

  final _BookAuthorIntervenant _self;
  final $Res Function(_BookAuthorIntervenant) _then;

/// Create a copy of BookAuthorIntervenant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? name = null,}) {
  return _then(_BookAuthorIntervenant(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BookTranslations {

 String? get title; String? get description; String? get category;
/// Create a copy of BookTranslations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookTranslationsCopyWith<BookTranslations> get copyWith => _$BookTranslationsCopyWithImpl<BookTranslations>(this as BookTranslations, _$identity);

  /// Serializes this BookTranslations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookTranslations&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,category);

@override
String toString() {
  return 'BookTranslations(title: $title, description: $description, category: $category)';
}


}

/// @nodoc
abstract mixin class $BookTranslationsCopyWith<$Res>  {
  factory $BookTranslationsCopyWith(BookTranslations value, $Res Function(BookTranslations) _then) = _$BookTranslationsCopyWithImpl;
@useResult
$Res call({
 String? title, String? description, String? category
});




}
/// @nodoc
class _$BookTranslationsCopyWithImpl<$Res>
    implements $BookTranslationsCopyWith<$Res> {
  _$BookTranslationsCopyWithImpl(this._self, this._then);

  final BookTranslations _self;
  final $Res Function(BookTranslations) _then;

/// Create a copy of BookTranslations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? description = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookTranslations].
extension BookTranslationsPatterns on BookTranslations {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookTranslations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookTranslations() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookTranslations value)  $default,){
final _that = this;
switch (_that) {
case _BookTranslations():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookTranslations value)?  $default,){
final _that = this;
switch (_that) {
case _BookTranslations() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? description,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookTranslations() when $default != null:
return $default(_that.title,_that.description,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? description,  String? category)  $default,) {final _that = this;
switch (_that) {
case _BookTranslations():
return $default(_that.title,_that.description,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? description,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _BookTranslations() when $default != null:
return $default(_that.title,_that.description,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookTranslations implements BookTranslations {
   _BookTranslations({this.title, this.description, this.category});
  factory _BookTranslations.fromJson(Map<String, dynamic> json) => _$BookTranslationsFromJson(json);

@override final  String? title;
@override final  String? description;
@override final  String? category;

/// Create a copy of BookTranslations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookTranslationsCopyWith<_BookTranslations> get copyWith => __$BookTranslationsCopyWithImpl<_BookTranslations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookTranslationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookTranslations&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,category);

@override
String toString() {
  return 'BookTranslations(title: $title, description: $description, category: $category)';
}


}

/// @nodoc
abstract mixin class _$BookTranslationsCopyWith<$Res> implements $BookTranslationsCopyWith<$Res> {
  factory _$BookTranslationsCopyWith(_BookTranslations value, $Res Function(_BookTranslations) _then) = __$BookTranslationsCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? description, String? category
});




}
/// @nodoc
class __$BookTranslationsCopyWithImpl<$Res>
    implements _$BookTranslationsCopyWith<$Res> {
  __$BookTranslationsCopyWithImpl(this._self, this._then);

  final _BookTranslations _self;
  final $Res Function(_BookTranslations) _then;

/// Create a copy of BookTranslations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? description = freezed,Object? category = freezed,}) {
  return _then(_BookTranslations(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Book {

 String get id; String get slug; String get title; String get format; BookTranslations? get translations; String? get description; String? get coverUrl; BookAuthor? get author; double? get priceCents; String? get currency; bool? get isFree; bool? get hasFile; bool? get hasSample; int? get downloadsCount; String? get category;
/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookCopyWith<Book> get copyWith => _$BookCopyWithImpl<Book>(this as Book, _$identity);

  /// Serializes this Book to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Book&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.format, format) || other.format == format)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.hasFile, hasFile) || other.hasFile == hasFile)&&(identical(other.hasSample, hasSample) || other.hasSample == hasSample)&&(identical(other.downloadsCount, downloadsCount) || other.downloadsCount == downloadsCount)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,format,translations,description,coverUrl,author,priceCents,currency,isFree,hasFile,hasSample,downloadsCount,category);

@override
String toString() {
  return 'Book(id: $id, slug: $slug, title: $title, format: $format, translations: $translations, description: $description, coverUrl: $coverUrl, author: $author, priceCents: $priceCents, currency: $currency, isFree: $isFree, hasFile: $hasFile, hasSample: $hasSample, downloadsCount: $downloadsCount, category: $category)';
}


}

/// @nodoc
abstract mixin class $BookCopyWith<$Res>  {
  factory $BookCopyWith(Book value, $Res Function(Book) _then) = _$BookCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String title, String format, BookTranslations? translations, String? description, String? coverUrl, BookAuthor? author, double? priceCents, String? currency, bool? isFree, bool? hasFile, bool? hasSample, int? downloadsCount, String? category
});


$BookTranslationsCopyWith<$Res>? get translations;$BookAuthorCopyWith<$Res>? get author;

}
/// @nodoc
class _$BookCopyWithImpl<$Res>
    implements $BookCopyWith<$Res> {
  _$BookCopyWithImpl(this._self, this._then);

  final Book _self;
  final $Res Function(Book) _then;

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? format = null,Object? translations = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? author = freezed,Object? priceCents = freezed,Object? currency = freezed,Object? isFree = freezed,Object? hasFile = freezed,Object? hasSample = freezed,Object? downloadsCount = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as BookTranslations?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as BookAuthor?,priceCents: freezed == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,isFree: freezed == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool?,hasFile: freezed == hasFile ? _self.hasFile : hasFile // ignore: cast_nullable_to_non_nullable
as bool?,hasSample: freezed == hasSample ? _self.hasSample : hasSample // ignore: cast_nullable_to_non_nullable
as bool?,downloadsCount: freezed == downloadsCount ? _self.downloadsCount : downloadsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $BookTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $BookAuthorCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [Book].
extension BookPatterns on Book {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Book value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Book() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Book value)  $default,){
final _that = this;
switch (_that) {
case _Book():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Book value)?  $default,){
final _that = this;
switch (_that) {
case _Book() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String format,  BookTranslations? translations,  String? description,  String? coverUrl,  BookAuthor? author,  double? priceCents,  String? currency,  bool? isFree,  bool? hasFile,  bool? hasSample,  int? downloadsCount,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Book() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.format,_that.translations,_that.description,_that.coverUrl,_that.author,_that.priceCents,_that.currency,_that.isFree,_that.hasFile,_that.hasSample,_that.downloadsCount,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String title,  String format,  BookTranslations? translations,  String? description,  String? coverUrl,  BookAuthor? author,  double? priceCents,  String? currency,  bool? isFree,  bool? hasFile,  bool? hasSample,  int? downloadsCount,  String? category)  $default,) {final _that = this;
switch (_that) {
case _Book():
return $default(_that.id,_that.slug,_that.title,_that.format,_that.translations,_that.description,_that.coverUrl,_that.author,_that.priceCents,_that.currency,_that.isFree,_that.hasFile,_that.hasSample,_that.downloadsCount,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String title,  String format,  BookTranslations? translations,  String? description,  String? coverUrl,  BookAuthor? author,  double? priceCents,  String? currency,  bool? isFree,  bool? hasFile,  bool? hasSample,  int? downloadsCount,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _Book() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.format,_that.translations,_that.description,_that.coverUrl,_that.author,_that.priceCents,_that.currency,_that.isFree,_that.hasFile,_that.hasSample,_that.downloadsCount,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Book implements Book {
   _Book({required this.id, required this.slug, required this.title, required this.format, this.translations, this.description, this.coverUrl, this.author, this.priceCents, this.currency, this.isFree, this.hasFile, this.hasSample, this.downloadsCount, this.category});
  factory _Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String title;
@override final  String format;
@override final  BookTranslations? translations;
@override final  String? description;
@override final  String? coverUrl;
@override final  BookAuthor? author;
@override final  double? priceCents;
@override final  String? currency;
@override final  bool? isFree;
@override final  bool? hasFile;
@override final  bool? hasSample;
@override final  int? downloadsCount;
@override final  String? category;

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookCopyWith<_Book> get copyWith => __$BookCopyWithImpl<_Book>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Book&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.format, format) || other.format == format)&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.hasFile, hasFile) || other.hasFile == hasFile)&&(identical(other.hasSample, hasSample) || other.hasSample == hasSample)&&(identical(other.downloadsCount, downloadsCount) || other.downloadsCount == downloadsCount)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,title,format,translations,description,coverUrl,author,priceCents,currency,isFree,hasFile,hasSample,downloadsCount,category);

@override
String toString() {
  return 'Book(id: $id, slug: $slug, title: $title, format: $format, translations: $translations, description: $description, coverUrl: $coverUrl, author: $author, priceCents: $priceCents, currency: $currency, isFree: $isFree, hasFile: $hasFile, hasSample: $hasSample, downloadsCount: $downloadsCount, category: $category)';
}


}

/// @nodoc
abstract mixin class _$BookCopyWith<$Res> implements $BookCopyWith<$Res> {
  factory _$BookCopyWith(_Book value, $Res Function(_Book) _then) = __$BookCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String title, String format, BookTranslations? translations, String? description, String? coverUrl, BookAuthor? author, double? priceCents, String? currency, bool? isFree, bool? hasFile, bool? hasSample, int? downloadsCount, String? category
});


@override $BookTranslationsCopyWith<$Res>? get translations;@override $BookAuthorCopyWith<$Res>? get author;

}
/// @nodoc
class __$BookCopyWithImpl<$Res>
    implements _$BookCopyWith<$Res> {
  __$BookCopyWithImpl(this._self, this._then);

  final _Book _self;
  final $Res Function(_Book) _then;

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? format = null,Object? translations = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? author = freezed,Object? priceCents = freezed,Object? currency = freezed,Object? isFree = freezed,Object? hasFile = freezed,Object? hasSample = freezed,Object? downloadsCount = freezed,Object? category = freezed,}) {
  return _then(_Book(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,translations: freezed == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as BookTranslations?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as BookAuthor?,priceCents: freezed == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,isFree: freezed == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool?,hasFile: freezed == hasFile ? _self.hasFile : hasFile // ignore: cast_nullable_to_non_nullable
as bool?,hasSample: freezed == hasSample ? _self.hasSample : hasSample // ignore: cast_nullable_to_non_nullable
as bool?,downloadsCount: freezed == downloadsCount ? _self.downloadsCount : downloadsCount // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookTranslationsCopyWith<$Res>? get translations {
    if (_self.translations == null) {
    return null;
  }

  return $BookTranslationsCopyWith<$Res>(_self.translations!, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookAuthorCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $BookAuthorCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

// dart format on
