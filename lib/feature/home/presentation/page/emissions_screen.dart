import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/emissions_bloc.dart';

class EmissionsScreen extends StatelessWidget {
  const EmissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<EmissionsBloc>()..add(const FetchEmissionsEvent()),
      child: const _EmissionsView(),
    );
  }
}

class _EmissionsView extends StatelessWidget {
  const _EmissionsView();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: palette.canvas,
      appBar: AppBar(
        backgroundColor: palette.canvas,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: palette.text),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Émissions',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: BlocBuilder<EmissionsBloc, ApiState<List<Emission>>>(
        builder: (context, state) {
          if (state is LoadState<List<Emission>> ||
              state is InitialState<List<Emission>>) {
            return const Center(
              child: CircularProgressIndicator(color: MyColors.primaryOrange),
            );
          }
          if (state is FailedState<List<Emission>>) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.message ?? 'Impossible de charger les émissions.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 13.sp,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    OutlinedButton(
                      onPressed: () => context.read<EmissionsBloc>().add(
                        const FetchEmissionsEvent(),
                      ),
                      child: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            );
          }
          final emissions = state is SuccessState<List<Emission>>
              ? state.data
              : const <Emission>[];
          if (emissions.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.tv_rounded,
                      color: palette.muted,
                      size: 42.r,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'Aucune émission disponible pour le moment.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: emissions.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final emission = emissions[index];
              return _EmissionCard(emission: emission);
            },
          );
        },
      ),
    );
  }
}

class _EmissionCard extends StatelessWidget {
  const _EmissionCard({required this.emission});

  final Emission emission;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final coverUrl = (emission.coverUrl ?? '').trim();
    final hostName = emission.host?.name.trim() ?? '';
    final description = (emission.description ?? '').trim();
    final episodes = emission.episodesCount ?? 0;
    final contents = emission.contentsCount ?? 0;
    final meta = <String>[
      if (hostName.isNotEmpty) hostName,
      if (episodes > 0) '$episodes épisodes',
      if (contents > 0) '$contents contenus',
    ].join(' · ');
    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: palette.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (coverUrl.isNotEmpty)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                coverUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => ColoredBox(color: palette.border),
              ),
            ),
          Padding(
            padding: EdgeInsets.all(14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emission.title,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (meta.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    meta,
                    style: GoogleFonts.roboto(
                      color: MyColors.primaryOrange,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (description.isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Text(
                    description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.roboto(
                      color: palette.muted,
                      fontSize: 12.sp,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
