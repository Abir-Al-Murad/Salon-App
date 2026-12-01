import '../../domain/entities/finance_record_entity.dart';
import '../../domain/repositories/finance_repository.dart';
import '../datasources/finance_remote_datasource.dart';
import '../models/finance_record_model.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  const FinanceRepositoryImpl(this._remote);
  final FinanceRemoteDatasource _remote;

  @override
  Future<Map<String, dynamic>> recordPayment(
    String id,
    String method, {
    String? reference,
  }) => _remote.recordPayment(id, method, reference: reference);
  @override
  Future<Map<String, dynamic>> getInvoice(String id) => _remote.getInvoice(id);
  @override
  Future<Map<String, dynamic>> updateSalary(String id, String salary) =>
      _remote.updateSalary(id, salary);
  @override
  Future<FinanceRecordEntity> createPayout(
    String id,
    String period, {
    String? amount,
  }) async => FinanceRecordModel.fromJson(
    await _remote.createPayout(id, period, amount),
  );
  @override
  Future<List<FinanceRecordEntity>> listPayouts(String id) async =>
      (await _remote.listPayouts(id)).map(FinanceRecordModel.fromJson).toList();
  @override
  Future<List<FinanceRecordEntity>> listExpenses({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  }) async => (await _remote.listExpenses(
    from: from,
    to: to,
    salonId: salonId,
    page: page,
  )).map(FinanceRecordModel.fromJson).toList();
  @override
  Future<FinanceRecordEntity> createExpense(
    String amount,
    String category,
  ) async => FinanceRecordModel.fromJson(
    await _remote.createExpense(amount, category),
  );
  @override
  Future<List<FinanceRecordEntity>> listPayments({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  }) async => (await _remote.listPayments(
    from: from,
    to: to,
    salonId: salonId,
    page: page,
  )).map(FinanceRecordModel.fromJson).toList();
  @override
  Future<Map<String, dynamic>> getReport({
    required String from,
    required String to,
    String? salonId,
  }) => _remote.getReport(from: from, to: to, salonId: salonId);
  @override
  Future<Map<String, dynamic>> getSummary({String? salonId}) =>
      _remote.getSummary(salonId: salonId);
}
