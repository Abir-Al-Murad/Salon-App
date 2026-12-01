import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/transfers_repository.dart';
import '../providers/transfers_dependencies.dart';
import '../states/transfers_state.dart';

class TransfersNotifier extends Notifier<TransfersState> {
  TransfersRepository get _repository => ref.read(transfersRepositoryProvider);

  @override
  TransfersState build() => const TransfersState();

  Future<void> propose({
    required String ticketId,
    required String toCutterId,
    required String reason,
  }) => _run(
    () => _repository.proposeTransfer(
      ticketId: ticketId,
      toCutterId: toCutterId,
      reason: reason,
    ),
    'Transfer proposal sent.',
  );

  Future<void> consent({
    required String transferId,
    required bool accept,
    required String bookingToken,
  }) => _run(
    () => _repository.consentToTransfer(
      transferId: transferId,
      accept: accept,
      bookingToken: bookingToken,
    ),
    accept ? 'Transfer accepted.' : 'Transfer declined.',
  );

  Future<void> execute(String transferId) =>
      _run(() => _repository.executeTransfer(transferId), 'Transfer executed.');

  Future<void> _run(
    Future<Object?> Function() operation,
    String message,
  ) async {
    state = const TransfersState(isLoading: true);
    try {
      final value = await operation();
      state = TransfersState(success: message, value: value);
    } catch (error) {
      state = TransfersState(error: error.toString());
    }
  }
}
