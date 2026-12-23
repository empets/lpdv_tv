// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_reader_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BibleReaderState {

 ApiState<List<BibleTranslation>> get translations; ApiState<List<BibleBook>> get books; ApiState<List<BibleChapter>> get chapters; ApiState<List<BibleVerse>> get verses; BibleTranslation? get selectedTranslation; BibleBook? get selectedBook; BibleChapter? get selectedChapter;
/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleReaderStateCopyWith<BibleReaderState> get copyWith => _$BibleReaderStateCopyWithImpl<BibleReaderState>(this as BibleReaderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleReaderState&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.books, books) || other.books == books)&&(identical(other.chapters, chapters) || other.chapters == chapters)&&(identical(other.verses, verses) || other.verses == verses)&&(identical(other.selectedTranslation, selectedTranslation) || other.selectedTranslation == selectedTranslation)&&(identical(other.selectedBook, selectedBook) || other.selectedBook == selectedBook)&&(identical(other.selectedChapter, selectedChapter) || other.selectedChapter == selectedChapter));
}


@override
int get hashCode => Object.hash(runtimeType,translations,books,chapters,verses,selectedTranslation,selectedBook,selectedChapter);

@override
String toString() {
  return 'BibleReaderState(translations: $translations, books: $books, chapters: $chapters, verses: $verses, selectedTranslation: $selectedTranslation, selectedBook: $selectedBook, selectedChapter: $selectedChapter)';
}


}

