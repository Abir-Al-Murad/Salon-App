import 'package:equatable/equatable.dart';

class DashboardCountEntity extends Equatable {
  const DashboardCountEntity({required this.status, required this.count});
  final String status;
  final int count;

  @override
  List<Object?> get props => [status, count];
}

class DashboardQueueTicketEntity extends Equatable {
  const DashboardQueueTicketEntity({
    required this.id,
    required this.cutterId,
    required this.serial,
    required this.status,
    required this.personName,
    required this.minutes,
  });
  final String id;
  final String cutterId;
  final int serial;
  final String status;
  final String personName;
  final int minutes;

  @override
  List<Object?> get props => [
    id,
    cutterId,
    serial,
    status,
    personName,
    minutes,
  ];
}

class DashboardSnapshotEntity extends Equatable {
  const DashboardSnapshotEntity({
    required this.date,
    required this.updatedAt,
    required this.counts,
    required this.queue,
  });
  final String date;
  final DateTime? updatedAt;
  final List<DashboardCountEntity> counts;
  final List<DashboardQueueTicketEntity> queue;

  @override
  List<Object?> get props => [date, updatedAt, counts, queue];
}
