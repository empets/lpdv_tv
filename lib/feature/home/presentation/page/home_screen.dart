import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_home_hero_slides_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/home_hero_event.dart';
import 'package:shimmer/shimmer.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_popular_contents_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_upcoming_events_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/event/categorie_event.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/home_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/home_hero_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/live_stream_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/popular_content_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/bloc/upcoming_event_bloc.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:lpdv_tv/feature/home/presentation/page/video_player_screen.dart';
import 'package:lpdv_tv/feature/home/presentation/widget/live_teaser.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_books_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_shelf_usecase.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_catalog_bloc.dart';
import 'package:lpdv_tv/feature/library/presentation/page/book_detail_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => HomeHeroBloc(
            getHomeHeroSlidesUsecase: getIt<GetHomeHeroSlidesUsecase>(),
          )..add(const FetchHomeHeroSlides()),
        ),
        BlocProvider(
          create: (_) => CategoriContentBloc(
            getCategoriesContentsUsecase: getIt<GetCategoriesContentsUsecase>(),
          )..add(CategorieContentEvent.fetchContent(null)),
        ),
        BlocProvider(
          create: (_) => LibraryCatalogBloc(
            getBooksUsecase: getIt<GetBooksUsecase>(),
            getShelfUsecase: getIt<GetShelfUsecase>(),
          )..add(const FetchBooksEvent()),
        ),
        BlocProvider(
          create: (_) => PopularContentBloc(
            getPopularContentsUsecase: getIt<GetPopularContentsUsecase>(),
          )..add(const FetchPopularContentEvent()),
        ),
        BlocProvider(
          create: (_) => UpcomingEventBloc(
            getUpcomingEventsUsecase: getIt<GetUpcomingEventsUsecase>(),
          )..add(const FetchUpcomingEventsEvent()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<LiveStreamBloc>()..add(const FetchLiveStreamsEvent()),
        ),
      ],
      child: BlocListener<CategoriContentBloc, ApiState<PageContent>>(
        listener: (context, state) {
          if (state is FailedState<PageContent>) {
            AppAlert.showError(context, state.message ?? '', showOnTop: true);
          }
        },
        child: BlocBuilder<CategoriContentBloc, ApiState<PageContent>>(
          builder: (context, state) {
            return SafeArea(
              child: ColoredBox(
                color: palette.canvas,
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 2.h),
                      _buildHero(context),
                      _buildLiveTeaser(context),
                      SizedBox(height: 3.h),
                      _buildPopularSection(),
                      _buildFeaturedSection(state),
                      _buildShowsSection(),
                      _buildEventsSection(),
                      _buildPrayerCard(context),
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

  /// Bandeau « À la une » : rendu à partir de la première slide de l'API
  /// (image, titre, description, 2 CTAs). Fallback sur le design statique
  /// en cas d'erreur ou de liste vide.
  Widget _buildHero(BuildContext context) {
    return BlocBuilder<HomeHeroBloc, ApiState<List<HomeHeroSlide>>>(
          builder: (context, state) {
            if (state is LoadState<List<HomeHeroSlide>> ||
                state is InitialState<List<HomeHeroSlide>>) {
              return _buildStaticHero(context);
            }
            if (state is FailedState<List<HomeHeroSlide>>) {
              return _buildStaticHero(context);
            }
            final slides = state is SuccessState<List<HomeHeroSlide>>
                ? state.data
                : <HomeHeroSlide>[];
            if (slides.isEmpty) {
              return _buildStaticHero(context);
            }
            return _buildSlideHero(context, slides.first);
          },
        )
        .animate(delay: 150.ms)
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.04, end: 0);
  }

  /// Design statique d'origine (placeholder image + texte en dur).
  Widget _buildStaticHero(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 16.w),
      child:
          ClipRRect(
                borderRadius: BorderRadius.circular(1.r),
                child: SizedBox(
                  height: 0.3.sh,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        assets.images.iconHome.image1.path,
                        fit: BoxFit.cover,
                      ),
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
                      Positioned(
                        top: 16.h,
                        left: 16.w,
                        child: const _GlassChip(
                          label: 'À LA UNE',
                          icon: Icons.auto_awesome_rounded,
                        ),
                      ),
                      Positioned(
                        left: 20.w,
                        right: 20.w,
                        bottom: 22.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "L'Évangile au cœur de chaque foyer",
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryWhite,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w800,
                                height: 1.1,
                                letterSpacing: -0.4,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Prédications · Enseignements · Louange',
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryWhite.withValues(
                                  alpha: 0.75,
                                ),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 18.h),
                            Row(
                              children: [
                                _PillButton(
                                  label: 'Regarder',
                                  icon: Icons.play_arrow_rounded,
                                  background: MyColors.primaryOrange,
                                  foreground: MyColors.primaryBlack,
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const VideoPlayerScreen(),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                _PillButton(
                                  label: 'Découvrir',
                                  background: Colors.white.withValues(
                                    alpha: 0.16,
                                  ),
                                  foreground: MyColors.primaryWhite,
                                  border: Colors.white.withValues(alpha: 0.25),
                                  onTap: null,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .animate(delay: 150.ms)
              .fadeIn(duration: 500.ms)
              .slideY(begin: 0.04, end: 0),
    );
  }

  /// Bandeau dynamique issu de la première slide de l'API.
  Widget _buildSlideHero(BuildContext context, HomeHeroSlide slide) {
    return Container(
      child:
          ClipRRect(
                borderRadius: BorderRadius.circular(1.r),
                child: SizedBox(
                  height: 0.3.sh,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _heroBackground(slide),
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
                      Positioned(
                        top: 16.h,
                        left: 16.w,
                        child: const _GlassChip(
                          label: 'À LA UNE',
                          icon: Icons.auto_awesome_rounded,
                        ),
                      ),
                      Positioned(
                        left: 20.w,
                        right: 20.w,
                        bottom: 22.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slide.title,
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryWhite,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w800,
                                height: 1.1,
                                letterSpacing: -0.4,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              slide.description,
                              style: GoogleFonts.roboto(
                                color: MyColors.primaryWhite.withValues(
                                  alpha: 0.75,
                                ),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 18.h),
                            Row(
                              children: [
                                if (slide.cta1.isNotEmpty && slide.ctaLink1.isNotEmpty)
                                  _PillButton(
                                    label: slide.cta1,
                                    icon: Icons.play_arrow_rounded,
                                    background: MyColors.primaryOrange,
                                    foreground: MyColors.primaryBlack,
                                    onTap: () => _navigateToHeroCta(
                                      context,
                                      slide,
                                      slide.ctaLink1,
                                    ),
                                  ),
                                if (slide.cta1.isNotEmpty && slide.ctaLink1.isNotEmpty)
                                  SizedBox(width: 10.w),
                                if (slide.cta2.isNotEmpty && slide.ctaLink2.isNotEmpty)
                                  _PillButton(
                                    label: slide.cta2,
                                    background: Colors.white.withValues(
                                      alpha: 0.16,
                                    ),
                                    foreground: MyColors.primaryWhite,
                                    border: Colors.white.withValues(
                                      alpha: 0.25,
                                    ),
                                    onTap: () => _navigateToHeroCta(
                                      context,
                                      slide,
                                      slide.ctaLink2,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .animate(delay: 150.ms)
              .fadeIn(duration: 500.ms)
              .slideY(begin: 0.04, end: 0),
    );
  }

  /// Affiche le fond d'une slide : vidéo (poster + bouton lecture) ou image.
  Widget _heroBackground(HomeHeroSlide slide) {
    if (slide.video.isNotEmpty) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            slide.image.isNotEmpty ? slide.image : assets.images.iconHome.image1.path,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Image.asset(
              assets.images.iconHome.image1.path,
              fit: BoxFit.cover,
            ),
          ),
          const _HeroVideoPlayOverlay(),
        ],
      );
    }
    if (slide.image.isEmpty) {
      return Image.asset(assets.images.iconHome.image1.path, fit: BoxFit.cover);
    }
    return Image.network(
      slide.image,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Image.asset(
        assets.images.iconHome.image1.path,
        fit: BoxFit.cover,
      ),
    );
  }

  /// Navigue vers l'écran cible d'un CTA de slide (« /shows » ou « /library »),
  /// ou ouvre la vidéo de la slide quand le lien pointe dessus.
  void _navigateToHeroCta(
      BuildContext context, HomeHeroSlide slide, String link) {
    final path = link.startsWith('/') ? link.substring(1) : link;
    if (path == 'video' || slide.video.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VideoPlayerScreen(
            url: slide.video,
            title: slide.title,
          ),
        ),
      );
      return;
    }
    late Widget screen;
    switch (path) {
      case 'shows':
      case 'library':
        // TODO: remplacer par l'écran Shows/Library du projet une fois identifié.
        screen = const VideoPlayerScreen();
        break;
      default:
        screen = const VideoPlayerScreen();
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  /// Teaser du direct : actif si un live est en cours, grisé sinon.
  Widget _buildLiveTeaser(BuildContext context) {
    return BlocBuilder<LiveStreamBloc, ApiState<List<LiveStream>>>(
      builder: (context, state) {
        final isLive =
            state is SuccessState<List<LiveStream>> &&
            state.data.any(
              (stream) =>
                  stream.status == LiveStreamStatus.live || stream.isActive,
            );
        return LiveTeaser(isLive: isLive);
      },
    );
  }

  Widget _buildPopularSection() {
    return BlocBuilder<PopularContentBloc, ApiState<PageContent>>(
      builder: (context, state) {
        if (state is LoadState<PageContent> ||
            state is InitialState<PageContent>) {
          return const _SkeletonRow();
        }
        if (state is FailedState<PageContent>) {
          return SizedBox.shrink();
          //  _ListMessage(
          //   icon: Icons.wifi_off_rounded,
          //   message:
          //       state.message ??
          //       'Impossible de charger les contenus populaires.',
          // );
        }
        final contents = state is SuccessState<PageContent>
            ? [...state.data.data]
            : <Content>[];
        contents.sort(
          (a, b) => (b.viewsCount ?? 0).compareTo(a.viewsCount ?? 0),
        );
        final popular = contents.take(3).toList();
        if (popular.isEmpty) {
          return SizedBox.shrink();
          // const _ListMessage(
          //   icon: Icons.local_fire_department_outlined,
          //   message: 'Aucun contenu populaire.',
          // );
        }
        return _Section(
          title: 'Les plus regardés',
          child: BlocBuilder<PopularContentBloc, ApiState<PageContent>>(
            builder: (context, state) {
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: popular.length,
                itemBuilder: (context, index) {
                  final itemContent = popular[index];
                  final durationSeconds = itemContent.durationSeconds ?? 0;
                  final metaParts = <String>[
                    if (itemContent.viewsCount != null)
                      '${itemContent.viewsCount} vues',
                    if (durationSeconds > 0)
                      formatHoursMinutes(durationSeconds),
                  ];
                  return MediaCard(
                    title: itemContent.title,
                    meta: metaParts.join(' · '),
                    imageUrl: itemContent.thumbnailUrl,
                    showPlay: true,
                    rank: index + 1,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ContentDetailScreen(
                            content: itemContent,
                            contentsList: popular,
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  /// « En ce moment » : masquée tant que le catalogue n'est pas chargé.
  Widget _buildFeaturedSection(ApiState<PageContent> state) {
    if (state is! SuccessState<PageContent> || state.data.data.isEmpty) {
      return const SizedBox.shrink();
    }
    final items = state.data.data;
    return _Section(
      title: 'En ce moment',
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final itemContent = items[index];
          final durationSeconds = itemContent.durationSeconds ?? 0;
          final durationLabel = durationSeconds > 0
              ? formatHoursMinutes(durationSeconds)
              : '';
          return MediaCard(
            title: itemContent.title,
            meta: [
              durationLabel,
              'Prédication',
            ].where((e) => e.trim().isNotEmpty && e != '0h 0min').join(' · '),
            imageUrl: itemContent.thumbnailUrl,
            showPlay: true,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ContentDetailScreen(
                    content: itemContent,
                    contentsList: items,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildShowsSection() {
    return BlocBuilder<LibraryCatalogBloc, ApiState<List<Book>>>(
      builder: (context, state) {
        if (state is LoadState<List<Book>> ||
            state is InitialState<List<Book>>) {
          return const _SkeletonRow();
        }
        if (state is FailedState<List<Book>>) {
          return SizedBox.shrink();
          // _ListMessage(
          //   icon: Icons.wifi_off_rounded,
          //   message: state.message ?? 'Impossible de charger la librairie.',
          // );
        }
        final books = state is SuccessState<List<Book>>
            ? state.data
            : const <Book>[];
        if (books.isEmpty) {
          return SizedBox.shrink();
          // _ListMessage(
          //   icon: Icons.menu_book_outlined,
          //   message: 'Aucun ouvrage disponible.',
          // );
        }
        return _Section(
          title: 'Nos Émissions',
          child: BlocBuilder<LibraryCatalogBloc, ApiState<List<Book>>>(
            builder: (context, state) {
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  return MediaCard(
                    title: book.title,
                    meta: _bookMeta(book),
                    imageUrl: book.coverUrl,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => BookDetailScreen(book: book),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildEventsSection() {
    return BlocBuilder<UpcomingEventBloc, ApiState<List<Event>>>(
      builder: (context, state) {
        if (state is LoadState<List<Event>> ||
            state is InitialState<List<Event>>) {
          return const _SkeletonRow();
        }
        if (state is FailedState<List<Event>>) {
          return SizedBox.shrink();
          // _ListMessage(
          //   icon: Icons.wifi_off_rounded,
          //   message: state.message ?? 'Impossible de charger les événements.',
          // );
        }
        final events = state is SuccessState<List<Event>>
            ? state.data
            : const <Event>[];
        if (events.isEmpty) {
          return SizedBox.shrink();
        }
        return _Section(
          title: 'Concerts & Événements',
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              final dateLabel = _formatEventDate(event.startAt);
              final location = event.location?.trim() ?? '';
              final metaParts = <String>[
                if (dateLabel.isNotEmpty) dateLabel,
                if (location.isNotEmpty) location,
              ];
              return MediaCard(
                title: event.title,
                meta: metaParts.join(' · '),
                imageUrl: event.imageUrl,
              );
            },
          ),
        );
      },
    );
  }

  /// Carte « Demande de prière » : fond en dégradé, icône, texte, action.
  Widget _buildPrayerCard(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 32.h, 16.w, 0),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [MyColors.secondaryblue, MyColors.primaryBlue],
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: MyColors.primaryOrange.withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                assets.images.iconHome.iconPersonneFrees.path,
                height: 22.h,
              ),
            ),
            SizedBox(height: 14.h),
            Text(
              'Demande de prière',
              style: GoogleFonts.roboto(
                color: MyColors.primaryWhite,
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Partagez un sujet de prière, notre équipe prie pour vous.',
              style: GoogleFonts.roboto(
                color: MyColors.primaryWhite.withValues(alpha: 0.75),
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                height: 1.45,
              ),
            ),
            SizedBox(height: 18.h),
            _PillButton(
              label: 'Envoyer une demande',
              icon: Icons.arrow_forward_rounded,
              background: MyColors.primaryOrange,
              foreground: MyColors.primaryBlack,
              onTap: null,
            ),
          ],
        ),
      ),
    ).animate(delay: 300.ms).fadeIn(duration: 500.ms);
  }
}

/// Bouton lecture superposé sur le fond vidéo de la slide.
class _HeroVideoPlayOverlay extends StatelessWidget {
  const _HeroVideoPlayOverlay();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: const BoxDecoration(
          color: MyColors.primaryOrange,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.play_arrow_rounded,
          color: MyColors.primaryBlack,
          size: 36,
        ),
      ),
    );
  }
}

String _formatEventDate(String? raw) {
  final value = raw?.trim() ?? '';
  if (value.isEmpty) return '';
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return '';
  const months = <String>[
    'janv.',
    'févr.',
    'mars',
    'avr.',
    'mai',
    'juin',
    'juil.',
    'août',
    'sept.',
    'oct.',
    'nov.',
    'déc.',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

String _bookMeta(Book book) {
  final parts = <String>[];
  final authorName = book.author?.name.trim() ?? '';
  if (authorName.isNotEmpty) parts.add(authorName);
  switch (book.format.trim().toLowerCase()) {
    case 'ebook':
      parts.add('E-book');
      break;
    case 'audio':
      parts.add('Audio');
      break;
    case 'papier':
      parts.add('Papier');
      break;
  }
  if (book.isFree == true) {
    parts.add('Gratuit');
  } else if ((book.priceCents ?? 0) > 0) {
    final amount = book.priceCents! / 100;
    final value = amount == amount.roundToDouble()
        ? amount.toStringAsFixed(0)
        : amount.toStringAsFixed(2);
    final currency = (book.currency ?? '').trim();
    parts.add(currency.isEmpty ? value : '$value $currency');
  }
  return parts.join(' · ');
}

/// Barre de marque : logo à gauche, actions circulaires à droite.
class CustomeAppHeader extends StatelessWidget {
  const CustomeAppHeader({
    super.key,
    this.isHomeScreen = true,
    this.horizontal = 16,
    this.vertical = 8,
  });

  final bool isHomeScreen;
  final double horizontal;
  final double vertical;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: horizontal.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'LPDV ',
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                TextSpan(
                  text: 'TV',
                  style: GoogleFonts.roboto(
                    color: MyColors.primaryOrange,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          if (isHomeScreen)
            Row(
              children: [
                _HeaderIconButton(
                  asset: assets.images.iconHome.iconSearch.path,
                ),
                SizedBox(width: 10.w),
                _HeaderIconButton(
                  asset: assets.images.iconHome.iconNotification.path,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(color: palette.surface, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: SvgPicture.asset(asset, width: 18.r, height: 18.r),
    );
  }
}

/// Titre de section : barre d'accent, libellé et lien « Tout voir ».
class CustomeEventTitleCard extends StatelessWidget {
  const CustomeEventTitleCard({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 18.h,
          decoration: BoxDecoration(
            color: MyColors.primaryOrange,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
        Text(
          'Tout voir',
          style: GoogleFonts.roboto(
            color: MyColors.primaryOrange,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Icon(
          Icons.chevron_right_rounded,
          color: MyColors.primaryOrange,
          size: 18.sp,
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
                              color: const Color(0xFF8A8A8A),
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
      padding: EdgeInsets.only(top: 30.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            child: CustomeEventTitleCard(title: title),
          ),
          SizedBox(height: 14.h),
          SizedBox(
            height: 0.23.sh,
            child: Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

/// Carte visuelle : image, dégradé bas, titre, méta, rang et lecture optionnels.
class MediaCard extends StatelessWidget {
  const MediaCard({
    super.key,
    required this.title,
    this.meta,
    this.imageUrl,
    this.showPlay = false,
    this.rank,
    this.onTap,
  });

  final String title;
  final String? meta;
  final String? imageUrl;
  final bool showPlay;

  /// Position dans un classement (affiche `#rank`).
  final int? rank;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasMeta = (meta ?? '').trim().isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 0.62.sw,
        margin: EdgeInsets.only(right: 12.w),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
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
                      Color(0x99000000),
                      Color(0xFF000000),
                    ],
                    stops: [0.3, 0.6, 1.0],
                  ),
                ),
              ),
              if (rank != null)
                Positioned(
                  top: 10.h,
                  left: 10.w,
                  child: _GlassChip(label: '#$rank'),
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
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (showPlay) ...[
                      SizedBox(width: 10.w),
                      Container(
                        padding: EdgeInsets.all(7.r),
                        decoration: const BoxDecoration(
                          color: MyColors.primaryOrange,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: MyColors.primaryBlack,
                          size: 18.r,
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

/// Pastille translucide (style verre) : badge « À la une », rang.
class _GlassChip extends StatelessWidget {
  const _GlassChip({required this.label, this.icon});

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

/// Bouton pilule : action principale (fond plein) ou secondaire.
class _PillButton extends StatelessWidget {
  const _PillButton({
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
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: border == null ? null : Border.all(color: border!),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18.r, color: foreground),
                SizedBox(width: 4.w),
              ],
              Text(
                label,
                style: GoogleFonts.roboto(
                  color: foreground,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Squelette de liste horizontale pendant le chargement.
class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Padding(
      padding: EdgeInsets.only(top: 24.h, left: 16.w),
      child: SizedBox(
        height: 0.23.sh,
        child: Shimmer.fromColors(
          baseColor: palette.border,
          highlightColor: palette.surface,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (_, _) => Container(
              width: 0.62.sw,
              margin: EdgeInsets.only(right: 14.w),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Message d'état pour une liste (erreur, vide).
class _ListMessage extends StatelessWidget {
  const _ListMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.only(right: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 26.r, color: palette.muted),
            SizedBox(height: 6.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(color: palette.muted, fontSize: 12.sp),
            ),
          ],
        ),
      ),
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
