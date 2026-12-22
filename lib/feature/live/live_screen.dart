import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';
import 'package:lpdv_tv/core/media/app_video_player.dart';
import 'package:lpdv_tv/feature/home/presentation/page/video_player_screen.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_catalog.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_reminders_bloc.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_streams_bloc.dart';
import 'package:lpdv_tv/feature/live/presentation/live_api_state.dart';
import 'package:lpdv_tv/feature/live/presentation/live_stream_platform.dart';
import 'package:lpdv_tv/feature/live/presentation/widget/live_chat_panel.dart';
import 'package:lpdv_tv/feature/live/presentation/widget/live_stream_widgets.dart';

class LiveSreen extends StatefulWidget {
  const LiveSreen({super.key, required this.isActive, this.refreshTrigger});
  final bool isActive;
  final ValueListenable<int>? refreshTrigger;

  @override
  State<LiveSreen> createState() => _LiveSreenState();
}

class _LiveSreenState extends State<LiveSreen> {
  late final LiveStreamsBloc _streamsBloc;
  late final LiveRemindersBloc _remindersBloc;
  final AuthTokenStorage _storage = AuthTokenStorage();
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _streamsBloc = getIt<LiveStreamsBloc>()..add(const FetchLiveStreamsEvent());
    _remindersBloc = getIt<LiveRemindersBloc>();
    widget.refreshTrigger?.addListener(_handleRefreshTrigger);
    _loadReminders();
  }

  @override
  void dispose() {
    widget.refreshTrigger?.removeListener(_handleRefreshTrigger);
    _streamsBloc.close();
    _remindersBloc.close();
    super.dispose();
  }

  /// Rappels rǸservǸs aux utilisateurs connectǸs : pas d'appel sans session.
  Future<void> _loadReminders() async {
    final hasToken = (await _storage.getAccessToken()) != null;
    if (!mounted || !hasToken) return;
    _remindersBloc.add(const FetchLiveRemindersEvent());
  }

  void _handleRefreshTrigger() {
    if (!widget.isActive) return;
    _streamsBloc.add(const FetchLiveStreamsEvent());
    _loadReminders();
  }

  @override
  void didUpdateWidget(covariant LiveSreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.refreshTrigger != widget.refreshTrigger) {
      oldWidget.refreshTrigger?.removeListener(_handleRefreshTrigger);
      widget.refreshTrigger?.addListener(_handleRefreshTrigger);
    }

    if (widget.isActive && !oldWidget.isActive) {
      setState(() {
        _isPlaying = true;
      });
      print('✅ J\'entre dans LiveScreen $_isPlaying');
      _streamsBloc.add(const FetchLiveStreamsEvent());
      _loadReminders();
    } else if (!widget.isActive && oldWidget.isActive) {
      setState(() {
        _isPlaying = false;
      });
      print('❌ Je sors de LiveScreen $_isPlaying');
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _streamsBloc),
        BlocProvider.value(value: _remindersBloc),
      ],
      child: BlocListener<LiveRemindersBloc, ApiState<Set<String>>>(
        listenWhen: (_, state) => asSuccess(state)?.error != null,
        listener: (context, state) {
          AppAlert.showError(context, asSuccess(state)!.error!);
        },
        child: Scaffold(
          backgroundColor: Color(0xFFF4F5F7),
          appBar: AppBar(
            backgroundColor: Color(0xFFF4F5F7),
            title: Text(
              'En direct',
              style: GoogleFonts.roboto(
                color: palette.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            leading: widget.isActive ? null : AppBackNavigator(),
          ),
          body: SafeArea(
            top: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // _buildHeader(context, palette),
                Expanded(
                  child: BlocBuilder<LiveStreamsBloc, ApiState<LiveCatalog>>(
                    builder: (context, state) {
                      if (state is FailedState<LiveCatalog>) {
                        return _fillBody(
                          centered: true,
                          children: [
                            Align(
                              alignment: AlignmentGeometry.center,
                              child: LiveStateCard(
                                icon: Icons.wifi_off_rounded,
                                title: 'Impossible de charger les directs',
                                subtitle: state.message,
                                actionLabel: 'Réessayer',
                                onAction: () => _streamsBloc.add(
                                  const FetchLiveStreamsEvent(),
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                      final catalog = asSuccess(state)?.data;
                      if (catalog == null) {
                        return _fillBody(
                          centered: true,
                          children: [_buildLoading()],
                        );
                      }
                      return _fillBody(
                        centered: catalog.activeStream == null,
                        children: [_buildCatalog(catalog)],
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

  Widget _buildHeader(BuildContext context, MyPalette palette) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                'En direct',
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          // Container(
          //       padding: EdgeInsets.all(5.w),
          //       decoration: const BoxDecoration(
          //         color: MyColors.primaryOrange,
          //         shape: BoxShape.circle,
          //       ),
          //       child: SvgPicture.asset(assets.images.iconHome.iconHeart.path),
          //     )
          //     .animate(delay: 350.ms)
          //     .fadeIn(duration: 600.ms)
          //     .slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }

  /// Contenu défilant qui occupe tout l'espace sous l'en-tête. Si [centered],
  /// le groupe est centré verticalement (ex. carte « aucun direct »).
  Widget _fillBody({required bool centered, required List<Widget> children}) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: 24.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: centered
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: children,
          ),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 60.h),
      child: const Center(
        child: CircularProgressIndicator(color: MyColors.primaryOrange),
      ),
    );
  }

  Widget _buildCatalog(LiveCatalog catalog) {
    final active = catalog.activeStream;
    final upcoming = catalog.upcomingStreams;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (active != null) ...[
          LiveActiveStreamCard(
            player: _buildPlayer(active),
            title: active.title,
            startLabel: _formatStart(active.startAt, DateTime.now()),
            description: active.description,
            viewers: catalog.viewerCounts[active.id],
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
            child: LiveChatPanel(key: ValueKey(active.id), liveId: active.id),
          ),
        ] else
          const Center(
            child: LiveStateCard(
              icon: Icons.sensors_off_rounded,
              title: 'Aucun direct en cours',
              subtitle: 'Le prochain direct apparaîtra ici.',
            ),
          ),
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (upcoming.isNotEmpty) ...[
                LiveSectionTitle(
                  title: 'Prochains directs',
                  count: upcoming.isEmpty ? null : upcoming.length,
                ),
                SizedBox(height: 12.h),
              ],

              ...upcoming.map(_buildUpcomingTile),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingTile(LiveStream live) {
    return BlocBuilder<LiveRemindersBloc, ApiState<Set<String>>>(
      builder: (context, state) {
        final reminded = asSuccess(state)?.data.contains(live.id) ?? false;
        return LiveUpcomingTile(
          title: live.title,
          date: DateTime.tryParse(live.startAt)?.toLocal(),
          startLabel: _formatStart(live.startAt, DateTime.now()),
          reminded: reminded,
          onToggleReminder: () => context.read<LiveRemindersBloc>().add(
            ToggleLiveReminderEvent(live.id),
          ),
        );
      },
    );
  }

  Widget _buildPlayer(LiveStream live) {
    if (isExternalLiveStreamUrl(live.streamUrl)) {
      return _ExternalLivePlayer(key: ValueKey(live.id), url: live.streamUrl);
    }
    return AppVideoPlayer(
      key: ValueKey(live.id),
      isLive: true,
      url: live.streamUrl,
    );
  }
}

/// Date lisible relative à [now] : « Aujourd'hui · 09h00 », « Demain · 09h00 »
/// ou « 20/12 · 09h00 ». Chaîne brute si la date n'est pas parsable.
String _formatStart(String startAt, DateTime now) {
  final date = DateTime.tryParse(startAt)?.toLocal();
  if (date == null) return startAt;
  String two(int value) => value.toString().padLeft(2, '0');
  final time = '${two(date.hour)}h${two(date.minute)}';
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = day.difference(today).inDays;
  if (diff == 0) return "Aujourd'hui · $time";
  if (diff == 1) return 'Demain · $time';
  return '${two(date.day)}/${two(date.month)} · $time';
}

/// Direct hébergé sur une plateforme externe : ouvert hors de l'application.
class _ExternalLivePlayer extends StatelessWidget {
  const _ExternalLivePlayer({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Material(
        color: palette.surface,
        child: InkWell(
          onTap: () => _open(context),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.play_circle_fill_rounded,
                  size: 56.r,
                  color: MyColors.primaryOrange,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Regarder le direct sur la plateforme',
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      AppAlert.showError(context, "Impossible d'ouvrir le direct.");
    }
  }
}
