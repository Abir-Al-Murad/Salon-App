import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/inventory_repository.dart';
import '../providers/inventory_dependencies.dart';
import '../states/inventory_state.dart';

class InventoryNotifier extends Notifier<InventoryState> {
  InventoryRepository get _repository => ref.read(inventoryRepositoryProvider);
  @override
  InventoryState build() => const InventoryState();

  Future<void> createProduct(String name, String unit) =>
      _run(() => _repository.createProduct(name, unit), 'Product created.');
  Future<void> updateProduct(String id, Map<String, dynamic> changes) =>
      _run(() => _repository.updateProduct(id, changes), 'Product updated.');
  Future<void> recordMovement(String id, String delta, String reason) => _run(
    () => _repository.recordMovement(id, delta, reason),
    'Stock updated.',
  );

  Future<void> _run(
    Future<Object?> Function() operation,
    String message,
  ) async {
    state = const InventoryState(isLoading: true);
    try {
      state = InventoryState(value: await operation(), success: message);
      ref.invalidate(productsProvider);
    } catch (error) {
      state = InventoryState(error: error.toString());
    }
  }
}
