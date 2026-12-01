import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_datasource.dart';
import '../models/notification_model.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl(this._remote);
  final NotificationsRemoteDatasource _remote;

  @override
  Future<List<NotificationEntity>> listNotifications() async =>
      (await _remote.listNotifications())
          .map(NotificationModel.fromJson)
          .toList();

  @override
  Future<void> retryNotification(String notificationId) =>
      _remote.retryNotification(notificationId);
}
