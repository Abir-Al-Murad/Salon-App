import '../../domain/entities/transfer_entity.dart';
import '../../domain/entities/transfer_execution_entity.dart';
import '../../domain/repositories/transfers_repository.dart';
import '../datasources/transfers_remote_datasource.dart';
import '../models/transfer_model.dart';
import '../models/transfer_execution_model.dart';

class TransfersRepositoryImpl implements TransfersRepository {
  const TransfersRepositoryImpl(this._remote);
  final TransfersRemoteDatasource _remote;

  @override
  Future<TransferEntity> proposeTransfer({
    required String ticketId,
    required String toCutterId,
    required String reason,
  }) async => TransferModel.fromJson(
    await _remote.proposeTransfer(
      ticketId: ticketId,
      toCutterId: toCutterId,
      reason: reason,
    ),
  );

  @override
  Future<void> consentToTransfer({
    required String transferId,
    required bool accept,
    required String bookingToken,
  }) => _remote.consentToTransfer(
    transferId: transferId,
    accept: accept,
    bookingToken: bookingToken,
  );

  @override
  Future<TransferExecutionEntity> executeTransfer(String transferId) async =>
      TransferExecutionModel.fromJson(
        await _remote.executeTransfer(transferId),
      );
}
