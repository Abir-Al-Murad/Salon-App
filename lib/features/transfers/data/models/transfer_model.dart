import '../../domain/entities/transfer_entity.dart';

class TransferModel extends TransferEntity {
  const TransferModel({
    required super.id,
    required super.ticketId,
    required super.managerId,
    required super.fromCutterId,
    required super.toCutterId,
    required super.oldSerial,
    required super.newSerial,
    required super.reason,
    required super.consent,
    required super.consentAt,
    required super.createdAt,
  });

  factory TransferModel.fromJson(Map<String, dynamic> json) => TransferModel(
    id: json['id'] as String,
    ticketId: json['ticketId'] as String,
    managerId: json['managerId'] as String,
    fromCutterId: json['fromCutterId'] as String,
    toCutterId: json['toCutterId'] as String,
    oldSerial: (json['oldSerial'] as num).toInt(),
    newSerial: (json['newSerial'] as num?)?.toInt(),
    reason: json['reason'] as String,
    consent: json['consent'] as String,
    consentAt: DateTime.tryParse(json['consentAt']?.toString() ?? ''),
    createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
  );
}
