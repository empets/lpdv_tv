import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/login_screen.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/event/categorie_event.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/home_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:lpdv_tv/feature/home/presentation/page/video_player_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final CategoriContentBloc _bloc;
  final AuthTokenStorage _storage = AuthTokenStorage();

  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final hasToken = (await _storage.getAccessToken()) != null;
    if (!mounted) return;
    if (!hasToken) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
      return;
    }
    _bloc = CategoriContentBloc(
      getCategoriesContentsUsecase: getIt<GetCategoriesContentsUsecase>(),
    );
    _bloc.add(FetchContentCategorieContentEvent(null));
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocProvider(
      create: (_) => CategoriContentBloc(
        getCategoriesContentsUsecase: getIt<GetCategoriesContentsUsecase>(),
      )..add(CategorieContentEvent.fetchContent(null)),
      child: BlocListener<CategoriContentBloc, ApiState<PageContent>>(
        listener: (context, state) {
          if (state is FailedState<PageContent>) {
            return AppAlert.showError(
              context,
              state.message ?? '',
              showOnTop: true,
            );
          }
        },
        child: BlocBuilder<CategoriContentBloc, ApiState<PageContent>>(
          builder: (context, state) {
            return SafeArea(
              child: Container(
                color: palette.canvas,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CustomeAppHeader(),
                      SizedBox(height: 7.h),

                      ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(24.r),
                        ),
                        child: Stack(
                          children: [
                            Image.asset(
                              assets.images.iconHome.image1.path,
                              fit: BoxFit.cover,
                              height: 0.34.sh,
                              width: double.infinity,
                            ),
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.65),
                                    ],
                                    stops: const [0.35, 1.0],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 20.w,
                              right: 20.w,
                              bottom: 18.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "L'Évangile au cœur de chaque foyer",
                                    style: GoogleFonts.roboto(
                                      color: MyColors.primaryWhite,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      height: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    "Prédications · Enseignements · Louange",
                                    style: GoogleFonts.roboto(
                                      color: MyColors.primaryWhite.withValues(
                                        alpha: 0.75,
                                      ),
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                        child: Row(
                          children: [
                            CustomeCardWithTextAndIcon(
                              text: 'Regarder',
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryBlack,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                              ),
                              backgroundColor: MyColors.primaryOrange,
                              withIcon: true,
                              icon: Icons.play_arrow_rounded,
                              iconColor: MyColors.primaryBlack,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.w,
                                vertical: 8.h,
                              ),
                              borderRadius: BorderRadius.circular(14.r),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => VideoPlayerScreen(),
                                  ),
                                );
                              },
                            ).animate(delay: 250.ms).fadeIn(duration: 500.ms),
                            SizedBox(width: 10.w),
                            CustomeCardWithTextAndIcon(
                              text: 'Découvrir',
                              style: GoogleFonts.roboto(
                                color: palette.text,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                              backgroundColor: palette.surface,
                              withIcon: false,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.w,
                                vertical: 8.h,
                              ),
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 22.h, 16.w, 0),
                        child: Container(
                          padding: EdgeInsets.all(14.w),
                          decoration: BoxDecoration(
                            color: palette.surface,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 6.w,
                                          height: 6.w,
                                          decoration: const BoxDecoration(
                                            color: MyColors.primaryRed,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        SizedBox(width: 6.w),
                                        Text(
                                          'EN DIRECT',
                                          style: GoogleFonts.roboto(
                                            color: MyColors.primaryRed,
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      'Culte du Dimanche Matin',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.roboto(
                                        color: palette.text,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      '3 241 spectateurs',
                                      style: GoogleFonts.roboto(
                                        color: palette.muted,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),
                              CutomePlayButton()
                                  .animate(delay: 250.ms)
                                  .fadeIn(duration: 500.ms),
                            ],
                          ),
                        ),
                      ),

                      BlocBuilder<CategoriContentBloc, ApiState<PageContent>>(
                        builder: (context, state) {
                          if (state is! SuccessState<PageContent> ||
                              state.data.data.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: EdgeInsets.fromLTRB(16.w, 26.h, 0, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(right: 16.w),
                                  child: CustomeEventTitleCard(
                                    title: 'En ce moment',
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                SizedBox(
                                  height: 0.2.sh,
                                  child: ListView.builder(
                                    itemCount: state.data.data.length,
                                    scrollDirection: Axis.horizontal,
                                    padding: EdgeInsets.only(right: 4.w),
                                    itemBuilder: (context, index) {
                                      final itemContent =
                                          state.data.data[index];
                                      final durationSeconds =
                                          itemContent.durationSeconds ?? 0;
                                      final durationLabel = durationSeconds > 0
                                          ? formatHoursMinutes(durationSeconds)
                                          : '';
                                      return MediaCard(
                                        title: itemContent.title,
                                        meta: [durationLabel, 'Prédication']
                                            .where(
                                              (e) =>
                                                  e.trim().isNotEmpty &&
                                                  e != '0h 0min',
                                            )
                                            .join(' · '),
                                        imageUrl: itemContent.thumbnailUrl,
                                        showPlay: true,
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  ContentDetailScreen(
                                                    content: itemContent,
                                                    contentsList:
                                                        state.data.data,
                                                  ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      _Section(
                        title: 'Nos Émissions',
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 4,
                          itemBuilder: (context, index) => const MediaCard(
                            title: 'Test de parole de vie',
                            meta: '129 épisodes',
                          ),
                        ),
                      ),

                      _Section(
                        title: 'Concerts & Événements',
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 3,
                          itemBuilder: (context, index) => const MediaCard(
                            title: 'Concert de Louange 2025',
                            meta: '30 sept. 2026 · Palais de la culture',
                          ),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 30.h, 16.w, 24.h),
                        child: Container(
                          padding: EdgeInsets.all(18.w),
                          decoration: BoxDecoration(
                            color: palette.surface,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                assets.images.iconHome.iconPersonneFrees.path,
                                height: 22.h,
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Demande de prière',
                                      style: GoogleFonts.roboto(
                                        color: palette.text,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'Partagez un sujet de prière, notre équipe prie pour vous.',
                                      style: GoogleFonts.roboto(
                                        color: palette.muted,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w400,
                                        height: 1.4,
                                      ),
                                    ),
                                    SizedBox(height: 14.h),
                                    CustomeCardWithTextAndIcon(
                                      text: 'Envoyer une demande',
                                      style: GoogleFonts.roboto(
                                        color: MyColors.primaryOrange,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      backgroundColor: MyColors.primaryOrange
                                          .withValues(alpha: 0.12),
                                      withIcon: false,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 7.h,
                                      ),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CustomeAppHeader extends StatelessWidget {
  const CustomeAppHeader({
    super.key,
    this.isHomeScreen = true,
    this.horizontal = 12,
    this.vertical = 8,
  });

  final bool isHomeScreen;
  final double horizontal;
  final double vertical;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal.w,
        vertical: vertical.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "LPDV ",
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: "TV",
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryOrange,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          if (isHomeScreen)
            Row(
              children: [
                SvgPicture.asset(assets.images.iconHome.iconSearch.path),
                SizedBox(width: 16.w),
                SvgPicture.asset(assets.images.iconHome.iconNotification.path),
                SizedBox(width: 7.w),
              ],
            ),
        ],
      ),
    );
  }
}

class CustomeEventTitleCard extends StatelessWidget {
  const CustomeEventTitleCard({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        Row(
          children: [
            Text(
              'Tout voir',
              style: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            Icon(Icons.chevron_right, color: palette.muted, size: 15.sp),
          ],
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class CutomeEventCard extends StatelessWidget {
  CutomeEventCard({
    super.key,
    this.cardborderColor,
    required this.isEventNowSection,
    this.eventNowDuration,
    this.eventNowType,
    this.title,
    this.description,
    this.subdescription,
    required this.isEmitionSection,
    required this.isFutureEvent,
    required this.isPlayerSection,
    this.imageUrl,
    this.onTap,
  });
  final Color? cardborderColor;
  final bool isEventNowSection;
  late String? eventNowDuration;
  late String? eventNowType;
  late String? title;
  late String? description;
  late String? subdescription;
  final bool isEmitionSection;
  final bool isFutureEvent;
  final bool isPlayerSection;
  final String? imageUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (isEventNowSection) {
      final meta = [
        eventNowDuration,
        eventNowType,
      ].whereType<String>().where((e) => e.trim().isNotEmpty).join(' · ');
      return MediaCard(
        title: title ?? '',
        meta: meta,
        imageUrl: imageUrl,
        showPlay: true,
        onTap: onTap,
      );
    }

    return Container(
      margin: EdgeInsets.only(top: 10.h, right: 10.w),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: cardborderColor ?? Colors.transparent),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Stack(
                children: [
                  Image.asset(
                    assets.images.iconHome.image2.path,
                    fit: BoxFit.cover,
                    height: 0.17.sh,
                    width: 0.6.sw,
                  ),
                  Container(
                    height: 0.17.sh,
                    width: 0.6.sw,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          MyColors.primaryBlue.withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            child: Container(
              height: 1.sh,
              width: 0.6.sw,
              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.h),
              decoration: BoxDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 4.h),

                  if (isEmitionSection) ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 0.1.sh),
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 3.h),
                          child: Text(
                            title ?? '',
                            style: GoogleFonts.roboto(
                              color: MyColors.primaryWhite,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Text(
                          description ?? '',
                          style: GoogleFonts.roboto(
                            color: MyColors.primaryOrange,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],

                  if (isFutureEvent) ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 0.1.sh),
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 3.h),
                          child: Text(
                            title ?? '',
                            style: GoogleFonts.roboto(
                              color: MyColors.primaryWhite,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.calendar_today,
                              color: MyColors.primaryWhite,
                              size: 12.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              description ?? '',
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryOrange,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: MyColors.primaryWhite,
                              size: 12.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              subdescription ?? '',
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryWhite,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],

                  if (isPlayerSection) ...[
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomeCardWithTextAndIcon(
                        text: eventNowDuration ?? '',
                        style: GoogleFonts.roboto(
                          color: MyColors.primaryWhite,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        borderColor: Border.all(color: Colors.black26),
                        backgroundColor: Colors.white24,
                        withIcon: true,
                        icon: Icons.access_time_rounded,
                        iconColor: MyColors.primaryWhite,
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 4.h,
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                        iconSize: 12.sp,
                      ),
                    ),
                    SizedBox(height: .1.sh),

                    Container(
                      width: 0.6.sw,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(12.r),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            MyColors.primaryBlue.withValues(alpha: 0.2),
                            MyColors.primaryBlue.withValues(alpha: 0.3),
                            MyColors.primaryBlue,
                            MyColors.primaryBlue,
                          ],
                          stops: const [0.47, 0.52, 0.58, 1.0],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title ?? '',
                            style: GoogleFonts.roboto(
                              color: MyColors.primaryWhite,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            description ?? '',
                            style: GoogleFonts.roboto(
                              color: Color(0xFF8A8A8A),
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Section homogène : titre, espacement et liste horizontale.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 26.h, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: CustomeEventTitleCard(title: title),
          ),
          SizedBox(height: 12.h),
          SizedBox(height: 0.2.sh, child: child),
        ],
      ),
    );
  }
}

/// Carte visuelle sobre et réutilisable : image, dégradé bas, titre et une
/// ligne de métadonnées. Action de lecture optionnelle.
class MediaCard extends StatelessWidget {
  const MediaCard({
    super.key,
    required this.title,
    this.meta,
    this.imageUrl,
    this.showPlay = false,
    this.onTap,
  });

  final String title;
  final String? meta;
  final String? imageUrl;
  final bool showPlay;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasMeta = (meta ?? '').trim().isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 0.62.sw,
        margin: EdgeInsets.only(right: 12.w),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackground(),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color(0x73000000),
                      Color(0xFF000000),
                    ],
                    stops: [0.15, 0.55, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(14.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.roboto(
                              color: MyColors.primaryWhite,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.9),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                          if (hasMeta) ...[
                            SizedBox(height: 4.h),
                            Text(
                              meta!.trim(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryWhite.withValues(
                                  alpha: 0.8,
                                ),
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    blurRadius: 6,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (showPlay) ...[
                      SizedBox(width: 10.w),
                      Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: MyColors.primaryOrange,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: MyColors.primaryBlack,
                          size: 18.sp,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackground() {
    final fallback = Image.asset(
      assets.images.iconHome.image2.path,
      fit: BoxFit.cover,
    );

    final url = imageUrl;
    if (url == null || url.isEmpty) {
      return fallback;
    }

    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : fallback,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}

class CutomePlayButton extends StatelessWidget {
  const CutomePlayButton({super.key, this.onTap, this.isPlaying = false});

  final VoidCallback? onTap;
  final bool isPlaying;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: MyColors.primaryOrange,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isPlaying ? Icons.pause : Icons.play_arrow,
          color: MyColors.primaryBlack,
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CustomeCardWithTextAndIcon extends StatelessWidget {
  CustomeCardWithTextAndIcon({
    super.key,
    required this.text,
    this.textColor,
    required this.backgroundColor,
    this.borderColor,
    this.icon,
    this.iconColor,
    this.withIcon = true,
    this.style,
    this.padding,
    this.borderRadius,
    this.iconSize,
    this.onTap,
  });

  final String text;
  late Color? textColor;
  final Color backgroundColor;
  final BoxBorder? borderColor;
  final IconData? icon;
  final Color? iconColor;
  final bool withIcon;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final double? iconSize;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            padding ?? EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: borderColor ?? Border.all(color: backgroundColor),
          borderRadius: borderRadius ?? BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (withIcon) ...[
              Icon(
                icon,
                color: iconColor ?? Colors.amber,
                size: iconSize ?? 16.sp,
              ),
              SizedBox(width: 4.w),
            ],
            Text(
              text,
              style:
                  style ??
                  GoogleFonts.roboto(
                    color: textColor ?? Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
