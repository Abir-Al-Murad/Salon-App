import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  const ProductEntity({
    required this.id,
    required this.salonId,
    required this.name,
    required this.unit,
    required this.quantity,
    required this.lowStockThreshold,
    required this.lowStock,
    required this.active,
  });
  final String id;
  final String salonId;
  final String name;
  final String unit;
  final String quantity;
  final String lowStockThreshold;
  final bool lowStock;
  final bool active;

  @override
  List<Object?> get props => [
    id,
    salonId,
    name,
    unit,
    quantity,
    lowStockThreshold,
    lowStock,
    active,
  ];
}
