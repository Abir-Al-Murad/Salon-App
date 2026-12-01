import '../../domain/entities/review_page_entity.dart';
import 'review_model.dart';

class ReviewPageModel extends ReviewPageEntity {
  const ReviewPageModel({
    required super.average,
    required super.count,
    required super.page,
    required super.items,
  });

  factory ReviewPageModel.fromJson(Map<String, dynamic> json) =>
      ReviewPageModel(
        average: (json['average'] as num?)?.toDouble(),
        count: (json['count'] as num?)?.toInt() ?? 0,
        page: (json['page'] as num?)?.toInt() ?? 1,
        items: (json['items'] as List? ?? const [])
            .map(
              (item) =>
                  ReviewModel.fromJson(Map<String, dynamic>.from(item as Map)),
            )
            .toList(),
      );
}
