import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';

class TransfersRemoteDatasource {
  const TransfersRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Map<String, dynamic> _data(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Transfer request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    final data = envelope['data'];
    return data == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(data as Map);
  }

  Future<Map<String, dynamic>> proposeTransfer({
    required String ticketId,
    required String toCutterId,
    required String reason,
  }) async => _data(
    await _apiClient.post(
      '/tickets/$ticketId/transfer-proposals',
      data: {'toCutterId': toCutterId, 'reason': reason},
    ),
  );

  Future<void> consentToTransfer({
    required String transferId,
    required bool accept,
    required String bookingToken,
  }) async {
    final response = await _apiClient.post(
      '/transfers/$transferId/consent',
      data: {'accept': accept},
      options: Options(headers: {'x-booking-token': bookingToken}),
    );
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(
            response.errorMessage ?? 'Could not submit transfer consent',
          );
    }
  }

  Future<Map<String, dynamic>> executeTransfer(String transferId) async =>
      _data(await _apiClient.post('/transfers/$transferId/execute'));
}
