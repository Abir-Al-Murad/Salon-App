import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/inventory_remote_datasource.dart';
import '../../data/repositories/inventory_repository_impl.dart';
import '../../domain/repositories/inventory_repository.dart';

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  return InventoryRepositoryImpl(
    InventoryRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final productsProvider = FutureProvider((ref) {
  return ref.watch(inventoryRepositoryProvider).listProducts();
});

final stockMovementsProvider = FutureProvider.family((ref, String productId) {
  return ref.watch(inventoryRepositoryProvider).listMovements(productId);
});
