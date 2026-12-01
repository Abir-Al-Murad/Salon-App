import '../../domain/entities/staff_entity.dart';
import '../../domain/repositories/staff_repository.dart';
import '../datasources/staff_remote_datasource.dart';
import '../models/staff_model.dart';

class StaffRepositoryImpl implements StaffRepository {
  const StaffRepositoryImpl(this._remote);
  final StaffRemoteDatasource _remote;

  @override
  Future<List<StaffEntity>> listStaff() async =>
      (await _remote.listStaff()).map(StaffModel.fromJson).toList();

  @override
  Future<StaffEntity> createStaff(Map<String, dynamic> staff) async =>
      StaffModel.fromJson(await _remote.createStaff(staff));

  @override
  Future<StaffEntity> updateStaff(
    String id,
    Map<String, dynamic> changes,
  ) async => StaffModel.fromJson(await _remote.updateStaff(id, changes));

  @override
  Future<void> deactivateStaff(String id) => _remote.deactivateStaff(id);
}
