import 'package:equatable/equatable.dart';

class StockMovementEntity extends Equatable {
  const StockMovementEntity({
    required this.id,
    required this.productId,
    required this.delta,
    required this.reason,
    required this.createdAt,
  });
  final String id;
  final String productId;
  final String delta;
  final String reason;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, productId, delta, reason, createdAt];
}
