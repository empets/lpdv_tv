import 'package:lpdv_tv/feature/notification/domaine/entities/app_notification.dart';

class NotificationPage {
  const NotificationPage({
    required this.notifications,
    required this.total,
    required this.unread,
    required this.page,
    required this.perPage,
  });

  final List<AppNotification> notifications;
  final int total;
  final int unread;
  final int page;
  final int perPage;
}
