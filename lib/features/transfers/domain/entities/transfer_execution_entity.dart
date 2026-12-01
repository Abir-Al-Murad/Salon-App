import 'package:equatable/equatable.dart';

class TransferExecutionEntity extends Equatable {
  const TransferExecutionEntity({
    required this.ticketId,
    required this.cutterId,
    required this.serial,
  });

  final String ticketId;
  final String cutterId;
  final int serial;

  @override
  List<Object?> get props => [ticketId, cutterId, serial];
}
