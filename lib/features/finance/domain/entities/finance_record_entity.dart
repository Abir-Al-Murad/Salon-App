import 'package:equatable/equatable.dart';

class FinanceRecordEntity extends Equatable {
  const FinanceRecordEntity({
    required this.id,
    required this.amount,
    this.kind,
    this.period,
    this.method,
    this.reference,
    this.category,
    this.createdAt,
  });
  final String id;
  final String amount;
  final String? kind;
  final String? period;
  final String? method;
  final String? reference;
  final String? category;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    amount,
    kind,
    period,
    method,
    reference,
    category,
    createdAt,
  ];
}
