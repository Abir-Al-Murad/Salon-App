import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';

class InventoryRemoteDatasource {
  const InventoryRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Map<String, dynamic> _data(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Inventory request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return Map<String, dynamic>.from(envelope['data'] as Map);
  }

  List<Map<String, dynamic>> _list(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Inventory request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return (envelope['data'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Future<List<Map<String, dynamic>>> listProducts() async =>
      _list(await _apiClient.get('/inventory'));

  Future<Map<String, dynamic>> createProduct(String name, String unit) async =>
      _data(
        await _apiClient.post('/inventory', data: {'name': name, 'unit': unit}),
      );

  Future<Map<String, dynamic>> updateProduct(
    String id,
    Map<String, dynamic> changes,
  ) async => _data(await _apiClient.patch('/inventory/$id', data: changes));

  Future<List<Map<String, dynamic>>> listMovements(
    String id, {
    int page = 1,
  }) async => _list(
    await _apiClient.get(
      '/inventory/$id/movements',
      queryParameters: {'page': page},
    ),
  );

  Future<Map<String, dynamic>> recordMovement(
    String id,
    String delta,
    String reason,
  ) async => _data(
    await _apiClient.post(
      '/inventory/$id/movements',
      data: {'delta': delta, 'reason': reason},
    ),
  );
}
