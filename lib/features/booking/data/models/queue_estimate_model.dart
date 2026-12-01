import '../../domain/entities/queue_estimate_entity.dart';

class QueueEstimateModel extends QueueEstimateEntity {
  const QueueEstimateModel({
    required super.date,
    required super.currentSerial,
    required super.waitingCount,
    required super.estimates,
    required super.estimatedWait,
    required super.projected,
  });

  factory QueueEstimateModel.fromJson(Map<String, dynamic> json) =>
      QueueEstimateModel(
        date: json['date']?.toString() ?? '',
        currentSerial: (json['currentSerial'] as num?)?.toInt(),
        waitingCount: (json['waiting'] as num?)?.toInt() ?? 0,
        estimates: (json['estimates'] as List? ?? const [])
            .map((ticket) => Map<String, dynamic>.from(ticket as Map))
            .toList(),
        estimatedWait: (json['estimatedWait'] as num?)?.toInt(),
        projected: json['projected'] as bool? ?? false,
      );
}
