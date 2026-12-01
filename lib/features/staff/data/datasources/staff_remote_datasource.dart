import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';

class StaffRemoteDatasource {
  const StaffRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  List<Map<String, dynamic>> _list(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Staff request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return (envelope['data'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Map<String, dynamic> _data(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Staff request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return Map<String, dynamic>.from(envelope['data'] as Map);
  }

  Future<List<Map<String, dynamic>>> listStaff() async =>
      _list(await _apiClient.get('/staff'));

  Future<Map<String, dynamic>> createStaff(Map<String, dynamic> staff) async =>
      _data(await _apiClient.post('/staff', data: staff));

  Future<Map<String, dynamic>> updateStaff(
    String id,
    Map<String, dynamic> changes,
  ) async => _data(await _apiClient.patch('/staff/$id', data: changes));

  Future<void> deactivateStaff(String id) async {
    final response = await _apiClient.delete('/staff/$id');
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(
            response.errorMessage ?? 'Could not deactivate staff member',
          );
    }
  }
}
