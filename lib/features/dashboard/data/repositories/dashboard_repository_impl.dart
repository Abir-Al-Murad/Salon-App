import '../../domain/entities/dashboard_snapshot_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';
import '../models/dashboard_snapshot_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this._remote);
  final DashboardRemoteDatasource _remote;

  @override
  Future<DashboardSnapshotEntity> getSnapshot({String? salonId}) async =>
      DashboardSnapshotModel.fromJson(
        await _remote.getSnapshot(salonId: salonId),
      );
}
