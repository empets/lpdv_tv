import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/home_intervenants_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/page/intervenant_detail_screen.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/widget/intervenant_card.dart';

/// Section horizontale « Nos intervenants » de l'écran d'accueil.
class IntervenantsSection extends StatelessWidget {
  const IntervenantsSection({super.key});

  void _openDetail(BuildContext context, Intervenant intervenant) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            IntervenantDetailScreen(intervenant: intervenant),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeIntervenantsBloc, ApiState<List<Intervenant>>>(
      builder: (context, state) {
        if (state is InitialState<List<Intervenant>> ||
            state is LoadState<List<Intervenant>>) {
          return const _IntervenantsSkeleton();
        }
        if (state is FailedState<List<Intervenant>>) {
          return const SizedBox.shrink();
        }
        final intervenants = state is SuccessState<List<Intervenant>>
            ? state.data
            : const <Intervenant>[];
        if (intervenants.isEmpty) {
          return const SizedBox.shrink();
        }
        return SizedBox(
          height: 190.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(right: 16.w),
            itemCount: intervenants.length,
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final intervenant = intervenants[index];
              return IntervenantCard(
                intervenant: intervenant,
                onTap: () => _openDetail(context, intervenant),
              );
            },
          ),
        );
      },
    );
  }
}

class _IntervenantsSkeleton extends StatelessWidget {
  const _IntervenantsSkeleton();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return SizedBox(
      key: const ValueKey('intervenants_skeleton'),
      height: 190.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(right: 16.w),
        itemCount: 4,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 112.w,
            child: Column(
              children: [
                Container(
                  width: 84.r,
                  height: 84.r,
                  decoration: BoxDecoration(
                    color: palette.border,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  width: 90.w,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: palette.border,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 6.h),
                Container(
                  width: 64.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: palette.border,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
