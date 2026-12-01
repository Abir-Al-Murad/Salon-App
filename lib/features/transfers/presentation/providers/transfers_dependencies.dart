import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/transfers_remote_datasource.dart';
import '../../data/repositories/transfers_repository_impl.dart';
import '../../domain/repositories/transfers_repository.dart';

final transfersRepositoryProvider = Provider<TransfersRepository>((ref) {
  return TransfersRepositoryImpl(
    TransfersRemoteDatasource(ref.watch(apiClientProvider)),
  );
});
