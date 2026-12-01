import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class ReviewsRemoteDatasource {
  const ReviewsRemoteDatasource(this._apiClient);
  final ApiClient _apiClient;

  Map<String, dynamic> _data(dynamic response) {
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Review request failed');
    }
    return Map<String, dynamic>.from((response.body as Map)['data'] as Map);
  }

  Future<Map<String, dynamic>> createReview(
    String ticketId,
    String bookingToken,
    int rating, {
    String comment = '',
  }) async => _data(
    await _apiClient.post(
      '/tickets/$ticketId/review',
      data: {'rating': rating, 'comment': comment},
      options: Options(headers: {'x-booking-token': bookingToken}),
    ),
  );

  Future<Map<String, dynamic>> listCutterReviews(
    String cutterId, {
    int page = 1,
  }) async {
    final response = await _apiClient.get(
      '/cutters/$cutterId/reviews',
      queryParameters: {'page': page},
    );
    if (!response.isSuccess) {
      throw response.failure ??
          Exception(response.errorMessage ?? 'Review request failed');
    }
    return Map<String, dynamic>.from((response.body as Map)['data'] as Map);
  }
}
