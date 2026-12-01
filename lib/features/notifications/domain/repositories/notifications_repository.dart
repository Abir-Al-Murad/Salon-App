import '../entities/notification_entity.dart';

abstract interface class NotificationsRepository {
  Future<List<NotificationEntity>> listNotifications();
  Future<void> retryNotification(String notificationId);
}
