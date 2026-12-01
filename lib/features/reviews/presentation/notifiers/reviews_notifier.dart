import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/reviews_repository.dart';
import '../providers/reviews_dependencies.dart';
import '../states/reviews_state.dart';

class ReviewsNotifier extends Notifier<ReviewsState> {
  ReviewsRepository get _repository => ref.read(reviewsRepositoryProvider);
  @override
  ReviewsState build() => const ReviewsState();

  Future<void> create({
    required String ticketId,
    required String bookingToken,
    required int rating,
    String comment = '',
  }) async {
    state = const ReviewsState(isLoading: true);
    try {
      final review = await _repository.createReview(
        ticketId,
        bookingToken,
        rating,
        comment: comment,
      );
      state = ReviewsState(value: review, success: 'Review submitted.');
    } catch (error) {
      state = ReviewsState(error: error.toString());
    }
  }
}
