import '../../domain/entities/dashboard_snapshot_entity.dart';

class DashboardSnapshotModel extends DashboardSnapshotEntity {
  const DashboardSnapshotModel({
    required super.date,
    required super.updatedAt,
    required super.counts,
    required super.queue,
  });

  factory DashboardSnapshotModel.fromJson(Map<String, dynamic> json) =>
      DashboardSnapshotModel(
        date: json['date']?.toString() ?? '',
        updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? ''),
        counts: (json['counts'] as List? ?? const []).map((item) {
          final count = Map<String, dynamic>.from(item as Map);
          return DashboardCountEntity(
            status: count['status']?.toString() ?? 'UNKNOWN',
            count: (count['_count'] as num?)?.toInt() ?? 0,
          );
        }).toList(),
        queue: (json['queue'] as List? ?? const []).map((item) {
          final ticket = Map<String, dynamic>.from(item as Map);
          return DashboardQueueTicketEntity(
            id: ticket['id'] as String,
            cutterId: ticket['cutterId'] as String,
            serial: (ticket['serial'] as num).toInt(),
            status: ticket['status'] as String,
            personName: ticket['personName'] as String,
            minutes: (ticket['minutes'] as num).toInt(),
          );
        }).toList(),
      );
}
