import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/event/categorie_event.dart';
import 'package:lpdv_tv/feature/home/presentation/page/home_screen.dart';
import 'package:media_kit/media_kit.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/shimmer_skeleton.dart';
import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/media/app_video_player.dart';
import 'package:lpdv_tv/feature/favorites/presentation/bloc/content_favorite_bloc.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/get_categorie_by_idorslug_bloc.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

/// Écran de détail d'un contenu du catalogue.
class ContentDetailScreen extends StatefulWidget {
  final Content content;
  final List<Content> contentsList;
  const ContentDetailScreen({
    super.key,
    required this.content,
    required this.contentsList,
  });

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  late Content _currentContent;
  late final ContentFavoriteBloc _favoriteBloc;
  bool _showVideo = false;
  bool _showAudio = false;

  String source = '';

  Content get content => _currentContent;

  @override
  void initState() {
    super.initState();
    _currentContent = widget.content;
    _favoriteBloc = getIt<ContentFavoriteBloc>()
      ..add(LoadContentFavoriteEvent(_currentContent.id));
  }

  @override
  void dispose() {
    _favoriteBloc.close();
    _scrollController.dispose();
    super.dispose();
  }

  void _startVideo() {
    setState(() {
      _showVideo = true;
      _showAudio = false;
    });
    _scrollToTop();
  }

