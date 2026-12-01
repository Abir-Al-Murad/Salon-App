import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/reviews_remote_datasource.dart';
import '../../data/repositories/reviews_repository_impl.dart';
import '../../domain/repositories/reviews_repository.dart';

final reviewsRepositoryProvider = Provider<ReviewsRepository>((ref) {
  return ReviewsRepositoryImpl(
    ReviewsRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final selectedReviewsCutterIdProvider = StateProvider<String>((ref) => '');

final cutterReviewsProvider = FutureProvider.family((ref, String cutterId) {
  return ref.watch(reviewsRepositoryProvider).listCutterReviews(cutterId);
});
