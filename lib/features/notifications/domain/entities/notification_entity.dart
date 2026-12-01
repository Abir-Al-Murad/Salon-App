import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  const NotificationEntity({
    required this.id,
    required this.status,
    required this.attempts,
    required this.providerId,
    required this.lastError,
    required this.createdAt,
    required this.sentAt,
  });
  final String id;
  final String status;
  final int attempts;
  final String? providerId;
  final String? lastError;
  final DateTime? createdAt;
  final DateTime? sentAt;

  @override
  List<Object?> get props => [
    id,
    status,
    attempts,
    providerId,
    lastError,
    createdAt,
    sentAt,
  ];
}