/// @nodoc
abstract mixin class $BibleReaderStateCopyWith<$Res>  {
  factory $BibleReaderStateCopyWith(BibleReaderState value, $Res Function(BibleReaderState) _then) = _$BibleReaderStateCopyWithImpl;
@useResult
$Res call({
 ApiState<List<BibleTranslation>> translations, ApiState<List<BibleBook>> books, ApiState<List<BibleChapter>> chapters, ApiState<List<BibleVerse>> verses, BibleTranslation? selectedTranslation, BibleBook? selectedBook, BibleChapter? selectedChapter
});


$ApiStateCopyWith<List<BibleTranslation>, $Res> get translations;$ApiStateCopyWith<List<BibleBook>, $Res> get books;$ApiStateCopyWith<List<BibleChapter>, $Res> get chapters;$ApiStateCopyWith<List<BibleVerse>, $Res> get verses;$BibleTranslationCopyWith<$Res>? get selectedTranslation;$BibleBookCopyWith<$Res>? get selectedBook;$BibleChapterCopyWith<$Res>? get selectedChapter;

}
/// @nodoc
class _$BibleReaderStateCopyWithImpl<$Res>
    implements $BibleReaderStateCopyWith<$Res> {
  _$BibleReaderStateCopyWithImpl(this._self, this._then);

  final BibleReaderState _self;
  final $Res Function(BibleReaderState) _then;

/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? translations = null,Object? books = null,Object? chapters = null,Object? verses = null,Object? selectedTranslation = freezed,Object? selectedBook = freezed,Object? selectedChapter = freezed,}) {
  return _then(_self.copyWith(
translations: null == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleTranslation>>,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleBook>>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleChapter>>,verses: null == verses ? _self.verses : verses // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleVerse>>,selectedTranslation: freezed == selectedTranslation ? _self.selectedTranslation : selectedTranslation // ignore: cast_nullable_to_non_nullable
as BibleTranslation?,selectedBook: freezed == selectedBook ? _self.selectedBook : selectedBook // ignore: cast_nullable_to_non_nullable
as BibleBook?,selectedChapter: freezed == selectedChapter ? _self.selectedChapter : selectedChapter // ignore: cast_nullable_to_non_nullable
as BibleChapter?,
  ));
}
/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleTranslation>, $Res> get translations {
  
  return $ApiStateCopyWith<List<BibleTranslation>, $Res>(_self.translations, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleBook>, $Res> get books {
  
  return $ApiStateCopyWith<List<BibleBook>, $Res>(_self.books, (value) {
    return _then(_self.copyWith(books: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleChapter>, $Res> get chapters {
  
  return $ApiStateCopyWith<List<BibleChapter>, $Res>(_self.chapters, (value) {
    return _then(_self.copyWith(chapters: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleVerse>, $Res> get verses {
  
  return $ApiStateCopyWith<List<BibleVerse>, $Res>(_self.verses, (value) {
    return _then(_self.copyWith(verses: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleTranslationCopyWith<$Res>? get selectedTranslation {
    if (_self.selectedTranslation == null) {
    return null;
  }

  return $BibleTranslationCopyWith<$Res>(_self.selectedTranslation!, (value) {
    return _then(_self.copyWith(selectedTranslation: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleBookCopyWith<$Res>? get selectedBook {
    if (_self.selectedBook == null) {
    return null;
  }

  return $BibleBookCopyWith<$Res>(_self.selectedBook!, (value) {
    return _then(_self.copyWith(selectedBook: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleChapterCopyWith<$Res>? get selectedChapter {
    if (_self.selectedChapter == null) {
    return null;
  }

  return $BibleChapterCopyWith<$Res>(_self.selectedChapter!, (value) {
    return _then(_self.copyWith(selectedChapter: value));
  });
}
}


/// Adds pattern-matching-related methods to [BibleReaderState].
extension BibleReaderStatePatterns on BibleReaderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleReaderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleReaderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleReaderState value)  $default,){
final _that = this;
switch (_that) {
case _BibleReaderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleReaderState value)?  $default,){
final _that = this;
switch (_that) {
case _BibleReaderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiState<List<BibleTranslation>> translations,  ApiState<List<BibleBook>> books,  ApiState<List<BibleChapter>> chapters,  ApiState<List<BibleVerse>> verses,  BibleTranslation? selectedTranslation,  BibleBook? selectedBook,  BibleChapter? selectedChapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleReaderState() when $default != null:
return $default(_that.translations,_that.books,_that.chapters,_that.verses,_that.selectedTranslation,_that.selectedBook,_that.selectedChapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiState<List<BibleTranslation>> translations,  ApiState<List<BibleBook>> books,  ApiState<List<BibleChapter>> chapters,  ApiState<List<BibleVerse>> verses,  BibleTranslation? selectedTranslation,  BibleBook? selectedBook,  BibleChapter? selectedChapter)  $default,) {final _that = this;
switch (_that) {
case _BibleReaderState():
return $default(_that.translations,_that.books,_that.chapters,_that.verses,_that.selectedTranslation,_that.selectedBook,_that.selectedChapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiState<List<BibleTranslation>> translations,  ApiState<List<BibleBook>> books,  ApiState<List<BibleChapter>> chapters,  ApiState<List<BibleVerse>> verses,  BibleTranslation? selectedTranslation,  BibleBook? selectedBook,  BibleChapter? selectedChapter)?  $default,) {final _that = this;
switch (_that) {
case _BibleReaderState() when $default != null:
return $default(_that.translations,_that.books,_that.chapters,_that.verses,_that.selectedTranslation,_that.selectedBook,_that.selectedChapter);case _:
  return null;

}
}

}

/// @nodoc


class _BibleReaderState implements BibleReaderState {
   _BibleReaderState({this.translations = const ApiState<List<BibleTranslation>>.initial(), this.books = const ApiState<List<BibleBook>>.initial(), this.chapters = const ApiState<List<BibleChapter>>.initial(), this.verses = const ApiState<List<BibleVerse>>.initial(), this.selectedTranslation, this.selectedBook, this.selectedChapter});
  

@override@JsonKey() final  ApiState<List<BibleTranslation>> translations;
@override@JsonKey() final  ApiState<List<BibleBook>> books;
@override@JsonKey() final  ApiState<List<BibleChapter>> chapters;
@override@JsonKey() final  ApiState<List<BibleVerse>> verses;
@override final  BibleTranslation? selectedTranslation;
@override final  BibleBook? selectedBook;
@override final  BibleChapter? selectedChapter;

/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleReaderStateCopyWith<_BibleReaderState> get copyWith => __$BibleReaderStateCopyWithImpl<_BibleReaderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleReaderState&&(identical(other.translations, translations) || other.translations == translations)&&(identical(other.books, books) || other.books == books)&&(identical(other.chapters, chapters) || other.chapters == chapters)&&(identical(other.verses, verses) || other.verses == verses)&&(identical(other.selectedTranslation, selectedTranslation) || other.selectedTranslation == selectedTranslation)&&(identical(other.selectedBook, selectedBook) || other.selectedBook == selectedBook)&&(identical(other.selectedChapter, selectedChapter) || other.selectedChapter == selectedChapter));
}


@override
int get hashCode => Object.hash(runtimeType,translations,books,chapters,verses,selectedTranslation,selectedBook,selectedChapter);

@override
String toString() {
  return 'BibleReaderState(translations: $translations, books: $books, chapters: $chapters, verses: $verses, selectedTranslation: $selectedTranslation, selectedBook: $selectedBook, selectedChapter: $selectedChapter)';
}


}

/// @nodoc
abstract mixin class _$BibleReaderStateCopyWith<$Res> implements $BibleReaderStateCopyWith<$Res> {
  factory _$BibleReaderStateCopyWith(_BibleReaderState value, $Res Function(_BibleReaderState) _then) = __$BibleReaderStateCopyWithImpl;
@override @useResult
$Res call({
 ApiState<List<BibleTranslation>> translations, ApiState<List<BibleBook>> books, ApiState<List<BibleChapter>> chapters, ApiState<List<BibleVerse>> verses, BibleTranslation? selectedTranslation, BibleBook? selectedBook, BibleChapter? selectedChapter
});


@override $ApiStateCopyWith<List<BibleTranslation>, $Res> get translations;@override $ApiStateCopyWith<List<BibleBook>, $Res> get books;@override $ApiStateCopyWith<List<BibleChapter>, $Res> get chapters;@override $ApiStateCopyWith<List<BibleVerse>, $Res> get verses;@override $BibleTranslationCopyWith<$Res>? get selectedTranslation;@override $BibleBookCopyWith<$Res>? get selectedBook;@override $BibleChapterCopyWith<$Res>? get selectedChapter;

}
/// @nodoc
class __$BibleReaderStateCopyWithImpl<$Res>
    implements _$BibleReaderStateCopyWith<$Res> {
  __$BibleReaderStateCopyWithImpl(this._self, this._then);

  final _BibleReaderState _self;
  final $Res Function(_BibleReaderState) _then;

/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? translations = null,Object? books = null,Object? chapters = null,Object? verses = null,Object? selectedTranslation = freezed,Object? selectedBook = freezed,Object? selectedChapter = freezed,}) {
  return _then(_BibleReaderState(
translations: null == translations ? _self.translations : translations // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleTranslation>>,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleBook>>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleChapter>>,verses: null == verses ? _self.verses : verses // ignore: cast_nullable_to_non_nullable
as ApiState<List<BibleVerse>>,selectedTranslation: freezed == selectedTranslation ? _self.selectedTranslation : selectedTranslation // ignore: cast_nullable_to_non_nullable
as BibleTranslation?,selectedBook: freezed == selectedBook ? _self.selectedBook : selectedBook // ignore: cast_nullable_to_non_nullable
as BibleBook?,selectedChapter: freezed == selectedChapter ? _self.selectedChapter : selectedChapter // ignore: cast_nullable_to_non_nullable
as BibleChapter?,
  ));
}

/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleTranslation>, $Res> get translations {
  
  return $ApiStateCopyWith<List<BibleTranslation>, $Res>(_self.translations, (value) {
    return _then(_self.copyWith(translations: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleBook>, $Res> get books {
  
  return $ApiStateCopyWith<List<BibleBook>, $Res>(_self.books, (value) {
    return _then(_self.copyWith(books: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleChapter>, $Res> get chapters {
  
  return $ApiStateCopyWith<List<BibleChapter>, $Res>(_self.chapters, (value) {
    return _then(_self.copyWith(chapters: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiStateCopyWith<List<BibleVerse>, $Res> get verses {
  
  return $ApiStateCopyWith<List<BibleVerse>, $Res>(_self.verses, (value) {
    return _then(_self.copyWith(verses: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleTranslationCopyWith<$Res>? get selectedTranslation {
    if (_self.selectedTranslation == null) {
    return null;
  }

  return $BibleTranslationCopyWith<$Res>(_self.selectedTranslation!, (value) {
    return _then(_self.copyWith(selectedTranslation: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleBookCopyWith<$Res>? get selectedBook {
    if (_self.selectedBook == null) {
    return null;
  }

  return $BibleBookCopyWith<$Res>(_self.selectedBook!, (value) {
    return _then(_self.copyWith(selectedBook: value));
  });
}/// Create a copy of BibleReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleChapterCopyWith<$Res>? get selectedChapter {
    if (_self.selectedChapter == null) {
    return null;
  }

  return $BibleChapterCopyWith<$Res>(_self.selectedChapter!, (value) {
    return _then(_self.copyWith(selectedChapter: value));
  });
}
}

// dart format on
