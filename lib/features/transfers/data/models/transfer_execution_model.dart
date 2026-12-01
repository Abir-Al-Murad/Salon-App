import '../../domain/entities/transfer_execution_entity.dart';

class TransferExecutionModel extends TransferExecutionEntity {
  const TransferExecutionModel({
    required super.ticketId,
    required super.cutterId,
    required super.serial,
  });

  factory TransferExecutionModel.fromJson(Map<String, dynamic> json) =>
      TransferExecutionModel(
        ticketId: json['ticketId'] as String,
        cutterId: json['cutterId'] as String,
        serial: (json['serial'] as num).toInt(),
      );
}
