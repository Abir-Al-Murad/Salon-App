import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/status_chip.dart';
import '../../../../core/auth/user_role.dart';
import '../../../auth/presentation/providers/auth_dependencies.dart';
import '../providers/booking_dependencies.dart';
import '../providers/booking_providers.dart';

class BookingsScreen extends ConsumerWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(bookingNotifierProvider, (previous, next) {
      final message = next.success ?? next.error;
      if (message != null &&
          message != previous?.success &&
          message != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
    final role = ref.watch(currentRoleProvider);
    return role.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
      data: (value) => value == UserRole.owner
          ? const EmptyState(
              title: 'Queue access is role based',
              message:
                  'Managers and cutters can view and update the active staff queue.',
              icon: Icons.lock_outline,
            )
          : const _QueueList(),
    );
  }
}

class _QueueList extends ConsumerWidget {
  const _QueueList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final queue = ref.watch(staffQueueProvider);
    final actionState = ref.watch(bookingNotifierProvider);
    return AsyncStateView(
      value: queue,
      onRetry: () => ref.invalidate(staffQueueProvider),
      isEmpty: (items) => items.isEmpty,
      empty: const EmptyState(
        title: 'No tickets in the queue',
        message: 'There are no active tickets for today.',
        icon: Icons.event_available_outlined,
      ),
      data: (tickets) => RefreshIndicator(
        onRefresh: () async => ref.invalidate(staffQueueProvider),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tickets.length,
          itemBuilder: (context, index) {
            final ticket = tickets[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(child: Text('${ticket.serial}')),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ticket.personName,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Text(
                                '${ticket.minutes} minutes',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        StatusChip(status: ticket.status),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (ticket.status == 'BOOKED' ||
                            ticket.status == 'WAITING')
                          OutlinedButton.icon(
                            onPressed: actionState.isLoading
                                ? null
                                : () => ref
                                      .read(bookingNotifierProvider.notifier)
                                      .call(ticket.id),
                            icon: const Icon(Icons.campaign_outlined),
                            label: const Text('Call'),
                          ),
                        if ((ticket.status == 'BOOKED' ||
                                ticket.status == 'WAITING') &&
                            ref.read(currentRoleProvider).value ==
                                UserRole.staff)
                          FilledButton.tonalIcon(
                            onPressed: actionState.isLoading
                                ? null
                                : () => ref
                                      .read(bookingNotifierProvider.notifier)
                                      .start(ticket.id),
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Start'),
                          ),
                        if (ticket.status == 'SERVING' &&
                            ref.read(currentRoleProvider).value ==
                                UserRole.staff)
                          FilledButton.icon(
                            onPressed: actionState.isLoading
                                ? null
                                : () => ref
                                      .read(bookingNotifierProvider.notifier)
                                      .complete(ticket.id),
                            icon: const Icon(Icons.check),
                            label: const Text('Complete'),
                          ),
                      ],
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
