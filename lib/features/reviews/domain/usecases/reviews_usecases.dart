import '../entities/review_entity.dart';
import '../entities/review_page_entity.dart';
import '../repositories/reviews_repository.dart';

class CreateReviewUseCase {
  const CreateReviewUseCase(this._repository);
  final ReviewsRepository _repository;
  Future<ReviewEntity> call(
    String ticketId,
    String bookingToken,
    int rating, {
    String comment = '',
  }) => _repository.createReview(
    ticketId,
    bookingToken,
    rating,
    comment: comment,
  );
}

class ListCutterReviewsUseCase {
  const ListCutterReviewsUseCase(this._repository);
  final ReviewsRepository _repository;
  Future<ReviewPageEntity> call(String cutterId, {int page = 1}) =>
      _repository.listCutterReviews(cutterId, page: page);
}
