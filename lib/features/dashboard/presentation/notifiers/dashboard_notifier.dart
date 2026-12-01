import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/dashboard_repository.dart';
import '../providers/dashboard_dependencies.dart';
import '../states/dashboard_state.dart';

class DashboardNotifier extends Notifier<DashboardState> {
  DashboardRepository get _repository => ref.read(dashboardRepositoryProvider);

  @override
  DashboardState build() => const DashboardState();

  Future<void> load({String? salonId}) async {
    state = const DashboardState(isLoading: true);
    try {
      final snapshot = await _repository.getSnapshot(salonId: salonId);
      state = DashboardState(value: snapshot);
    } catch (error) {
      state = DashboardState(error: error.toString());
    }
  }
}
