import '../entities/product_entity.dart';
import '../entities/stock_movement_entity.dart';
import '../repositories/inventory_repository.dart';

class ListProductsUseCase {
  const ListProductsUseCase(this._repository);
  final InventoryRepository _repository;
  Future<List<ProductEntity>> call() => _repository.listProducts();
}

class CreateProductUseCase {
  const CreateProductUseCase(this._repository);
  final InventoryRepository _repository;
  Future<ProductEntity> call(String name, String unit) =>
      _repository.createProduct(name, unit);
}

class UpdateProductUseCase {
  const UpdateProductUseCase(this._repository);
  final InventoryRepository _repository;
  Future<ProductEntity> call(String productId, Map<String, dynamic> changes) =>
      _repository.updateProduct(productId, changes);
}

class ListStockMovementsUseCase {
  const ListStockMovementsUseCase(this._repository);
  final InventoryRepository _repository;
  Future<List<StockMovementEntity>> call(String productId, {int page = 1}) =>
      _repository.listMovements(productId, page: page);
}

class RecordStockMovementUseCase {
  const RecordStockMovementUseCase(this._repository);
  final InventoryRepository _repository;
  Future<ProductEntity> call(String productId, String delta, String reason) =>
      _repository.recordMovement(productId, delta, reason);
}
