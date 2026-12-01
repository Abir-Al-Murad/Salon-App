import '../../domain/entities/finance_record_entity.dart';

class FinanceRecordModel extends FinanceRecordEntity {
  const FinanceRecordModel({
    required super.id,
    required super.amount,
    super.kind,
    super.period,
    super.method,
    super.reference,
    super.category,
    super.createdAt,
  });

  factory FinanceRecordModel.fromJson(Map<String, dynamic> json) =>
      FinanceRecordModel(
        id: json['id']?.toString() ?? '',
        amount: json['amount']?.toString() ?? '0',
        kind: json['kind']?.toString(),
        period: json['period']?.toString(),
        method: json['method']?.toString(),
        reference: json['reference']?.toString(),
        category: json['category']?.toString(),
        createdAt: DateTime.tryParse(
          (json['createdAt'] ?? json['paidAt'])?.toString() ?? '',
        ),
      );
}
