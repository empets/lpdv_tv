import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/reading_plans_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/reading_plan_detail_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/widget/bible_state_views.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ReadingPlansScreen extends StatelessWidget {
  const ReadingPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ReadingPlansBloc>()..add(const FetchReadingPlansEvent()),
      child: const _ReadingPlansView(),
    );
  }
}

class _ReadingPlansView extends StatelessWidget {
  const _ReadingPlansView();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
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
        title: Text(
          'Plans de lecture',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: BlocBuilder<ReadingPlansBloc, ApiState<List<ReadingPlanSummary>>>(
        builder: (context, state) {
          if (state is InitialState<List<ReadingPlanSummary>> ||
              state is LoadState<List<ReadingPlanSummary>>) {
            return const BibleLoadingView();
          }
          if (state is FailedState<List<ReadingPlanSummary>>) {
            return BibleErrorView(
              message: state.message,
              fallback: 'Impossible de charger les plans de lecture.',
              onRetry: () => context.read<ReadingPlansBloc>().add(
                const FetchReadingPlansEvent(),
              ),
            );
          }
          final plans = state is SuccessState<List<ReadingPlanSummary>>
              ? state.data
              : const <ReadingPlanSummary>[];
          if (plans.isEmpty) {
            return const BibleEmptyView(
              message: 'Aucun plan de lecture disponible.',
            );
          }
          return ListView.builder(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
            itemCount: plans.length,
            itemBuilder: (context, index) {
              final plan = plans[index];
              final progress = plan.progress;
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Material(
                  color: palette.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16.r),
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              ReadingPlanDetailScreen(plan: plan),
                        ),
                      );
                      if (!context.mounted) return;
                      context.read<ReadingPlansBloc>().add(
                        const RefreshReadingPlansEvent(),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.all(14.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.title,
                            style: GoogleFonts.roboto(
                              color: palette.text,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (plan.description != null &&
                              plan.description!.trim().isNotEmpty) ...[
                            SizedBox(height: 4.h),
                            Text(
                              plan.description!,
                              style: GoogleFonts.roboto(
                                color: palette.muted,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                          SizedBox(height: 6.h),
                          Text(
                            '${plan.durationDays} jours',
                            style: GoogleFonts.roboto(
                              color: palette.muted,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (progress != null) ...[
                            SizedBox(height: 8.h),
                            Text(
                              'Jour ${progress.currentDay} · '
                              '${progress.completedCount}/${plan.durationDays} jours lus',
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryOrange,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6.r),
                              child: LinearProgressIndicator(
                                minHeight: 6.h,
                                color: MyColors.primaryOrange,
                                backgroundColor: palette.border,
                                value: plan.durationDays <= 0
                                    ? 0
                                    : (progress.completedCount /
                                              plan.durationDays)
                                          .clamp(0.0, 1.0),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
