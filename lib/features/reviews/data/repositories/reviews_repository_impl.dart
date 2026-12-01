import '../../domain/entities/review_entity.dart';
import '../../domain/entities/review_page_entity.dart';
import '../../domain/repositories/reviews_repository.dart';
import '../datasources/reviews_remote_datasource.dart';
import '../models/review_model.dart';
import '../models/review_page_model.dart';

class ReviewsRepositoryImpl implements ReviewsRepository {
  const ReviewsRepositoryImpl(this._remote);
  final ReviewsRemoteDatasource _remote;

  @override
  Future<ReviewEntity> createReview(
    String ticketId,
    String bookingToken,
    int rating, {
    String comment = '',
  }) async => ReviewModel.fromJson(
    await _remote.createReview(
      ticketId,
      bookingToken,
      rating,
      comment: comment,
    ),
  );

  @override
  Future<ReviewPageEntity> listCutterReviews(
    String cutterId, {
    int page = 1,
  }) async => ReviewPageModel.fromJson(
    await _remote.listCutterReviews(cutterId, page: page),
  );
}
