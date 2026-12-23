import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';

part 'reading_plan_detail_state.freezed.dart';

@freezed
abstract class ReadingPlanDetailState with _$ReadingPlanDetailState {
  factory ReadingPlanDetailState({
    @Default(const ApiState<ReadingPlanDetail>.initial())
    ApiState<ReadingPlanDetail> detail,
    @Default(false) bool isStarting,
    @Default(<int>{}) Set<int> pendingDays,
    String? actionError,
  }) = _ReadingPlanDetailState;
}
