import '../entities/dashboard_snapshot_entity.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardSnapshotUseCase {
  const GetDashboardSnapshotUseCase(this._repository);
  final DashboardRepository _repository;
  Future<DashboardSnapshotEntity> call({String? salonId}) =>
      _repository.getSnapshot(salonId: salonId);
}
