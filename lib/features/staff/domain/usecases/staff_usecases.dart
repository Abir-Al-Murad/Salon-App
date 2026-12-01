import '../entities/staff_entity.dart';
import '../repositories/staff_repository.dart';

class ListStaffUseCase {
  const ListStaffUseCase(this._repository);
  final StaffRepository _repository;
  Future<List<StaffEntity>> call() => _repository.listStaff();
}

class CreateStaffUseCase {
  const CreateStaffUseCase(this._repository);
  final StaffRepository _repository;
  Future<StaffEntity> call(Map<String, dynamic> staff) =>
      _repository.createStaff(staff);
}

class UpdateStaffUseCase {
  const UpdateStaffUseCase(this._repository);
  final StaffRepository _repository;
  Future<StaffEntity> call(String id, Map<String, dynamic> changes) =>
      _repository.updateStaff(id, changes);
}

class DeactivateStaffUseCase {
  const DeactivateStaffUseCase(this._repository);
  final StaffRepository _repository;
  Future<void> call(String id) => _repository.deactivateStaff(id);
}
