import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/dashboard_remote_datasource.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/repositories/dashboard_repository.dart';

final selectedDashboardSalonIdProvider = StateProvider<String?>((ref) => null);

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(
    DashboardRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final dashboardSnapshotProvider = FutureProvider.family((ref, String? salonId) {
  return ref.watch(dashboardRepositoryProvider).getSnapshot(salonId: salonId);
});
