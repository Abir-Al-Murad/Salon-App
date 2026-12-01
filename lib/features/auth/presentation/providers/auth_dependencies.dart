import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/auth/user_role.dart';
import '../../../../core/services/auth_storage.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(AuthRemoteDatasource(ref.watch(apiClientProvider)));
});

final profileProvider = FutureProvider((ref) {
  return ref.watch(authRepositoryProvider).getUserProfile();
});

final currentRoleProvider = FutureProvider<UserRole?>((ref) {
  return AuthStorage.instance.getUserRole();
});
