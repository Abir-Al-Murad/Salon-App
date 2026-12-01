import '../../domain/entities/stock_movement_entity.dart';

class StockMovementModel extends StockMovementEntity {
  const StockMovementModel({
    required super.id,
    required super.productId,
    required super.delta,
    required super.reason,
    required super.createdAt,
  });

  factory StockMovementModel.fromJson(Map<String, dynamic> json) =>
      StockMovementModel(
        id: json['id'] as String,
        productId: json['productId'] as String,
        delta: json['delta'].toString(),
        reason: json['reason'] as String,
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
      );
}
