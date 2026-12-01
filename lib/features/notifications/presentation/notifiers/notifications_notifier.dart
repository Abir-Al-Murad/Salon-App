import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/notifications_repository.dart';
import '../providers/notifications_dependencies.dart';
import '../states/notifications_state.dart';

class NotificationsNotifier extends Notifier<NotificationsState> {
  NotificationsRepository get _repository =>
      ref.read(notificationsRepositoryProvider);
  @override
  NotificationsState build() => const NotificationsState();

  Future<void> retry(String id) async {
    state = const NotificationsState(isLoading: true);
    try {
      await _repository.retryNotification(id);
      state = const NotificationsState(
        success: 'Notification queued for retry.',
      );
      ref.invalidate(notificationsListProvider);
    } catch (error) {
      state = NotificationsState(error: error.toString());
    }
  }
}
