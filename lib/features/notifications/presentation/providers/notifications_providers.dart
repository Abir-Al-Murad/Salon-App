import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/notifications_notifier.dart';
import '../states/notifications_state.dart';

export 'notifications_dependencies.dart';

final notificationsNotifierProvider =
    NotifierProvider<NotificationsNotifier, NotificationsState>(
      NotificationsNotifier.new,
    );
