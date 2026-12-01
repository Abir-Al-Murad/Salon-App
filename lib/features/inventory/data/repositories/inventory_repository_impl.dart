import '../../domain/entities/product_entity.dart';
import '../../domain/entities/stock_movement_entity.dart';
import '../../domain/repositories/inventory_repository.dart';
import '../datasources/inventory_remote_datasource.dart';
import '../models/product_model.dart';
import '../models/stock_movement_model.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  const InventoryRepositoryImpl(this._remote);
  final InventoryRemoteDatasource _remote;

  @override
  Future<List<ProductEntity>> listProducts() async =>
      (await _remote.listProducts()).map(ProductModel.fromJson).toList();

  @override
  Future<ProductEntity> createProduct(String name, String unit) async =>
      ProductModel.fromJson(await _remote.createProduct(name, unit));

  @override
  Future<ProductEntity> updateProduct(
    String productId,
    Map<String, dynamic> changes,
  ) async =>
      ProductModel.fromJson(await _remote.updateProduct(productId, changes));

  @override
  Future<List<StockMovementEntity>> listMovements(
    String productId, {
    int page = 1,
  }) async => (await _remote.listMovements(
    productId,
    page: page,
  )).map(StockMovementModel.fromJson).toList();

  @override
  Future<ProductEntity> recordMovement(
    String productId,
    String delta,
    String reason,
  ) async => ProductModel.fromJson(
    await _remote.recordMovement(productId, delta, reason),
  );
}
