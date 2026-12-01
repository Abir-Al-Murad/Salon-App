import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/section_tile.dart';
import '../../../../common/widgets/state_card.dart';
import '../../../../common/widgets/status_chip.dart';
import '../../../../core/auth/user_role.dart';
import '../../../auth/presentation/providers/auth_dependencies.dart';
import '../../../catalog/presentation/providers/catalog_dependencies.dart';
import '../providers/dashboard_dependencies.dart';

const double _maxContentWidth = 1100;

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentRoleProvider);
    return role.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
      data: (role) => role == UserRole.owner
          ? const _AdminDashboard()
          : const _DashboardSnapshot(salonId: null),
    );
  }
}

class _AdminDashboard extends ConsumerWidget {
  const _AdminDashboard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salons = ref.watch(salonsProvider);
    return AsyncStateView(
      value: salons,
      onRetry: () => ref.invalidate(salonsProvider),
      isEmpty: (items) => items.isEmpty,
      empty: const EmptyState(
        title: 'No salons yet',
        message: 'Create a salon before viewing its dashboard.',
        icon: Icons.storefront_outlined,
      ),
      data: (items) {
        final selected = ref.watch(selectedDashboardSalonIdProvider);
        final salonId = items.any((item) => item.id == selected)
            ? selected!
            : items.first.id;
        return Column(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: DropdownButtonFormField<String>(
                    key: ValueKey(salonId),
                    initialValue: salonId,
                    decoration: const InputDecoration(
                      labelText: 'Salon',
                      prefixIcon: Icon(Icons.storefront_outlined),
                    ),
                    items: [
                      for (final salon in items)
                        DropdownMenuItem(
                          value: salon.id,
                          child: Text(salon.name),
                        ),
                    ],
                    onChanged: (value) => ref
                        .read(selectedDashboardSalonIdProvider.notifier)
                        .state = value,
                  ),
                ),
              ),
            ),
            Expanded(child: _DashboardSnapshot(salonId: salonId)),
          ],
        );
      },
    );
  }
}

class _DashboardSnapshot extends ConsumerWidget {
  const _DashboardSnapshot({required this.salonId});
  final String? salonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(dashboardSnapshotProvider(salonId));
    return AsyncStateView(
      value: snapshot,
      onRetry: () => ref.invalidate(dashboardSnapshotProvider(salonId)),
      data: (data) {
        final total = data.counts.fold<int>(0, (sum, c) => sum + c.count);
        return RefreshIndicator(
          onRefresh: () async =>
              ref.invalidate(dashboardSnapshotProvider(salonId)),
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints:
                  const BoxConstraints(maxWidth: _maxContentWidth),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(
                          title: 'Today at a glance',
                          subtitle: data.date,
                        ),
                        const SizedBox(height: 14),
                        _SummaryCard(total: total, counts: data.counts),
                        const SizedBox(height: 12),
                        _StatGrid(counts: data.counts),
                        const SizedBox(height: 24),
                        SectionTitle(
                          title: 'Active queue',
                          subtitle: '${data.queue.length} tickets',
                        ),
                        const SizedBox(height: 8),
                        if (data.queue.isEmpty)
                          const EmptyState(
                            title: 'Queue is clear',
                            message: 'There are no active tickets for today.',
                            icon: Icons.event_available_outlined,
                          )
                        else
                          for (final ticket in data.queue)
                            _QueueTile(ticket: ticket),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.total, required this.counts});
  final int total;
  final List<dynamic> counts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final fg = scheme.onPrimaryContainer;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.confirmation_number_outlined, color: fg),
              const SizedBox(width: 8),
              Text(
                'Total tickets',
                style: theme.textTheme.titleSmall?.copyWith(color: fg),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$total',
            style: theme.textTheme.displayMedium?.copyWith(
              color: fg,
              fontWeight: FontWeight.w800,
              height: 1,
            ),
          ),
          if (total > 0) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                height: 8,
                child: Row(
                  children: [
                    for (final c in counts)
                      if (c.count > 0)
                        Expanded(
                          flex: c.count as int,
                          child: ColoredBox(
                            color: _statusColor(scheme, c.status as String),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatGrid extends StatelessWidget {
  const _StatGrid({required this.counts});
  final List<dynamic> counts;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final columns = w >= 900 ? 4 : (w >= 600 ? 3 : 2);
        final itemWidth = (w - 12 * (columns - 1)) / columns;
        final scheme = Theme.of(context).colorScheme;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final c in counts)
              SizedBox(
                width: itemWidth,
                child: StatCard(
                  title: _prettyStatus(c.status as String),
                  value: '${c.count}',
                  icon: _statusIcon(c.status as String),
                  color: _statusColor(scheme, c.status as String),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _QueueTile extends StatelessWidget {
  const _QueueTile({required this.ticket});
  final dynamic ticket;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final serving = ticket.status == 'SERVING';
    final cutter = (ticket.cutterId as String).length > 8
        ? (ticket.cutterId as String).substring(0, 8)
        : ticket.cutterId as String;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: serving
          ? scheme.primaryContainer.withValues(alpha: 0.5)
          : scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: serving ? scheme.primary : scheme.outlineVariant,
          width: serving ? 1.5 : 1,
        ),
      ),
      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor:
          serving ? scheme.primary : scheme.surfaceContainerHighest,
          foregroundColor: serving ? scheme.onPrimary : scheme.onSurface,
          child: Text(
            '${ticket.serial}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        title: Text(
          ticket.personName as String,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Row(
          children: [
            Icon(Icons.schedule, size: 14, color: scheme.onSurfaceVariant),
            const SizedBox(width: 4),
            Text('${ticket.minutes} min'),
            const SizedBox(width: 12),
            Icon(Icons.content_cut, size: 14, color: scheme.onSurfaceVariant),
            const SizedBox(width: 4),
            Flexible(child: Text(cutter, overflow: TextOverflow.ellipsis)),
          ],
        ),
        trailing: StatusChip(status: ticket.status as String),
      ),
    );
  }
}

String _prettyStatus(String status) {
  final s = status.replaceAll('_', ' ').toLowerCase();
  return s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}

IconData _statusIcon(String status) => switch (status) {
  'SERVING' => Icons.content_cut,
  'COMPLETED' => Icons.check_circle_outline,
  'CANCELLED' => Icons.cancel_outlined,
  _ => Icons.hourglass_bottom,
};

Color _statusColor(ColorScheme scheme, String status) => switch (status) {
  'SERVING' => scheme.primary,
  'COMPLETED' => Colors.green.shade600,
  'CANCELLED' => scheme.error,
  _ => scheme.tertiary,
};