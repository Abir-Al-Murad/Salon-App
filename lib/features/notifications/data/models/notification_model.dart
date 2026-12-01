import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.status,
    required super.attempts,
    required super.providerId,
    required super.lastError,
    required super.createdAt,
    required super.sentAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id: json['id'] as String,
        status: json['status'] as String,
        attempts: (json['attempts'] as num?)?.toInt() ?? 0,
        providerId: json['providerId'] as String?,
        lastError: json['lastError'] as String?,
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
        sentAt: DateTime.tryParse(json['sentAt']?.toString() ?? ''),
      );
}
