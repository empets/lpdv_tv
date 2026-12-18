import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/app_notification.dart';
import 'package:lpdv_tv/feature/notification/presentation/bloc/notification_bloc.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<NotificationBloc>()..add(const NotificationsLoadRequested()),
    child: const _NotificationView(),
  );
}

class _NotificationView extends StatelessWidget {
  const _NotificationView();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocListener<NotificationBloc, NotificationState>(
      listenWhen: (previous, current) =>
          previous.actionError != current.actionError &&
          current.actionError != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.actionError!)));
        context.read<NotificationBloc>().add(
          const NotificationFeedbackConsumed(),
        );
      },
      child: Scaffold(
        backgroundColor: palette.canvas,
        appBar: AppBar(
          backgroundColor: palette.canvas,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: Icon(Icons.arrow_back, color: palette.text),
          ),
          title: Text(
            'Notifications',
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<NotificationBloc, NotificationState>(
            builder: (context, state) {
              if (state.isLoading && state.notifications.isEmpty) {
                return Center(
                  child: CircularProgressIndicator(
                    color: MyColors.primaryOrange,
                  ),
                );
              }
              if (state.error != null && state.notifications.isEmpty) {
                return _LoadError(
                  message: state.error!,
                  onRetry: () => context.read<NotificationBloc>().add(
                    const NotificationsLoadRequested(),
                  ),
                );
              }
              return _NotificationList(state: state);
            },
          ),
        ),
      ),
    );
  }
}

class _NotificationList extends StatelessWidget {
  const _NotificationList({required this.state});

  final NotificationState state;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final bloc = context.read<NotificationBloc>();
    return RefreshIndicator(
      color: MyColors.primaryOrange,
      onRefresh: () async {
        bloc.add(const NotificationsLoadRequested());
        await bloc.stream.firstWhere((next) => !next.isLoading);
      },
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.pixels >=
                  notification.metrics.maxScrollExtent - 160 &&
              state.hasMore &&
              !state.isLoadingMore) {
            bloc.add(const NotificationsNextPageRequested());
          }
          return false;
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    state.unread == 0
                        ? 'Aucune notification non lue'
                        : '${state.unread} non lue${state.unread > 1 ? 's' : ''}',
                    style: GoogleFonts.roboto(
                      color: palette.muted,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (state.unread > 0)
                  TextButton(
                    onPressed: state.isUpdating
                        ? null
                        : () => bloc.add(const NotificationsReadAllRequested()),
                    child: Text(
                      'Tout marquer comme lu',
                      style: GoogleFonts.roboto(
                        color: MyColors.primaryOrange,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            if (state.error != null && state.notifications.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: TextButton.icon(
                  onPressed: () => bloc.add(const NotificationsLoadRequested()),
                  icon: const Icon(Icons.refresh),
                  label: Text(state.error!),
                ),
              ),
            if (state.notifications.isEmpty)
              Padding(
                padding: EdgeInsets.only(top: 100.h),
                child: Column(
                  children: [
                    Icon(
                      Icons.notifications_none,
                      size: 52.sp,
                      color: palette.muted,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'Vous n’avez pas encore de notification.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...state.notifications.map(
                (notification) => Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: _NotificationTile(
                    notification: notification,
                    onTap: notification.read || state.isUpdating
                        ? null
                        : () => bloc.add(
                            NotificationReadRequested(notification.id),
                          ),
                  ),
                ),
              ),
            if (state.isLoadingMore)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 18.h),
                child: Center(
                  child: CircularProgressIndicator(
                    color: MyColors.primaryOrange,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.notification, this.onTap});

  final AppNotification notification;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                key: ValueKey(
                  notification.read
                      ? 'notification-read-${notification.id}'
                      : 'notification-unread-${notification.id}',
                ),
                width: 10.w,
                height: 10.w,
                margin: EdgeInsets.only(top: 5.h, right: 12.w),
                decoration: BoxDecoration(
                  color: notification.read
                      ? palette.border
                      : MyColors.primaryOrange,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 16.sp,
                        fontWeight: notification.read
                            ? FontWeight.w600
                            : FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      notification.message,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 14.sp,
                        height: 1.35,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.type,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.roboto(
                              color: palette.muted,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                        Text(
                          DateFormat(
                            'dd/MM/yyyy  HH:mm',
                          ).format(notification.createdAt.toLocal()),
                          style: GoogleFonts.roboto(
                            color: palette.muted,
                            fontSize: 12.sp,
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
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 48.sp, color: palette.muted),
            SizedBox(height: 12.h),
            Text(message, textAlign: TextAlign.center),
            SizedBox(height: 12.h),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }
}
