import '../entities/transfer_entity.dart';
import '../entities/transfer_execution_entity.dart';
import '../repositories/transfers_repository.dart';

class ProposeTransferUseCase {
  const ProposeTransferUseCase(this._repository);
  final TransfersRepository _repository;
  Future<TransferEntity> call({
    required String ticketId,
    required String toCutterId,
    required String reason,
  }) => _repository.proposeTransfer(
    ticketId: ticketId,
    toCutterId: toCutterId,
    reason: reason,
  );
}

class ConsentToTransferUseCase {
  const ConsentToTransferUseCase(this._repository);
  final TransfersRepository _repository;
  Future<void> call({
    required String transferId,
    required bool accept,
    required String bookingToken,
  }) => _repository.consentToTransfer(
    transferId: transferId,
    accept: accept,
    bookingToken: bookingToken,
  );
}

class ExecuteTransferUseCase {
  const ExecuteTransferUseCase(this._repository);
  final TransfersRepository _repository;
  Future<TransferExecutionEntity> call(String transferId) =>
      _repository.executeTransfer(transferId);
}
