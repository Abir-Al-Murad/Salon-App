import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/section_tile.dart';
import '../../../../core/auth/user_role.dart';
import '../../../auth/presentation/providers/auth_dependencies.dart';
import '../../../catalog/presentation/providers/catalog_dependencies.dart';
import '../providers/finance_dependencies.dart';
import '../providers/finance_providers.dart';

class FinanceScreen extends ConsumerWidget {
  const FinanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(financeNotifierProvider, (previous, next) {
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
          ? const _OwnerFinance()
          : const _FinanceSummary(salonId: null),
    );
  }
}

class _OwnerFinance extends ConsumerWidget {
  const _OwnerFinance();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salons = ref.watch(salonsProvider);
    return AsyncStateView(
      value: salons,
      onRetry: () => ref.invalidate(salonsProvider),
      isEmpty: (items) => items.isEmpty,
      empty: const EmptyState(
        title: 'No salons',
        message: 'Create a salon before viewing financial reports.',
        icon: Icons.storefront_outlined,
      ),
      data: (items) {
        final selected = ref.watch(selectedFinanceSalonIdProvider);
        final salonId = items.any((item) => item.id == selected)
            ? selected!
            : items.first.id;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: DropdownButtonFormField<String>(
                key: ValueKey(salonId),
                initialValue: salonId,
                decoration: const InputDecoration(labelText: 'Salon'),
                items: [
                  for (final item in items)
                    DropdownMenuItem(value: item.id, child: Text(item.name)),
                ],
                onChanged: (value) =>
                    ref.read(selectedFinanceSalonIdProvider.notifier).state =
                        value,
              ),
            ),
            Expanded(child: _FinanceSummary(salonId: salonId)),
          ],
        );
      },
    );
  }
}

class _FinanceSummary extends ConsumerWidget {
  const _FinanceSummary({required this.salonId});
  final String? salonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(financeSummaryProvider(salonId));
    final role = ref.watch(currentRoleProvider).value;
    return AsyncStateView(
      value: summary,
      onRetry: () => ref.invalidate(financeSummaryProvider(salonId)),
      data: (data) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionTitle(
            title: 'Financial overview',
            subtitle: 'Current salon totals from the server.',
          ),
          const SizedBox(height: 12),
          for (final entry in data.entries)
            Card(
              child: ListTile(
                title: Text(_label(entry.key)),
                trailing: Text(
                  _value(entry.value),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
          if (role == UserRole.manager) ...[
            const SizedBox(height: 14),
            AppButton(
              label: 'Record expense',
              icon: Icons.add,
              onPressed: () => _expense(context, ref),
            ),
            const SizedBox(height: 8),
            AppButton(
              label: 'Record ticket payment',
              icon: Icons.payments_outlined,
              onPressed: () => _payment(context, ref),
              expanded: false,
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _expense(BuildContext context, WidgetRef ref) async {
    final amount = TextEditingController();
    final category = TextEditingController();
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Record expense'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amount,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            TextField(
              controller: category,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (accepted == true &&
        amount.text.isNotEmpty &&
        category.text.isNotEmpty) {
      await ref
          .read(financeNotifierProvider.notifier)
          .createExpense(amount.text.trim(), category.text.trim());
      ref.invalidate(financeSummaryProvider(salonId));
    }
    amount.dispose();
    category.dispose();
  }

  Future<void> _payment(BuildContext context, WidgetRef ref) async {
    final ticketId = TextEditingController();
    final reference = TextEditingController();
    var method = 'CASH';
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Record ticket payment'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ticketId,
                decoration: const InputDecoration(labelText: 'Ticket ID'),
              ),
              DropdownButtonFormField<String>(
                initialValue: method,
                decoration: const InputDecoration(labelText: 'Method'),
                items: const [
                  DropdownMenuItem(value: 'CASH', child: Text('Cash')),
                  DropdownMenuItem(value: 'BKASH', child: Text('bKash')),
                  DropdownMenuItem(value: 'NAGAD', child: Text('Nagad')),
                  DropdownMenuItem(value: 'ROCKET', child: Text('Rocket')),
                ],
                onChanged: (value) => setState(() => method = value ?? 'CASH'),
              ),
              if (method != 'CASH')
                TextField(
                  controller: reference,
                  decoration: const InputDecoration(
                    labelText: 'Payment reference',
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Record'),
            ),
          ],
        ),
      ),
    );
    if (accepted == true && ticketId.text.isNotEmpty) {
      await ref
          .read(financeNotifierProvider.notifier)
          .recordPayment(
            ticketId.text.trim(),
            method,
            reference: method == 'CASH' ? null : reference.text.trim(),
          );
      ref.invalidate(financeSummaryProvider(salonId));
    }
    ticketId.dispose();
    reference.dispose();
  }

  String _label(String value) => value
      .replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match[1]}')
      .trim();
  String _value(Object? value) => value is Map || value is List
      ? value.toString()
      : value?.toString() ?? '—';
}
