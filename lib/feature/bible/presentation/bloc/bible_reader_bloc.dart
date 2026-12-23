import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_books_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_chapters_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_translations_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_verses_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_state.dart';

@injectable
class BibleReaderBloc extends Bloc<BibleReaderEvent, BibleReaderState> {
  BibleReaderBloc({
    required this.getBibleTranslationsUsecase,
    required this.getBibleBooksUsecase,
    required this.getBibleChaptersUsecase,
    required this.getBibleVersesUsecase,
  }) : super(BibleReaderState()) {
    on<LoadBibleEvent>(_onLoad);
    on<SelectTranslationEvent>(_onSelectTranslation);
    on<SelectBookEvent>(_onSelectBook);
    on<SelectChapterEvent>(_onSelectChapter);
    on<GoToPreviousChapterEvent>(_onPreviousChapter);
    on<GoToNextChapterEvent>(_onNextChapter);
    on<RetryBibleReaderEvent>(_onRetry);
    on<NavigateBackBibleEvent>(_onBack);
  }

  final GetBibleTranslationsUsecase getBibleTranslationsUsecase;
  final GetBibleBooksUsecase getBibleBooksUsecase;
  final GetBibleChaptersUsecase getBibleChaptersUsecase;
  final GetBibleVersesUsecase getBibleVersesUsecase;

  String? _requestedTranslation;
  String? _initialBook;
  int? _initialChapter;

  Future<void> _onLoad(
    LoadBibleEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    _requestedTranslation = event.translation;
    _initialBook = event.initialBook;
    _initialChapter = event.initialChapter;
    await _start(emit);
  }

  void _onBack(
    NavigateBackBibleEvent event,
    Emitter<BibleReaderState> emit,
  ) {
    if (state.selectedChapter != null) {
      emit(
        state.copyWith(
          selectedChapter: null,
          verses: const ApiState.initial(),
        ),
      );
      return;
    }
    if (state.selectedBook != null) {
      emit(
        state.copyWith(
          selectedBook: null,
          chapters: const ApiState.initial(),
          verses: const ApiState.initial(),
        ),
      );
    }
  }

  Future<void> _onRetry(
    RetryBibleReaderEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    if (state.translations is! SuccessState<List<BibleTranslation>> ||
        state.selectedTranslation == null) {
      await _start(emit);
      return;
    }
    final book = state.selectedBook;
    final chapter = state.selectedChapter;
    final translationCode = state.selectedTranslation!.code;
    if (book == null) {
      await _loadBooks(emit, selectedCode: translationCode);
      return;
    }
    if (chapter == null) {
      await _loadChapters(emit, book);
      return;
    }
    await _openChapter(emit, book, chapter);
  }

  Future<void> _start(Emitter<BibleReaderState> emit) async {
    emit(
      state.copyWith(
        translations: const ApiState.load(),
        books: const ApiState.initial(),
        chapters: const ApiState.initial(),
        verses: const ApiState.initial(),
        selectedTranslation: null,
        selectedBook: null,
        selectedChapter: null,
      ),
    );

    final result = await getBibleTranslationsUsecase(EmptyRequest());
    List<BibleTranslation>? translations;
    result.fold(
      (failure) {
        emit(
          state.copyWith(translations: ApiState.failed(failure.message)),
        );
      },
      (items) {
        translations = items;
      },
    );
    final loadedTranslations = translations;
    if (loadedTranslations == null) return;
    if (loadedTranslations.isEmpty) {
      emit(
        state.copyWith(
          translations: const ApiState.failed('Aucune traduction disponible'),
        ),
      );
      return;
    }

    final selected = _pickTranslation(
      loadedTranslations,
      _requestedTranslation,
    );
    emit(
      state.copyWith(
        translations: ApiState.success(loadedTranslations),
        selectedTranslation: selected,
      ),
    );
    await _loadBooks(emit, selectedCode: selected.code);
  }

  BibleTranslation _pickTranslation(
    List<BibleTranslation> translations,
    String? requestedCode,
  ) {
    if (requestedCode != null) {
      for (final translation in translations) {
        if (translation.code.toLowerCase() == requestedCode.toLowerCase()) {
          return translation;
        }
      }
    }
    for (final translation in translations) {
      if (translation.isDefault) return translation;
    }
    return translations.first;
  }

  Future<void> _loadBooks(
    Emitter<BibleReaderState> emit, {
    String? selectedCode,
  }) async {
    emit(state.copyWith(books: const ApiState.load()));
    final result = await getBibleBooksUsecase(
      GetBibleBooksParams(translation: selectedCode, lang: 'fr'),
    );
    List<BibleBook>? books;
    result.fold(
      (failure) {
        emit(state.copyWith(books: ApiState.failed(failure.message)));
      },
      (items) {
        books = items;
        emit(state.copyWith(books: ApiState.success(items)));
      },
    );
    final loadedBooks = books;
    if (loadedBooks == null) return;

    final initialBook = _initialBook;
    final initialChapter = _initialChapter;
    if (initialBook != null && initialChapter != null) {
      _initialBook = null;
      _initialChapter = null;
      final target = _findBook(loadedBooks, initialBook);
      if (target != null) {
        await _openBook(emit, target, chapter: initialChapter);
      }
    }
  }