  void _scrollToTop() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    });
  }

  void _playContent(Content next) {
    setState(() {
      _currentContent = next;
      _showVideo = false;
      _showAudio = false;
    });
    _favoriteBloc.add(LoadContentFavoriteEvent(next.id));
    final hasVideo = next.videoUrl?.trim().isNotEmpty == true;
    final hasAudio = next.audioUrl?.trim().isNotEmpty == true;
    if (hasVideo) {
      _startVideo();
    } else if (hasAudio) {
      setState(() => _showAudio = true);
      _scrollToTop();
    } else {
      _scrollToTop();
    }
  }

  void _stopVideo() {
    setState(() => _showVideo = false);
  }

  void _toggleAudio() {
    final start = !_showAudio;
    setState(() {
      _showAudio = start;
      if (start) _showVideo = false;
    });
  }

  List<Content> getPredicatorList() {
    if (widget.contentsList.length > 1) {
      return widget.contentsList
          .where(
            (x) =>
                x.intervenant?.name.contains(content.intervenant?.name ?? '') ??
                false,
          )
          .toList();
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GetCategoriContentByIdOrSlugBloc(
            getCategoriesContentsByIdSlugUsecase:
                getIt<GetCategoriesContentsByIdSlugUsecase>(),
          )..add(CategorieContentEvent.fetchContent(content.id)),
        ),
        BlocProvider<ContentFavoriteBloc>.value(value: _favoriteBloc),
      ],
      child: BlocListener<ContentFavoriteBloc, ContentFavoriteState>(
        listener: (context, state) {
          final error = state.error;
          if (error != null) {
            AppAlert.showError(context, error, showOnTop: true);
          }
        },
        child: Scaffold(
          backgroundColor: palette.canvas,
          appBar: AppBar(
            backgroundColor: palette.canvas,
            leading: AppBackNavigator(),
          ),
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                SingleChildScrollView(
                  controller: _scrollController,
                  padding: EdgeInsets.only(bottom: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_showVideo && content.videoUrl?.isNotEmpty == true)
                        _buildPlayer()
                      else
                        _buildHero(palette),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 14.h),
                            _buildChips(palette),
                            SizedBox(height: 14.h),
                            Text(
                              content.title,
                              style: GoogleFonts.roboto(
                                color: palette.text,
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w800,
                                height: 1.25,
                              ),
                            ),
                            if (_hasAuthor) ...[
                              SizedBox(height: 14.h),
                              _buildAuthor(palette),
                            ],
                            SizedBox(height: 12.h),
                            _buildMeta(palette),
                            if (content.description?.isNotEmpty == true) ...[
                              SizedBox(height: 20.h),
                              Container(height: 1, color: palette.border),
                              SizedBox(height: 18.h),
                              Text(
                                'À PROPOS',
                                style: GoogleFonts.roboto(
                                  color: palette.muted,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                content.description!,
                                style: GoogleFonts.roboto(
                                  color: palette.text,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  height: 1.55,
                                ),
                              ),
                            ],
                            if (content.tags?.isNotEmpty == true) ...[
                              SizedBox(height: 20.h),
                              Wrap(
                                spacing: 8.w,
                                runSpacing: 8.h,
                                children: content.tags!
                                    .map(
                                      (tag) => _TagChip(
                                        label: tag.name,
                                        palette: palette,
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                            if (content.videoUrl?.isNotEmpty == true ||
                                content.audioUrl?.isNotEmpty == true) ...[
                              SizedBox(height: 24.h),
                              if (_showAudio &&
                                  content.audioUrl?.isNotEmpty == true) ...[
                                _AudioPlayerCard(
                                  key: ValueKey(content.id),
                                  url: content.audioUrl!,
                                  title: content.title,
                                ),
                                SizedBox(height: 10.h),
                              ],
                              if (content.videoUrl?.isNotEmpty == true)
                                _showVideo
                                    ? _SecondaryButton(
                                        icon: Icons.close_rounded,
                                        label: 'Fermer la vidéo',
                                        palette: palette,
                                        onTap: _stopVideo,
                                      )
                                    : _PrimaryButton(
                                        icon: Icons.play_arrow_rounded,
                                        label: 'Regarder la vidéo',
                                        onTap: _startVideo,
                                      ),
                              if (content.videoUrl?.isNotEmpty == true &&
                                  content.audioUrl?.isNotEmpty == true)
                                SizedBox(height: 10.h),
                              if (content.audioUrl?.isNotEmpty == true)
                                _SecondaryButton(
                                  icon: _showAudio
                                      ? Icons.close_rounded
                                      : Icons.headphones_rounded,
                                  label: _showAudio
                                      ? "Fermer l'audio"
                                      : "Écouter l'audio",
                                  palette: palette,
                                  onTap: _toggleAudio,
                                ),

                              SizedBox(height: 20.h),

                              SizedBox(
                                height: 0.2.sh,
                                child: ListView.builder(
                                  itemCount: getPredicatorList().length,
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.only(right: 4.w),
                                  itemBuilder: (context, index) {
                                    final itemContent =
                                        getPredicatorList()[index];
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
                                      onTap: () => _playContent(itemContent),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Positioned(
                //   // top: paddingTop - 0.h,
                //   top: 9.h,
                //   left: 16.w,
                //   child: _RoundIconButton(
                //     icon: Icons.arrow_back_rounded,
                //     onTap: () => Navigator.of(context).pop(),
                //   ),
                // ),
                Positioned(
                  top: 9.h,
                  right: 16.w,
                  child: BlocBuilder<ContentFavoriteBloc, ContentFavoriteState>(
                    builder: (context, state) {
                      final busy = state.isLoading || state.isUpdating;
                      final tooltip = state.isFavorite
                          ? 'Retirer des favoris'
                          : 'Ajouter aux favoris';
                      return Tooltip(
                        message: tooltip,
                        child: Semantics(
                          button: true,
                          enabled: !busy,
                          label: tooltip,
                          child: Material(
                            color: Colors.black.withValues(alpha: 0.35),
                            shape: const CircleBorder(),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              key: const ValueKey('favorite_button'),
                              onTap: busy
                                  ? null
                                  : () => _favoriteBloc.add(
                                      ToggleContentFavoriteEvent(content.id),
                                    ),
                              child: Padding(
                                padding: EdgeInsets.all(10.w),
                                child: busy
                                    ? SizedBox(
                                        width: 20.sp,
                                        height: 20.sp,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: MyColors.primaryWhite,
                                        ),
                                      )
                                    : Icon(
                                        state.isFavorite
                                            ? Icons.favorite_rounded
                                            : Icons.favorite_border_rounded,
                                        color: state.isFavorite
                                            ? MyColors.primaryOrange
                                            : MyColors.primaryWhite,
                                        size: 20.sp,
                                      ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool get _hasAuthor {
    final intervenant = content.intervenant;
    return intervenant != null &&
        (intervenant.name.trim().isNotEmpty ||
            (intervenant.title ?? '').trim().isNotEmpty);
  }

  Widget _buildHero(MyPalette palette) {
    final fallback = Image.asset(
      assets.images.iconHome.image2.path,
      fit: BoxFit.cover,
    );

    final url = content.thumbnailUrl;
    final image = (url == null || url.isEmpty)
        ? fallback
        : Image.network(
            url,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) =>
                progress == null ? child : const ShimmerImagePlaceholder(),
            errorBuilder: (context, error, stackTrace) => fallback,
          );

    return SizedBox(
      height: 0.36.sh,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          image,
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  palette.canvas.withValues(alpha: 0.85),
                  palette.canvas,
                ],
                stops: const [0.4, 0.85, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayer() {
    return Container(
      width: double.infinity,
      color: Colors.black,
      child: AppVideoPlayer(
        key: ValueKey(content.id),
        url: content.videoUrl!,
        title: content.title,
        autoPlay: true,
        enablePip: false,
      ),
    );
  }

  Widget _buildChips(MyPalette palette) {
    final chips = <Widget>[];
    if (content.category?.name.isNotEmpty == true) {
      chips.add(
        _InfoChip(
          label: content.category!.name,
          background: MyColors.primaryOrange.withValues(alpha: 0.15),
          foreground: MyColors.primaryOrange,
        ),
      );
    }
    if (content.type.trim().isNotEmpty) {
      chips.add(
        _InfoChip(
          label: _capitalize(content.type),
          background: palette.isDark
              ? palette.surfaceAlt
              : MyColors.primaryBlue.withValues(alpha: 0.08),
          foreground: palette.isDark ? palette.text : MyColors.secondaryblue,
        ),
      );
    }
    if ((content.durationSeconds ?? 0) > 0) {
      chips.add(
        _InfoChip(
          label: formatHoursMinutes(content.durationSeconds!),
          icon: Icons.access_time_rounded,
          background: palette.isDark
              ? palette.surfaceAlt
              : MyColors.primaryBlue.withValues(alpha: 0.08),
          foreground: palette.isDark ? palette.text : MyColors.secondaryblue,
        ),
      );
    }
    if (chips.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(spacing: 8.w, runSpacing: 6.h, children: chips);
  }

  Widget _buildAuthor(MyPalette palette) {
    final intervenant = content.intervenant!;
    final name = intervenant.name.trim();
    final title = (intervenant.title ?? '').trim();
    final initials = _initials(name);

    return Row(
      children: [
        Container(
          width: 38.w,
          height: 38.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: MyColors.primaryOrange.withValues(alpha: 0.18),
            shape: BoxShape.circle,
            image: (intervenant.photoUrl?.isNotEmpty == true)
                ? DecorationImage(
                    image: NetworkImage(intervenant.photoUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: (intervenant.photoUrl?.isNotEmpty == true)
              ? null
              : Text(
                  initials,
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryOrange,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (name.isNotEmpty)
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              if (title.isNotEmpty)
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMeta(MyPalette palette) {
    final items = <Widget>[];

    if (content.viewsCount != null) {
      items.add(
        _MetaItem(
          icon: Icons.visibility_outlined,
          label: '${content.viewsCount} vues',
          palette: palette,
        ),
      );
    }

    final date = formatDateFr(content.publishedAt);
    if (date.isNotEmpty) {
      items.add(
        _MetaItem(
          icon: Icons.calendar_today_outlined,
          label: date,
          palette: palette,
        ),
      );
    }

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(spacing: 16.w, runSpacing: 6.h, children: items);
  }

  String _capitalize(String value) {
    final text = value.trim();
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.35),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Icon(icon, color: MyColors.primaryWhite, size: 20.sp),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
  });

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: foreground, size: 12.sp),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            style: GoogleFonts.roboto(
              color: foreground,
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({
    required this.icon,
    required this.label,
    required this.palette,
  });

  final IconData icon;
  final String label;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: palette.muted, size: 14.sp),
        SizedBox(width: 5.w),
        Text(
          label,
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label, required this.palette});

  final String label;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      child: Text(
        '#$label',
        style: GoogleFonts.roboto(
          color: palette.muted,
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: FilledButton.icon(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: MyColors.primaryOrange,
          foregroundColor: MyColors.primaryBlack,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
          textStyle: GoogleFonts.roboto(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        icon: Icon(icon, size: 20.sp),
        label: Text(label),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.icon,
    required this.label,
    required this.palette,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final MyPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: OutlinedButton.icon(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: palette.surface,
          foregroundColor: palette.text,
          side: BorderSide(color: palette.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
          textStyle: GoogleFonts.roboto(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        icon: Icon(icon, size: 20.sp),
        label: Text(label),
      ),
    );
  }
}

/// Lecteur audio compact intégré à l'écran de détail.
class _AudioPlayerCard extends StatefulWidget {
  const _AudioPlayerCard({super.key, required this.url, required this.title});

  final String url;
  final String title;

  @override
  State<_AudioPlayerCard> createState() => _AudioPlayerCardState();
}

class _AudioPlayerCardState extends State<_AudioPlayerCard> {
  late final Player _player;
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  bool _playing = false;
  bool _loading = true;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _player = Player();
    _subscriptions.add(
      _player.stream.playing.listen((playing) {
        if (mounted) setState(() => _playing = playing);
      }),
    );
    _subscriptions.add(
      _player.stream.position.listen((position) {
        if (mounted) setState(() => _position = position);
      }),
    );
    _subscriptions.add(
      _player.stream.duration.listen((duration) {
        if (mounted) setState(() => _duration = duration);
      }),
    );
    _player
        .open(Media(widget.url), play: true)
        .then((_) {
          if (mounted) setState(() => _loading = false);
        })
        .catchError((Object _) {
          if (mounted) setState(() => _loading = false);
        });
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _player.dispose();
    super.dispose();
  }

  void _togglePlay() {
    _player.playOrPause();
  }

  void _seek(double seconds) {
    _player.seek(Duration(milliseconds: (seconds * 1000).round()));
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final maxSeconds = _duration.inMilliseconds > 0
        ? _duration.inMilliseconds / 1000
        : 1.0;
    final positionSeconds = (_position.inMilliseconds / 1000).clamp(
      0.0,
      maxSeconds,
    );

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: [
          Material(
            color: MyColors.primaryOrange,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _togglePlay,
              child: Padding(
                padding: EdgeInsets.all(10.w),
                child: _loading
                    ? SizedBox(
                        width: 18.sp,
                        height: 18.sp,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(
                            MyColors.primaryBlack,
                          ),
                        ),
                      )
                    : Icon(
                        _playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: MyColors.primaryBlack,
                        size: 20.sp,
                      ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  height: 22.h,
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 2.5,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 5,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 10,
                      ),
                      activeTrackColor: MyColors.primaryOrange,
                      inactiveTrackColor: palette.border,
                      thumbColor: MyColors.primaryOrange,
                      overlayColor: MyColors.primaryOrange.withValues(
                        alpha: 0.15,
                      ),
                    ),
                    child: Slider(
                      value: positionSeconds.toDouble(),
                      max: maxSeconds.toDouble(),
                      onChanged: _seek,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDuration(_position),
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 9.sp,
                      ),
                    ),
                    Text(
                      _formatDuration(_duration),
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 9.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
