import 'package:equatable/equatable.dart';

class QueueEstimateEntity extends Equatable {
  const QueueEstimateEntity({
    required this.date,
    required this.currentSerial,
    required this.waitingCount,
    required this.estimates,
    required this.estimatedWait,
    required this.projected,
  });

  final String date;
  final int? currentSerial;
  final int waitingCount;
  final List<Map<String, dynamic>> estimates;
  final int? estimatedWait;
  final bool projected;

  @override
  List<Object?> get props => [
    date,
    currentSerial,
    waitingCount,
    estimates,
    estimatedWait,
    projected,
  ];
}
