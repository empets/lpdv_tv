import 'package:lpdv_tv/feature/notification/domaine/entities/app_notification.dart';
import 'package:lpdv_tv/feature/notification/domaine/entities/notification_page.dart';

class AppNotificationModel {
  const AppNotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.read,
    required this.createdAt,
    this.data,
  });

  final String id;
  final String type;
  final String title;
  final String message;
  final bool read;
  final DateTime createdAt;
  final Map<String, dynamic>? data;

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return AppNotificationModel(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      read: json['read'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      data: rawData is Map<String, dynamic> ? rawData : null,
    );
  }

  AppNotification toDomain() => AppNotification(
    id: id,
    type: type,
    title: title,
    message: message,
    read: read,
    createdAt: createdAt,
    data: data,
  );
}

class NotificationPageModel {
  const NotificationPageModel({
    required this.notifications,
    required this.total,
    required this.unread,
    required this.page,
    required this.perPage,
  });

  final List<AppNotificationModel> notifications;
  final int total;
  final int unread;
  final int page;
  final int perPage;

  factory NotificationPageModel.fromJson(Map<String, dynamic> json) {
    final meta = json['meta'] as Map<String, dynamic>;
    final items = json['data'] as List<dynamic>;
    return NotificationPageModel(
      notifications: items
          .map(
            (item) => AppNotificationModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList(growable: false),
      total: (meta['total'] as num).toInt(),
      unread: (meta['unread'] as num).toInt(),
      page: (meta['page'] as num).toInt(),
      perPage: (meta['perPage'] as num).toInt(),
    );
  }

  NotificationPage toDomain() => NotificationPage(
    notifications: notifications.map((item) => item.toDomain()).toList(),
    total: total,
    unread: unread,
    page: page,
    perPage: perPage,
  );
}

class NotificationReadResultModel {
  const NotificationReadResultModel({required this.read});

  final bool read;

  factory NotificationReadResultModel.fromJson(Map<String, dynamic> json) =>
      NotificationReadResultModel(read: json['read'] as bool);
}
