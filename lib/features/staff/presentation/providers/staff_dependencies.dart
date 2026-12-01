import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/staff_remote_datasource.dart';
import '../../data/repositories/staff_repository_impl.dart';
import '../../domain/repositories/staff_repository.dart';

final staffRepositoryProvider = Provider<StaffRepository>((ref) {
  return StaffRepositoryImpl(
    StaffRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final staffListProvider = FutureProvider((ref) {
  return ref.watch(staffRepositoryProvider).listStaff();
});
