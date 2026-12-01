import 'package:equatable/equatable.dart';

import 'review_entity.dart';

class ReviewPageEntity extends Equatable {
  const ReviewPageEntity({
    required this.average,
    required this.count,
    required this.page,
    required this.items,
  });
  final double? average;
  final int count;
  final int page;
  final List<ReviewEntity> items;

  @override
  List<Object?> get props => [average, count, page, items];
}
