import '../../../../core/network/api_client.dart';

class DashboardRemoteDatasource {
  const DashboardRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Future<Map<String, dynamic>> getSnapshot({String? salonId}) async {
    final response = await _apiClient.get(
      '/dashboard',
      queryParameters: salonId == null ? null : {'salonId': salonId},
    );
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Could not load dashboard');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return Map<String, dynamic>.from(envelope['data'] as Map);
  }
}
