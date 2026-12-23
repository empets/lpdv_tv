import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_verse_of_the_day_usecase.dart';

sealed class VerseOfTheDayEvent {
  const VerseOfTheDayEvent();
}

class FetchVerseOfTheDayEvent extends VerseOfTheDayEvent {
  const FetchVerseOfTheDayEvent();
}

@injectable
class VerseOfTheDayBloc
    extends Bloc<VerseOfTheDayEvent, ApiState<BibleVerse?>> {
  VerseOfTheDayBloc({required this.getVerseOfTheDayUsecase})
    : super(const ApiState.initial()) {
    on<FetchVerseOfTheDayEvent>(_onFetch);
  }

  final GetVerseOfTheDayUsecase getVerseOfTheDayUsecase;

  Future<void> _onFetch(
    FetchVerseOfTheDayEvent event,
    Emitter<ApiState<BibleVerse?>> emit,
  ) async {
    emit(const ApiState.load());
    final result = await getVerseOfTheDayUsecase(
      const GetVerseOfTheDayParams(lang: 'fr'),
    );
    result.fold(
      (failure) => emit(ApiState.failed(failure.message)),
      (verse) {
        if (verse.id.isEmpty && verse.text.trim().isEmpty) {
          emit(const ApiState.failed('Verset du jour indisponible'));
          return;
        }
        emit(ApiState.success(verse));
      },
    );
  }
}
