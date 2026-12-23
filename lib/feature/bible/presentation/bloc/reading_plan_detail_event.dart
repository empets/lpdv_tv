sealed class ReadingPlanDetailEvent {
  const ReadingPlanDetailEvent();
}

class FetchReadingPlanEvent extends ReadingPlanDetailEvent {
  const FetchReadingPlanEvent(this.slug);

  final String slug;
}

class StartReadingPlanEvent extends ReadingPlanDetailEvent {
  const StartReadingPlanEvent(this.slug);

  final String slug;
}

class MarkReadingPlanDayEvent extends ReadingPlanDetailEvent {
  const MarkReadingPlanDayEvent({
    required this.slug,
    required this.dayNumber,
  });

  final String slug;
  final int dayNumber;
}
