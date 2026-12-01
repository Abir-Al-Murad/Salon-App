import '../entities/staff_entity.dart';

abstract interface class StaffRepository {
  Future<List<StaffEntity>> listStaff();
  Future<StaffEntity> createStaff(Map<String, dynamic> staff);
  Future<StaffEntity> updateStaff(String id, Map<String, dynamic> changes);
  Future<void> deactivateStaff(String id);
}
