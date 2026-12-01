import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response.dart';

class BookingRemoteDatasource {
  const BookingRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Map<String, dynamic> _data(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Booking request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    final data = envelope['data'];
    return data == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(data as Map);
  }

  List<Map<String, dynamic>> _list(ApiResponse response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Booking request failed');
    }
    final envelope = Map<String, dynamic>.from(response.body as Map);
    return (envelope['data'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Future<Map<String, dynamic>> createBooking(
    Map<String, dynamic> booking,
  ) async => _data(await _apiClient.post('/bookings', data: booking));

  Future<Map<String, dynamic>> createManualBooking(
    Map<String, dynamic> booking,
  ) async => _data(await _apiClient.post('/manual-bookings', data: booking));

  Future<Map<String, dynamic>> getBooking(
    String id,
    String bookingToken,
  ) async => _data(
    await _apiClient.get(
      '/bookings/$id',
      options: Options(headers: {'x-booking-token': bookingToken}),
    ),
  );

  Future<Map<String, dynamic>> getCutterQueue(
    String cutterId, {
    String? date,
  }) async => _data(
    await _apiClient.get(
      '/cutters/$cutterId/queue',
      queryParameters: date == null ? null : {'date': date},
    ),
  );

  Future<List<Map<String, dynamic>>> getStaffQueue({String? date}) async =>
      _list(
        await _apiClient.get(
          '/staff/queue',
          queryParameters: date == null ? null : {'date': date},
        ),
      );

  Future<void> _action(String path, {String? bookingToken}) async {
    final response = await _apiClient.post(
      path,
      options: bookingToken == null
          ? null
          : Options(headers: {'x-booking-token': bookingToken}),
    );
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Booking action failed');
    }
  }

  Future<void> checkInTicket(String id, {String? bookingToken}) =>
      _action('/tickets/$id/check-in', bookingToken: bookingToken);

  Future<void> callTicket(String id) => _action('/tickets/$id/call');
  Future<void> startTicket(String id) => _action('/tickets/$id/start');
  Future<void> completeTicket(String id) => _action('/tickets/$id/complete');

  Future<void> completeTicketService(String ticketId, String serviceId) =>
      _action('/tickets/$ticketId/services/$serviceId/complete');

  Future<void> updateTicketServices(
    String ticketId,
    List<String> serviceIds, {
    String? bookingToken,
  }) async {
    final response = await _apiClient.patch(
      '/tickets/$ticketId/services',
      data: {'serviceIds': serviceIds},
      options: bookingToken == null
          ? null
          : Options(headers: {'x-booking-token': bookingToken}),
    );
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(
            response.errorMessage ?? 'Could not update ticket services',
          );
    }
  }

  Future<void> cancelTicket(String ticketId, {String? bookingToken}) =>
      _action('/tickets/$ticketId/cancel', bookingToken: bookingToken);
}
