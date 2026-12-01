import '../entities/notification_entity.dart';
import '../repositories/notifications_repository.dart';

class ListNotificationsUseCase {
  const ListNotificationsUseCase(this._repository);
  final NotificationsRepository _repository;
  Future<List<NotificationEntity>> call() => _repository.listNotifications();
}

class RetryNotificationUseCase {
  const RetryNotificationUseCase(this._repository);
  final NotificationsRepository _repository;
  Future<void> call(String notificationId) =>
      _repository.retryNotification(notificationId);
}
