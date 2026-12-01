import '../entities/review_entity.dart';
import '../entities/review_page_entity.dart';

abstract interface class ReviewsRepository {
  Future<ReviewEntity> createReview(
    String ticketId,
    String bookingToken,
    int rating, {
    String comment = '',
  });
  Future<ReviewPageEntity> listCutterReviews(String cutterId, {int page = 1});
}
