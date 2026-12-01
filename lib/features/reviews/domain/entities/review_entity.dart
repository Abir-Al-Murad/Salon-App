import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  const ReviewEntity({
    required this.id,
    required this.ticketId,
    required this.cutterId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
  final String id;
  final String ticketId;
  final String cutterId;
  final int rating;
  final String comment;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    ticketId,
    cutterId,
    rating,
    comment,
    createdAt,
  ];
}
