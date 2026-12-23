import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_day.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plan_detail_state.dart';
import 'package:lpdv_tv/feature/bible/presentation/widget/bible_state_views.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ReadingPlanDetailScreen extends StatelessWidget {
  const ReadingPlanDetailScreen({super.key, required this.plan});

  final ReadingPlanSummary plan;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ReadingPlanDetailBloc>()
            ..add(FetchReadingPlanEvent(plan.slug)),
      child: _ReadingPlanDetailView(plan: plan),
    );
  }
}

class _ReadingPlanDetailView extends StatelessWidget {
  const _ReadingPlanDetailView({required this.plan});

  final ReadingPlanSummary plan;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocListener<ReadingPlanDetailBloc, ReadingPlanDetailState>(
      listenWhen: (previous, current) =>
          previous.actionError != current.actionError &&
          current.actionError != null,
      listener: (context, state) {
        AppAlert.showError(context, state.actionError ?? '');
      },
      child: Scaffold(
        backgroundColor: palette.canvas,
        appBar: AppBar(
          backgroundColor: palette.canvas,
          elevation: 0,
          leading: IconButton(
            tooltip: 'Retour',
            icon: SvgPicture.asset(
              assets.images.navigator.arrowBack.path,
              colorFilter: ColorFilter.mode(
                palette.text,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          iconTheme: IconThemeData(color: palette.text),
        ),
        body: BlocBuilder<ReadingPlanDetailBloc, ReadingPlanDetailState>(
          builder: (context, state) {
            final detailState = state.detail;
            if (detailState is InitialState<ReadingPlanDetail> ||
                detailState is LoadState<ReadingPlanDetail>) {
              return const BibleLoadingView();
            }
            if (detailState is FailedState<ReadingPlanDetail>) {
              return BibleErrorView(
                message: detailState.message,
                fallback: 'Impossible de charger le plan.',
                onRetry: () => context.read<ReadingPlanDetailBloc>().add(
                  FetchReadingPlanEvent(plan.slug),
                ),
              );
            }
            final detail = detailState is SuccessState<ReadingPlanDetail>
                ? detailState.data
                : null;
            if (detail == null) {
              return const BibleEmptyView(message: 'Plan indisponible.');
            }
            final progress = detail.userProgress;
            final completedDays = progress?.completedDays ?? const <int>[];
            final started = progress != null;
            return ListView(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
              children: [
                Text(
                  detail.title,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (detail.description != null &&
                    detail.description!.trim().isNotEmpty) ...[
                  SizedBox(height: 6.h),
                  Text(
                    detail.description!,
                    style: GoogleFonts.roboto(
                      color: palette.muted,
                      fontSize: 13.sp,
                      height: 1.4,
                    ),
                  ),
                ],
                SizedBox(height: 6.h),
                Text(
                  '${detail.durationDays} jours',
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (!started) ...[
                  SizedBox(height: 12.h),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MyColors.primaryOrange,
                      foregroundColor: MyColors.primaryWhite,
                    ),
                    onPressed: state.isStarting
                        ? null
                        : () => context.read<ReadingPlanDetailBloc>().add(
                            StartReadingPlanEvent(plan.slug),
                          ),
                    child: state.isStarting
                        ? SizedBox(
                            width: 16.r,
                            height: 16.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: MyColors.primaryWhite,
                            ),
                          )
                        : const Text('Commencer'),
                  ),
                ] else ...[
                  SizedBox(height: 10.h),
                  Text(
                    '${completedDays.length}/${detail.durationDays} jours complétés · '
                    'Jour courant : ${progress.currentDay}',
                    style: GoogleFonts.roboto(
                      color: MyColors.primaryOrange,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                SizedBox(height: 8.h),
                for (final day in detail.days)
                  _DayTile(
                    day: day,
                    started: started,
                    isCompleted: completedDays.contains(day.dayNumber),
                    isPending: state.pendingDays.contains(day.dayNumber),
                    slug: plan.slug,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DayTile extends StatelessWidget {
  const _DayTile({
    required this.day,
    required this.started,
    required this.isCompleted,
    required this.isPending,
    required this.slug,
  });

  final ReadingPlanDay day;
  final bool started;
  final bool isCompleted;
  final bool isPending;
  final String slug;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final references = day.references
        .map((reference) => '${reference.book} ${reference.chapters}')
        .join(', ');
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  day.title == null || day.title!.trim().isEmpty
                      ? 'Jour ${day.dayNumber}'
                      : 'Jour ${day.dayNumber} · ${day.title}',
                  style: GoogleFonts.roboto(
                    color: isCompleted ? palette.muted : palette.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (isCompleted)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: MyColors.success,
                      size: 18.r,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'Lu',
                      style: GoogleFonts.roboto(
                        color: MyColors.success,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (references.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              references,
              style: GoogleFonts.roboto(
                color: MyColors.primaryOrange,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          if (day.notes != null && day.notes!.trim().isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              day.notes!,
              style: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 12.sp,
                height: 1.4,
              ),
            ),
          ],
          if (started && !isCompleted) ...[
            SizedBox(height: 6.h),
            Align(
              alignment: Alignment.centerRight,
              child: isPending
                  ? SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: MyColors.primaryOrange,
                      ),
                    )
                  : TextButton(
                      onPressed: () {
                        context.read<ReadingPlanDetailBloc>().add(
                          MarkReadingPlanDayEvent(
                            slug: slug,
                            dayNumber: day.dayNumber,
                          ),
                        );
                      },
                      child: const Text('Marquer comme lu'),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
