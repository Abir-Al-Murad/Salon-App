import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/status_chip.dart';
import '../providers/notifications_dependencies.dart';
import '../providers/notifications_providers.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(notificationsNotifierProvider, (previous, next) {
      final message = next.success ?? next.error;
      if (message != null &&
          message != previous?.success &&
          message != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
    final notifications = ref.watch(notificationsListProvider);
    final action = ref.watch(notificationsNotifierProvider);
    return AsyncStateView(
      value: notifications,
      onRetry: () => ref.invalidate(notificationsListProvider),
      isEmpty: (items) => items.isEmpty,
      empty: const EmptyState(
        title: 'No notifications',
        message: 'The SMS outbox is empty.',
        icon: Icons.notifications_none,
      ),
      data: (items) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(notificationsListProvider),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.sms_outlined),
                title: Text(item.id),
                subtitle: Text(
                  'Attempts: ${item.attempts}${item.lastError == null ? '' : '\n${item.lastError}'}',
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StatusChip(status: item.status),
                    if (item.status == 'FAILED')
                      TextButton(
                        onPressed: action.isLoading
                            ? null
                            : () => ref
                                  .read(notificationsNotifierProvider.notifier)
                                  .retry(item.id),
                        child: const Text('Retry'),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
