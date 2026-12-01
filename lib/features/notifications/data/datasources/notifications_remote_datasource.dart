import '../../../../core/network/api_client.dart';

class NotificationsRemoteDatasource {
  const NotificationsRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Future<List<Map<String, dynamic>>> listNotifications() async {
    final response = await _apiClient.get('/notifications');
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Could not load notifications');
    }
    return ((response.body as Map)['data'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Future<void> retryNotification(String id) async {
    final response = await _apiClient.post('/notifications/$id/retry');
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Could not retry notification');
    }
  }
}
