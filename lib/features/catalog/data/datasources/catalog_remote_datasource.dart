import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';

class CatalogRemoteDatasource {
  const CatalogRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Map<String, dynamic> _data(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Catalog request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return Map<String, dynamic>.from(envelope['data'] as Map);
  }

  List<Map<String, dynamic>> _list(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Catalog request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return (envelope['data'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Future<List<Map<String, dynamic>>> listSalons() async =>
      _list(await _apiClient.get('/salons'));

  Future<Map<String, dynamic>> createSalon(String name) async =>
      _data(await _apiClient.post('/salons', data: {'name': name}));

  Future<Map<String, dynamic>> updateSalon(
    String id,
    Map<String, dynamic> changes,
  ) async => _data(await _apiClient.patch('/salons/$id', data: changes));

  Future<List<Map<String, dynamic>>> listCutters(String salonId) async =>
      _list(await _apiClient.get('/salons/$salonId/cutters'));

  Future<List<Map<String, dynamic>>> listServices(String salonId) async =>
      _list(await _apiClient.get('/salons/$salonId/services'));

  Future<Map<String, dynamic>> createService(
    String salonId,
    Map<String, dynamic> service,
  ) async =>
      _data(await _apiClient.post('/salons/$salonId/services', data: service));

  Future<Map<String, dynamic>> updateService(
    String serviceId,
    Map<String, dynamic> changes,
  ) async =>
      _data(await _apiClient.patch('/services/$serviceId', data: changes));

  Future<void> archiveService(String serviceId) async {
    final response = await _apiClient.delete('/services/$serviceId');
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Could not archive service');
    }
  }
}
