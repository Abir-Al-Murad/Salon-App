import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.salonId,
    required super.name,
    required super.unit,
    required super.quantity,
    required super.lowStockThreshold,
    required super.lowStock,
    required super.active,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as String,
    salonId: json['salonId'] as String,
    name: json['name'] as String,
    unit: json['unit'] as String,
    quantity: json['quantity'].toString(),
    lowStockThreshold: json['lowStockThreshold'].toString(),
    lowStock: json['lowStock'] as bool? ?? false,
    active: json['active'] as bool? ?? true,
  );
}
