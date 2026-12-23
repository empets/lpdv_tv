import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_bible_marks_usecase.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/set_bible_mark_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_state.dart';

@injectable
class BibleBookmarksBloc
    extends Bloc<BibleBookmarksEvent, BibleBookmarksState> {
  BibleBookmarksBloc({
    required this.getBibleMarksUsecase,
    required this.setBibleMarkUsecase,
  }) : super(BibleBookmarksState()) {
    on<LoadBibleMarksEvent>(_onLoad);
    on<ToggleBibleMarkEvent>(_onToggle);
  }

  final GetBibleMarksUsecase getBibleMarksUsecase;
  final SetBibleMarkUsecase setBibleMarkUsecase;

  Future<void> _onLoad(
    LoadBibleMarksEvent event,
    Emitter<BibleBookmarksState> emit,
  ) async {
    emit(state.copyWith(marks: const ApiState.load(), actionError: null));
    final result = await getBibleMarksUsecase(EmptyRequest());
    result.fold(
      (failure) => emit(state.copyWith(marks: ApiState.failed(failure.message))),
      (marks) => emit(state.copyWith(marks: ApiState.success(marks.bookmarks))),
    );
  }

  Future<void> _onToggle(
    ToggleBibleMarkEvent event,
    Emitter<BibleBookmarksState> emit,
  ) async {
    final reference = VerseRef(
      book: event.book,
      chapter: event.chapter,
      verse: event.verse,
    );
    final key = reference.key;
    if (state.pendingKeys.contains(key)) return;

    final current = state.marks;
    final currentMarks = current is SuccessState<List<VerseRef>>
        ? current.data
        : const <VerseRef>[];
    final isMarked = currentMarks.any((item) => item.key == key);

    emit(
      state.copyWith(
        pendingKeys: {...state.pendingKeys, key},
        actionError: null,
      ),
    );

    final result = await setBibleMarkUsecase(
      SetBibleMarkParams(
        book: event.book,
        chapter: event.chapter,
        verse: event.verse,
        bookmarked: !isMarked,
      ),
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            pendingKeys: {...state.pendingKeys}..remove(key),
            actionError: failure.message,
          ),
        );
      },
      (_) {
        final updated = isMarked
            ? currentMarks.where((item) => item.key != key).toList()
            : [...currentMarks, reference];
        emit(
          state.copyWith(
            marks: ApiState.success(updated),
            pendingKeys: {...state.pendingKeys}..remove(key),
            actionError: null,
          ),
        );
      },
    );
  }
}
