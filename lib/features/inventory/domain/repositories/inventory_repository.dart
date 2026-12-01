import '../entities/product_entity.dart';
import '../entities/stock_movement_entity.dart';

abstract interface class InventoryRepository {
  Future<List<ProductEntity>> listProducts();
  Future<ProductEntity> createProduct(String name, String unit);
  Future<ProductEntity> updateProduct(
    String productId,
    Map<String, dynamic> changes,
  );
  Future<List<StockMovementEntity>> listMovements(
    String productId, {
    int page = 1,
  });
  Future<ProductEntity> recordMovement(
    String productId,
    String delta,
    String reason,
  );
}
