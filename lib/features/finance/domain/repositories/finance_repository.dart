import '../entities/finance_record_entity.dart';

abstract interface class FinanceRepository {
  Future<Map<String, dynamic>> recordPayment(
    String ticketId,
    String method, {
    String? reference,
  });
  Future<Map<String, dynamic>> getInvoice(String ticketId);
  Future<Map<String, dynamic>> updateSalary(String staffId, String salary);
  Future<FinanceRecordEntity> createPayout(
    String staffId,
    String period, {
    String? amount,
  });
  Future<List<FinanceRecordEntity>> listPayouts(String staffId);
  Future<List<FinanceRecordEntity>> listExpenses({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  });
  Future<FinanceRecordEntity> createExpense(String amount, String category);
  Future<List<FinanceRecordEntity>> listPayments({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  });
  Future<Map<String, dynamic>> getReport({
    required String from,
    required String to,
    String? salonId,
  });
  Future<Map<String, dynamic>> getSummary({String? salonId});
}
