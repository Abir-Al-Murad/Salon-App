import '../entities/dashboard_snapshot_entity.dart';

abstract interface class DashboardRepository {
  Future<DashboardSnapshotEntity> getSnapshot({String? salonId});
}
