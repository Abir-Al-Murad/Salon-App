import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/notifications_remote_datasource.dart';
import '../../data/repositories/notifications_repository_impl.dart';
import '../../domain/repositories/notifications_repository.dart';

final notificationsRepositoryProvider = Provider<NotificationsRepository>((
  ref,
) {
  return NotificationsRepositoryImpl(
    NotificationsRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final notificationsListProvider = FutureProvider((ref) {
  return ref.watch(notificationsRepositoryProvider).listNotifications();
});
