import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/shimmer_skeleton.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/contents/presentation/widget/content_card.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_contents_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_detail_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/widget/intervenant_card.dart';

class _IntervenantDetailShimmer extends StatelessWidget {
  const _IntervenantDetailShimmer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: ShimmerSkeleton(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            ShimmerBlock(width: 96.w, height: 10.h, borderRadius: 5.r),
            SizedBox(height: 12.h),
            ShimmerBlock(
              width: double.infinity,
              height: 11.h,
              borderRadius: 6.r,
            ),
            SizedBox(height: 8.h),
            ShimmerBlock(
              width: double.infinity,
              height: 11.h,
              borderRadius: 6.r,
            ),
            SizedBox(height: 8.h),
            ShimmerBlock(width: 0.68.sw, height: 11.h, borderRadius: 6.r),
            SizedBox(height: 24.h),
            Row(
              children: [
                ShimmerBlock(width: 56.r, height: 56.r, borderRadius: 10.r),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShimmerBlock(
                        width: double.infinity,
                        height: 11.h,
                        borderRadius: 6.r,
                      ),
                      SizedBox(height: 8.h),
                      ShimmerBlock(
                        width: 0.5.sw,
                        height: 10.h,
                        borderRadius: 5.r,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            ShimmerBlock(width: 130.w, height: 14.h, borderRadius: 7.r),
            SizedBox(height: 14.h),
            Row(
              children: [
                Expanded(
                  child: ShimmerBlock(height: 150.h, borderRadius: 16.r),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ShimmerBlock(height: 150.h, borderRadius: 16.r),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Fiche détaillée d'un intervenant et de ses contenus.
class IntervenantDetailScreen extends StatelessWidget {
  const IntervenantDetailScreen({super.key, required this.intervenant});

  final Intervenant intervenant;

  @override
  Widget build(BuildContext context) {
    final idOrSlug = intervenant.slug.trim().isNotEmpty
        ? intervenant.slug
        : intervenant.id;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<IntervenantDetailBloc>()
                ..add(FetchIntervenantDetailEvent(idOrSlug)),
        ),
        BlocProvider(
          create: (_) =>
              getIt<IntervenantContentsBloc>()
                ..add(FetchIntervenantContentsEvent(intervenant.id)),
        ),
      ],
      child: _IntervenantDetailView(intervenant: intervenant),
    );
  }
}

class _IntervenantDetailView extends StatelessWidget {
  const _IntervenantDetailView({required this.intervenant});

  final Intervenant intervenant;

  Future<void> _openLink(String? rawUrl, {String? prefix}) async {
    final value = rawUrl?.trim() ?? '';
    if (value.isEmpty) return;
    final target = prefix != null
        ? '$prefix$value'
        : value.startsWith('http://') || value.startsWith('https://')
        ? value
        : 'https://$value';
    final uri = Uri.tryParse(target);
    if (uri == null) return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Object {
      // Ouverture externe indisponible : on n'interrompt pas l'écran.
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocBuilder<IntervenantDetailBloc, ApiState<Intervenant>>(
      builder: (context, state) {
        final detail = state is SuccessState<Intervenant>
            ? state.data
            : intervenant;
        final isLoading =
            state is InitialState<Intervenant> ||
            state is LoadState<Intervenant>;
        final error = state is FailedState<Intervenant>
            ? (state.message ?? 'Intervenant introuvable.')
            : null;
        return Scaffold(
          backgroundColor: palette.canvas,
          appBar: AppBar(
            backgroundColor: palette.canvas,
            leading: AppBackNavigator(),
          ),
          body: SafeArea(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(palette, detail),
                      if (isLoading)
                        const _IntervenantDetailShimmer()
                      else ...[
                        if (error != null)
                          _ErrorBanner(
                            message: error,
                            onBack: () => Navigator.of(context).pop(),
                          ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if ((detail.bio ?? '').trim().isNotEmpty)
                                _buildBio(palette, detail),
                              if (detail.church != null)
                                _buildChurch(palette, detail.church!),
                              _buildContactAndSocials(palette, detail),
                            ],
                          ),
                        ),
                        _buildContents(context, palette, detail),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(MyPalette palette, Intervenant detail) {
    final roles = (detail.roles ?? const [])
        .map(_roleLabel)
        .where((role) => role.isNotEmpty)
        .toList();
    final count = detail.contentsCount ?? 0;
    final title = (detail.title ?? '').trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 0.28.sh,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _CoverImage(url: detail.coverUrl),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      palette.canvas.withValues(alpha: 0.75),
                      palette.canvas,
                    ],
                    stops: const [0.35, 0.8, 1.0],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: 92.r,
                    height: 92.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: palette.canvas, width: 3),
                      boxShadow: [
                        BoxShadow(color: palette.shadow, blurRadius: 8),
                      ],
                    ),
                    child: ClipOval(
                      child: IntervenantAvatar(
                        url: detail.photoUrl,
                        name: detail.name,
                      ),
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (title.isNotEmpty)
                          Text(
                            title.toUpperCase(),
                            style: GoogleFonts.roboto(
                              color: MyColors.primaryOrange,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                            ),
                          ),
                        SizedBox(height: 2.h),
                        Text(
                          detail.name.trim(),
                          style: GoogleFonts.roboto(
                            color: palette.text,
                            fontSize: 21.sp,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 6.h,
                children: [
                  for (final role in roles)
                    _InfoChip(
                      label: role,
                      background: MyColors.primaryOrange.withValues(
                        alpha: 0.15,
                      ),
                      foreground: MyColors.primaryOrange,
                    ),
                  if (count > 0)
                    _InfoChip(
                      label: count > 1
                          ? '$count enseignements'
                          : '$count enseignement',
                      background: palette.isDark
                          ? palette.surfaceAlt
                          : MyColors.primaryBlue.withValues(alpha: 0.08),
                      foreground: palette.isDark
                          ? palette.text
                          : MyColors.secondaryblue,
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBio(MyPalette palette, Intervenant detail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Container(height: 1, color: palette.border),
        SizedBox(height: 16.h),
        Text(
          'BIOGRAPHIE',
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          detail.bio!.trim(),
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            height: 1.55,
          ),
        ),
      ],
    );
  }

  Widget _buildChurch(MyPalette palette, IntervenantChurch church) {
    final location = [church.address, church.city, church.country]
        .whereType<String>()
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Container(height: 1, color: palette.border),
        SizedBox(height: 16.h),
        Text(
          'ÉGLISE DE RATTACHEMENT',
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ChurchPhoto(url: church.photoUrl),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    church.name.trim(),
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (location.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    Text(
                      location,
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
      ],
    );
  }

  Widget _buildContactAndSocials(MyPalette palette, Intervenant detail) {
    final rows = <Widget>[];
    final socials = detail.socials;
    void addRow(IconData icon, String label, String? value, {String? prefix}) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isEmpty) return;
      rows.add(
        InkWell(
          onTap: () => _openLink(trimmed, prefix: prefix),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Row(
              children: [
                Icon(icon, color: MyColors.primaryOrange, size: 18.r),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    '$label : $trimmed',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    addRow(Icons.email_outlined, 'Email', detail.email, prefix: 'mailto:');
    addRow(Icons.phone_outlined, 'Téléphone', detail.phone, prefix: 'tel:');
    addRow(Icons.language_rounded, 'Site web', detail.website);
    addRow(Icons.facebook_rounded, 'Facebook', socials?.facebook);
    addRow(Icons.alternate_email_rounded, 'Twitter', socials?.twitter);
    addRow(Icons.smart_display_outlined, 'YouTube', socials?.youtube);
    addRow(Icons.camera_alt_outlined, 'Instagram', socials?.instagram);

    if (rows.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Container(height: 1, color: palette.border),
        SizedBox(height: 16.h),
        Text(
          'CONTACT & RÉSEAUX',
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
          ),
        ),
        SizedBox(height: 6.h),
        ...rows,
      ],
    );
  }

  Widget _buildContents(
    BuildContext context,
    MyPalette palette,
    Intervenant detail,
  ) {
    return BlocBuilder<IntervenantContentsBloc, ApiState<List<Content>>>(
      builder: (context, state) {
        if (state is! SuccessState<List<Content>> || state.data.isEmpty) {
          return const SizedBox.shrink();
        }
        final contents = state.data;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 1, color: palette.border),
                  SizedBox(height: 16.h),
                  Text(
                    'CONTENUS',
                    style: GoogleFonts.roboto(
                      color: palette.muted,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 0.29.sh,
              child: ListView.separated(
                padding: EdgeInsets.only(left: 20.w, right: 20.w),
                scrollDirection: Axis.horizontal,
                itemCount: contents.length,
                separatorBuilder: (_, _) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  final content = contents[index];
                  return SizedBox(
                    width: 150.w,
                    child: ContentCard(
                      content: content,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ContentDetailScreen(
                              content: content,
                              contentsList: contents,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  String _roleLabel(String role) {
    switch (role.trim().toLowerCase()) {
      case 'orateur':
        return 'Orateur';
      case 'animateur':
        return 'Animateur';
      default:
        return role.trim();
    }
  }
}

class _CoverImage extends StatelessWidget {
  const _CoverImage({this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final fallback = DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [MyColors.primaryBlue, MyColors.secondaryblue],
        ),
      ),
    );
    final value = url?.trim();
    if (value == null || value.isEmpty) return fallback;
    return Image.network(
      value,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : const ShimmerImagePlaceholder(),
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}

class _ChurchPhoto extends StatelessWidget {
  const _ChurchPhoto({this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final fallback = Container(
      color: palette.border,
      alignment: Alignment.center,
      child: Icon(Icons.church_rounded, color: palette.muted, size: 24.r),
    );
    final value = url?.trim();
    if (value == null || value.isEmpty) return _frame(fallback);
    return _frame(
      Image.network(
        value,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : const ShimmerImagePlaceholder(),
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }

  Widget _frame(Widget child) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: SizedBox(width: 56.r, height: 56.r, child: child),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: GoogleFonts.roboto(
          color: foreground,
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onBack});

  final String message;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: GoogleFonts.roboto(
              color: MyColors.primaryRed,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          OutlinedButton(onPressed: onBack, child: const Text('Retour')),
        ],
      ),
    );
  }
}
