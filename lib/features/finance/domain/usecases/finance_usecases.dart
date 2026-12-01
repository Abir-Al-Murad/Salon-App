import '../entities/finance_record_entity.dart';
import '../repositories/finance_repository.dart';

class RecordPaymentUseCase {
  const RecordPaymentUseCase(this._repository);
  final FinanceRepository _repository;
  Future<Map<String, dynamic>> call(
    String ticketId,
    String method, {
    String? reference,
  }) => _repository.recordPayment(ticketId, method, reference: reference);
}

class GetInvoiceUseCase {
  const GetInvoiceUseCase(this._repository);
  final FinanceRepository _repository;
  Future<Map<String, dynamic>> call(String ticketId) =>
      _repository.getInvoice(ticketId);
}

class UpdateSalaryUseCase {
  const UpdateSalaryUseCase(this._repository);
  final FinanceRepository _repository;
  Future<Map<String, dynamic>> call(String staffId, String salary) =>
      _repository.updateSalary(staffId, salary);
}

class CreatePayoutUseCase {
  const CreatePayoutUseCase(this._repository);
  final FinanceRepository _repository;
  Future<FinanceRecordEntity> call(
    String staffId,
    String period, {
    String? amount,
  }) => _repository.createPayout(staffId, period, amount: amount);
}

class ListPayoutsUseCase {
  const ListPayoutsUseCase(this._repository);
  final FinanceRepository _repository;
  Future<List<FinanceRecordEntity>> call(String staffId) =>
      _repository.listPayouts(staffId);
}

class ListExpensesUseCase {
  const ListExpensesUseCase(this._repository);
  final FinanceRepository _repository;
  Future<List<FinanceRecordEntity>> call({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  }) => _repository.listExpenses(
    from: from,
    to: to,
    salonId: salonId,
    page: page,
  );
}

class CreateExpenseUseCase {
  const CreateExpenseUseCase(this._repository);
  final FinanceRepository _repository;
  Future<FinanceRecordEntity> call(String amount, String category) =>
      _repository.createExpense(amount, category);
}

class ListPaymentsUseCase {
  const ListPaymentsUseCase(this._repository);
  final FinanceRepository _repository;
  Future<List<FinanceRecordEntity>> call({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  }) => _repository.listPayments(
    from: from,
    to: to,
    salonId: salonId,
    page: page,
  );
}

class GetFinanceReportUseCase {
  const GetFinanceReportUseCase(this._repository);
  final FinanceRepository _repository;
  Future<Map<String, dynamic>> call({
    required String from,
    required String to,
    String? salonId,
  }) => _repository.getReport(from: from, to: to, salonId: salonId);
}

class GetFinanceSummaryUseCase {
  const GetFinanceSummaryUseCase(this._repository);
  final FinanceRepository _repository;
  Future<Map<String, dynamic>> call({String? salonId}) =>
      _repository.getSummary(salonId: salonId);
}
