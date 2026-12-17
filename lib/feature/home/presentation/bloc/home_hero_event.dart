import 'package:equatable/equatable.dart';

abstract class HomeHeroEvent extends Equatable {
  const HomeHeroEvent();

  @override
  List<Object?> get props => [];
}

class FetchHomeHeroSlides extends HomeHeroEvent {
  const FetchHomeHeroSlides();
}
