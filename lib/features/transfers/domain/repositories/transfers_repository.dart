import '../entities/transfer_entity.dart';
import '../entities/transfer_execution_entity.dart';

abstract interface class TransfersRepository {
  Future<TransferEntity> proposeTransfer({
    required String ticketId,
    required String toCutterId,
    required String reason,
  });
  Future<void> consentToTransfer({
    required String transferId,
    required bool accept,
    required String bookingToken,
  });
  Future<TransferExecutionEntity> executeTransfer(String transferId);
}
