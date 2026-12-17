import 'package:bloc/bloc.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_home_hero_slides_usecase.dart';
import 'home_hero_event.dart';

/// Bloc that loads hero slides and exposes them as [ApiState].
class HomeHeroBloc extends Bloc<HomeHeroEvent, ApiState<List<HomeHeroSlide>>> {
  final GetHomeHeroSlidesUsecase getHomeHeroSlidesUsecase;

  HomeHeroBloc({required this.getHomeHeroSlidesUsecase})
    : super(const InitialState<List<HomeHeroSlide>>()) {
    on<FetchHomeHeroSlides>((event, emit) async {
      emit(const LoadState<List<HomeHeroSlide>>());
      final slides = await getHomeHeroSlidesUsecase.call(());
      slides.fold(
        (ifLeft) => emit(FailedState<List<HomeHeroSlide>>(ifLeft.toString())),
        (ifRight) => emit(SuccessState<List<HomeHeroSlide>>(ifRight)),
      );
    });
  }
}
