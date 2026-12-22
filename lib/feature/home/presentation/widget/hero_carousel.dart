import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/media/app_video_player.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

const int kHeroDefaultSlideSeconds = 7;

/// Carrousel auto-défilant du hero de l'accueil.
class HeroCarousel extends StatefulWidget {
  const HeroCarousel({
    super.key,
    required this.slides,
    required this.onCtaTap,
  });

  final List<HomeHeroSlide> slides;
  final void Function(HomeHeroSlide slide, String link) onCtaTap;

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  late final PageController _pageController;
  Timer? _autoPlayTimer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _scheduleTimer();
  }

  @override
  void didUpdateWidget(covariant HeroCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_slidesChanged(oldWidget.slides, widget.slides)) {
      _currentIndex = 0;
      _autoPlayTimer?.cancel();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_pageController.hasClients) {
          _pageController.jumpToPage(0);
        }
        _scheduleTimer();
      });
    }
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  bool _slidesChanged(List<HomeHeroSlide> previous, List<HomeHeroSlide> next) {
    if (previous.length != next.length) return true;
    for (var i = 0; i < previous.length; i++) {
      if (previous[i] != next[i]) return true;
    }
    return false;
  }

  int _durationFor(HomeHeroSlide slide) {
    final seconds = slide.durationSeconds;
    return seconds > 0 ? seconds : kHeroDefaultSlideSeconds;
  }

  void _scheduleTimer() {
    _autoPlayTimer?.cancel();
    if (!mounted || widget.slides.length <= 1) return;
    if (_currentIndex < 0 || _currentIndex >= widget.slides.length) return;
    final seconds = _durationFor(widget.slides[_currentIndex]);
    _autoPlayTimer = Timer(Duration(seconds: seconds), _goNext);
  }

  void _goNext() {
    if (!mounted || widget.slides.length <= 1) return;
    final next = (_currentIndex + 1) % widget.slides.length;
    if (!_pageController.hasClients) {
      setState(() => _currentIndex = next);
      _scheduleTimer();
      return;
    }
    _pageController.animateToPage(
      next,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _goTo(int index) {
    if (index < 0 || index >= widget.slides.length) return;
    _autoPlayTimer?.cancel();
    if (!_pageController.hasClients) {
      setState(() => _currentIndex = index);
      _scheduleTimer();
      return;
    }
    if (index == _currentIndex) {
      _scheduleTimer();
      return;
    }
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int index) {
    _currentIndex = index;
    if (mounted) setState(() {});
    _scheduleTimer();
  }

  @override
  Widget build(BuildContext context) {
    final slides = widget.slides;
    return ClipRRect(
      borderRadius: BorderRadius.circular(1.r),
      child: SizedBox(
        height: 0.3.sh,
        child: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              key: const ValueKey('hero_carousel_pageview'),
              controller: _pageController,
              itemCount: slides.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final slide = slides[index];
                return _HeroSlideView(
                  key: ValueKey('hero_slide_${slide.id}'),
                  slide: slide,
                  isActive: index == _currentIndex,
                  onCtaTap: (link) => widget.onCtaTap(slide, link),
                );
              },
            ),
            if (slides.length > 1)
              Positioned(
                bottom: 6.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < slides.length; i++)
                      GestureDetector(
                        key: ValueKey('hero_indicator_$i'),
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _goTo(i),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
                          width: i == _currentIndex ? 18.w : 6.w,
                          height: 6.h,
                          decoration: BoxDecoration(
                            color: i == _currentIndex
                                ? MyColors.primaryOrange
                                : Colors.white.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(3.r),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HeroSlideView extends StatelessWidget {
  const _HeroSlideView({
    super.key,
    required this.slide,
    required this.isActive,
    required this.onCtaTap,
  });

  final HomeHeroSlide slide;
  final bool isActive;
  final ValueChanged<String> onCtaTap;

  @override
  Widget build(BuildContext context) {
    final title = slide.title.trim();
    final description = slide.description.trim();
    final hasCta1 = slide.cta1.isNotEmpty && slide.ctaLink1.isNotEmpty;
    final hasCta2 = slide.cta2.isNotEmpty && slide.ctaLink2.isNotEmpty;
    final hasText = title.isNotEmpty || description.isNotEmpty;
    return Stack(
      fit: StackFit.expand,
      children: [
        _HeroSlideBackground(slide: slide, isActive: isActive),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.15),
                Colors.black.withValues(alpha: 0.9),
              ],
              stops: const [0.25, 1.0],
            ),
          ),
        ),
        // Positioned(
        //   top: 16.h,
        //   left: 16.w,
        //   child: const _HeroGlassChip(
        //     label: 'À LA UNE',
        //     icon: Icons.auto_awesome_rounded,
        //   ),
        // ),
        Positioned(
          left: 20.w,
          right: 20.w,
          bottom: 22.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (title.isNotEmpty)
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryWhite,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                    letterSpacing: -0.4,
                  ),
                ),
              if (title.isNotEmpty && description.isNotEmpty)
                SizedBox(height: 8.h),
              if (description.isNotEmpty)
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryWhite.withValues(alpha: 0.75),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              if (hasText && (hasCta1 || hasCta2)) SizedBox(height: 18.h),
              if (hasCta1 && hasCta2)
                Row(
                  children: [
                    Expanded(
                      child: _HeroPillButton(
                        label: slide.cta1,
                        icon: Icons.play_arrow_rounded,
                        background: MyColors.primaryOrange,
                        foreground: MyColors.primaryBlack,
                        onTap: () => onCtaTap(slide.ctaLink1),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: _HeroPillButton(
                        label: slide.cta2,
                        background: Colors.white.withValues(alpha: 0.16),
                        foreground: MyColors.primaryWhite,
                        border: Colors.white.withValues(alpha: 0.25),
                        onTap: () => onCtaTap(slide.ctaLink2),
                      ),
                    ),
                  ],
                )
              else if (hasCta1)
                _HeroPillButton(
                  label: slide.cta1,
                  icon: Icons.play_arrow_rounded,
                  background: MyColors.primaryOrange,
                  foreground: MyColors.primaryBlack,
                  onTap: () => onCtaTap(slide.ctaLink1),
                )
              else if (hasCta2)
                _HeroPillButton(
                  label: slide.cta2,
                  background: Colors.white.withValues(alpha: 0.16),
                  foreground: MyColors.primaryWhite,
                  border: Colors.white.withValues(alpha: 0.25),
                  onTap: () => onCtaTap(slide.ctaLink2),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroSlideBackground extends StatelessWidget {
  const _HeroSlideBackground({required this.slide, required this.isActive});

  final HomeHeroSlide slide;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final fallback = Image.asset(
      assets.images.iconHome.image1.path,
      fit: BoxFit.cover,
    );
    if (slide.video.trim().isNotEmpty && isActive) {
      return SizedBox.expand(
        child: AppVideoPlayer(
          key: ValueKey('hero_video_${slide.id}'),
          url: slide.video,
          title: slide.title,
          autoPlay: true,
          loop: true,
          enablePip: false,
          showControls: false,
        ),
      );
    }
    if (slide.image.trim().isEmpty) return fallback;
    return Image.network(
      slide.image,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}

class _HeroGlassChip extends StatelessWidget {
  const _HeroGlassChip({required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 12.r, color: MyColors.primaryOrange),
              SizedBox(width: 5.w),
            ],
            Text(
              label,
              style: GoogleFonts.roboto(
                color: MyColors.primaryWhite,
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPillButton extends StatelessWidget {
  const _HeroPillButton({
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.icon,
    this.border,
  });

  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: StadiumBorder(
        side: BorderSide(color: border ?? Colors.transparent),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, color: foreground, size: 16.r),
                SizedBox(width: 5.w),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    color: foreground,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
