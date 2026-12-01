import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/staff_repository.dart';
import '../providers/staff_dependencies.dart';
import '../states/staff_state.dart';

class StaffNotifier extends Notifier<StaffState> {
  StaffRepository get _repository => ref.read(staffRepositoryProvider);

  @override
  StaffState build() => const StaffState();

  Future<void> create(Map<String, dynamic> input) =>
      _action(() => _repository.createStaff(input), 'Staff member created.');

  Future<void> update(String id, Map<String, dynamic> changes) => _action(
    () => _repository.updateStaff(id, changes),
    'Staff member updated.',
  );

  Future<void> deactivate(String id) => _action(
    () => _repository.deactivateStaff(id),
    'Staff member deactivated.',
  );

  Future<void> _action(
    Future<Object?> Function() operation,
    String message,
  ) async {
    state = const StaffState(isLoading: true);
    try {
      final value = await operation();
      state = StaffState(success: message, value: value);
      ref.invalidate(staffListProvider);
    } catch (error) {
      state = StaffState(error: error.toString());
    }
  }
}
