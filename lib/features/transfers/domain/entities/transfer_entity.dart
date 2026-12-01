import 'package:equatable/equatable.dart';

class TransferEntity extends Equatable {
  const TransferEntity({
    required this.id,
    required this.ticketId,
    required this.managerId,
    required this.fromCutterId,
    required this.toCutterId,
    required this.oldSerial,
    required this.newSerial,
    required this.reason,
    required this.consent,
    required this.consentAt,
    required this.createdAt,
  });

  final String id;
  final String ticketId;
  final String managerId;
  final String fromCutterId;
  final String toCutterId;
  final int oldSerial;
  final int? newSerial;
  final String reason;
  final String consent;
  final DateTime? consentAt;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    ticketId,
    managerId,
    fromCutterId,
    toCutterId,
    oldSerial,
    newSerial,
    reason,
    consent,
    consentAt,
    createdAt,
  ];
}
