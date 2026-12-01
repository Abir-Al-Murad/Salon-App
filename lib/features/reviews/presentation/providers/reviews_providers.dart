import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/reviews_notifier.dart';
import '../states/reviews_state.dart';

export 'reviews_dependencies.dart';

final reviewsNotifierProvider = NotifierProvider<ReviewsNotifier, ReviewsState>(
  ReviewsNotifier.new,
);
