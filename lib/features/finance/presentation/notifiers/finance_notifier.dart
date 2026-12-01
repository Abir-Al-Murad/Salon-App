import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/finance_repository.dart';
import '../providers/finance_dependencies.dart';
import '../states/finance_state.dart';

class FinanceNotifier extends Notifier<FinanceState> {
  FinanceRepository get _repository => ref.read(financeRepositoryProvider);
  @override
  FinanceState build() => const FinanceState();

  Future<void> recordPayment(
    String ticketId,
    String method, {
    String? reference,
  }) => _run(
    () => _repository.recordPayment(ticketId, method, reference: reference),
    'Payment recorded.',
  );
  Future<void> createExpense(String amount, String category) => _run(
    () => _repository.createExpense(amount, category),
    'Expense recorded.',
  );
  Future<void> createPayout(String staffId, String period, {String? amount}) =>
      _run(
        () => _repository.createPayout(staffId, period, amount: amount),
        'Payout recorded.',
      );
  Future<void> updateSalary(String staffId, String salary) =>
      _run(() => _repository.updateSalary(staffId, salary), 'Salary updated.');

  Future<void> _run(
    Future<Object?> Function() operation,
    String message,
  ) async {
    state = const FinanceState(isLoading: true);
    try {
      state = FinanceState(value: await operation(), success: message);
    } catch (error) {
      state = FinanceState(error: error.toString());
    }
  }
}
