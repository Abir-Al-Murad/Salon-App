import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/empty_state.dart';
import '../../../../common/widgets/status_chip.dart';
import '../providers/inventory_dependencies.dart';
import '../providers/inventory_providers.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(inventoryNotifierProvider, (previous, next) {
      final message = next.success ?? next.error;
      if (message != null &&
          message != previous?.success &&
          message != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
    final products = ref.watch(productsProvider);
    final action = ref.watch(inventoryNotifierProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: 'Add product',
            icon: Icons.add,
            loading: action.isLoading,
            onPressed: () => _createProduct(context, ref),
          ),
        ),
        Expanded(
          child: AsyncStateView(
            value: products,
            onRetry: () => ref.invalidate(productsProvider),
            isEmpty: (items) => items.isEmpty,
            empty: const EmptyState(
              title: 'Inventory is empty',
              message: 'Add a product to track salon stock.',
              icon: Icons.inventory_2_outlined,
            ),
            data: (items) => RefreshIndicator(
              onRefresh: () async => ref.invalidate(productsProvider),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final product = items[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Icon(
                          product.lowStock
                              ? Icons.warning_amber
                              : Icons.inventory_2_outlined,
                        ),
                      ),
                      title: Text(product.name),
                      subtitle: Text(
                        '${product.quantity} ${product.unit} · threshold ${product.lowStockThreshold}',
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          StatusChip(
                            status: product.lowStock
                                ? 'LOW STOCK'
                                : product.active
                                ? 'ACTIVE'
                                : 'INACTIVE',
                          ),
                          TextButton(
                            onPressed: action.isLoading
                                ? null
                                : () =>
                                      _recordMovement(context, ref, product.id),
                            child: const Text('Adjust'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _createProduct(BuildContext context, WidgetRef ref) async {
    final name = TextEditingController();
    final unit = TextEditingController();
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Product name'),
            ),
            TextField(
              controller: unit,
              decoration: const InputDecoration(
                labelText: 'Unit (e.g. bottle)',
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
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (accepted == true &&
        name.text.trim().isNotEmpty &&
        unit.text.trim().isNotEmpty) {
      await ref
          .read(inventoryNotifierProvider.notifier)
          .createProduct(name.text.trim(), unit.text.trim());
    }
    name.dispose();
    unit.dispose();
  }

  Future<void> _recordMovement(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final delta = TextEditingController();
    final reason = TextEditingController();
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Adjust stock'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: delta,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Quantity change (+/-)',
              ),
            ),
            TextField(
              controller: reason,
              decoration: const InputDecoration(labelText: 'Reason'),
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
        delta.text.trim().isNotEmpty &&
        reason.text.trim().isNotEmpty) {
      await ref
          .read(inventoryNotifierProvider.notifier)
          .recordMovement(id, delta.text.trim(), reason.text.trim());
    }
    delta.dispose();
    reason.dispose();
  }
}