  BibleBook? _findBook(List<BibleBook> books, String codeOrBook) {
    final needle = codeOrBook.toLowerCase();
    for (final book in books) {
      if (book.book.toLowerCase() == needle ||
          (book.code?.toLowerCase() == needle)) {
        return book;
      }
    }
    return null;
  }

  Future<void> _onSelectBook(
    SelectBookEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    await _openBook(emit, event.book);
  }

  Future<void> _openBook(
    Emitter<BibleReaderState> emit,
    BibleBook book, {
    int? chapter,
  }) async {
    emit(
      state.copyWith(
        selectedBook: book,
        selectedChapter: null,
        chapters: const ApiState.load(),
        verses: const ApiState.initial(),
      ),
    );
    final result = await getBibleChaptersUsecase(
      GetBibleChaptersParams(
        book: book.book,
        translation: state.selectedTranslation?.code,
      ),
    );
    List<BibleChapter>? chapters;
    result.fold(
      (failure) {
        emit(state.copyWith(chapters: ApiState.failed(failure.message)));
      },
      (items) {
        chapters = items;
        emit(state.copyWith(chapters: ApiState.success(items)));
      },
    );
    final loadedChapters = chapters;
    if (loadedChapters == null || chapter == null) return;

    BibleChapter? target;
    for (final candidate in loadedChapters) {
      if (candidate.chapter == chapter) {
        target = candidate;
        break;
      }
    }
    target ??= BibleChapter(chapter: chapter);
    await _openChapter(emit, book, target);
  }

  Future<void> _onSelectChapter(
    SelectChapterEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    final book = state.selectedBook;
    if (book == null) return;
    await _openChapter(emit, book, event.chapter);
  }

  Future<void> _loadChapters(
    Emitter<BibleReaderState> emit,
    BibleBook book,
  ) async {
    emit(state.copyWith(chapters: const ApiState.load()));
    final result = await getBibleChaptersUsecase(
      GetBibleChaptersParams(
        book: book.book,
        translation: state.selectedTranslation?.code,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(chapters: ApiState.failed(failure.message))),
      (items) => emit(state.copyWith(chapters: ApiState.success(items))),
    );
  }

  Future<void> _openChapter(
    Emitter<BibleReaderState> emit,
    BibleBook book,
    BibleChapter chapter,
  ) async {
    emit(
      state.copyWith(
        selectedChapter: chapter,
        verses: const ApiState.load(),
      ),
    );
    final result = await getBibleVersesUsecase(
      GetBibleVersesParams(
        book: book.book,
        chapter: chapter.chapter,
        translation: state.selectedTranslation?.code,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(verses: ApiState.failed(failure.message))),
      (items) => emit(state.copyWith(verses: ApiState.success(items))),
    );
  }

  Future<void> _onPreviousChapter(
    GoToPreviousChapterEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    await _moveChapter(emit, -1);
  }

  Future<void> _onNextChapter(
    GoToNextChapterEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    await _moveChapter(emit, 1);
  }

  Future<void> _moveChapter(
    Emitter<BibleReaderState> emit,
    int delta,
  ) async {
    final book = state.selectedBook;
    final chapter = state.selectedChapter;
    final chaptersState = state.chapters;
    if (book == null ||
        chapter == null ||
        chaptersState is! SuccessState<List<BibleChapter>>) {
      return;
    }
    final chapters = chaptersState.data;
    final index = chapters.indexWhere(
      (item) => item.chapter == chapter.chapter,
    );
    if (index == -1) return;
    final targetIndex = index + delta;
    if (targetIndex < 0 || targetIndex >= chapters.length) return;
    await _openChapter(emit, book, chapters[targetIndex]);
  }

  Future<void> _onSelectTranslation(
    SelectTranslationEvent event,
    Emitter<BibleReaderState> emit,
  ) async {
    final translationsState = state.translations;
    if (translationsState is! SuccessState<List<BibleTranslation>>) return;
    BibleTranslation? selected;
    for (final translation in translationsState.data) {
      if (translation.code.toLowerCase() == event.code.toLowerCase()) {
        selected = translation;
        break;
      }
    }
    if (selected == null) return;
    _requestedTranslation = selected.code;
    emit(
      state.copyWith(
        selectedTranslation: selected,
        books: const ApiState.load(),
      ),
    );
    await _loadBooks(emit, selectedCode: selected.code);
    final book = state.selectedBook;
    if (book == null) return;
    await _loadChapters(emit, book);
    final chapter = state.selectedChapter;
    if (chapter == null) return;
    await _openChapter(emit, book, chapter);
  }
}
