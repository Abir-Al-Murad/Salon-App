import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';

class FinanceRemoteDatasource {
  const FinanceRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  dynamic _data(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Finance request failed');
    }
    return (response.body as Map)['data'];
  }

  Future<Map<String, dynamic>> recordPayment(
    String ticketId,
    String method, {
    String? reference,
  }) async => Map<String, dynamic>.from(
    _data(
          await _apiClient.post(
            '/finance/tickets/$ticketId/payment',
            data: {'method': method, 'reference': ?reference},
          ),
        )
        as Map,
  );

  Future<Map<String, dynamic>> getInvoice(String ticketId) async =>
      Map<String, dynamic>.from(
        _data(await _apiClient.get('/finance/tickets/$ticketId/invoice'))
            as Map,
      );

  Future<Map<String, dynamic>> updateSalary(String id, String salary) async =>
      Map<String, dynamic>.from(
        _data(
              await _apiClient.patch(
                '/finance/staff/$id/salary',
                data: {'salary': salary},
              ),
            )
            as Map,
      );

  Future<Map<String, dynamic>> createPayout(
    String id,
    String period,
    String? amount,
  ) async => Map<String, dynamic>.from(
    _data(
          await _apiClient.post(
            '/finance/staff/$id/payouts',
            data: {'period': period, 'amount': ?amount},
          ),
        )
        as Map,
  );

  Future<List<Map<String, dynamic>>> listPayouts(String id) async =>
      (_data(await _apiClient.get('/finance/staff/$id/payouts')) as List)
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();

  Map<String, dynamic> _range({
    required String from,
    required String to,
    String? salonId,
    int? page,
  }) => {'from': from, 'to': to, 'salonId': ?salonId, 'page': ?page};

  Future<List<Map<String, dynamic>>> listExpenses({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  }) async =>
      (_data(
                await _apiClient.get(
                  '/finance/expenses',
                  queryParameters: _range(
                    from: from,
                    to: to,
                    salonId: salonId,
                    page: page,
                  ),
                ),
              )
              as List)
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();

  Future<Map<String, dynamic>> createExpense(
    String amount,
    String category,
  ) async => Map<String, dynamic>.from(
    _data(
          await _apiClient.post(
            '/finance/expenses',
            data: {'amount': amount, 'category': category},
          ),
        )
        as Map,
  );

  Future<List<Map<String, dynamic>>> listPayments({
    required String from,
    required String to,
    String? salonId,
    int page = 1,
  }) async =>
      (_data(
                await _apiClient.get(
                  '/finance/payments',
                  queryParameters: _range(
                    from: from,
                    to: to,
                    salonId: salonId,
                    page: page,
                  ),
                ),
              )
              as List)
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();

  Future<Map<String, dynamic>> getReport({
    required String from,
    required String to,
    String? salonId,
  }) async => Map<String, dynamic>.from(
    _data(
          await _apiClient.get(
            '/finance/reports',
            queryParameters: _range(from: from, to: to, salonId: salonId),
          ),
        )
        as Map,
  );

  Future<Map<String, dynamic>> getSummary({String? salonId}) async =>
      Map<String, dynamic>.from(
        _data(
              await _apiClient.get(
                '/finance/summary',
                queryParameters: salonId == null ? null : {'salonId': salonId},
              ),
            )
            as Map,
      );
}
