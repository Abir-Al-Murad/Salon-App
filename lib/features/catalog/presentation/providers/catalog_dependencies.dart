import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/catalog_remote_datasource.dart';
import '../../data/repositories/catalog_repository_impl.dart';
import '../../domain/repositories/catalog_repository.dart';

final selectedCatalogSalonIdProvider = StateProvider<String?>((ref) => null);

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepositoryImpl(
    CatalogRemoteDatasource(ref.watch(apiClientProvider)),
  );
});

final salonsProvider = FutureProvider((ref) {
  return ref.watch(catalogRepositoryProvider).listSalons();
});

final salonServicesProvider = FutureProvider.family((ref, String salonId) {
  return ref.watch(catalogRepositoryProvider).listServices(salonId);
});

final salonCuttersProvider = FutureProvider.family((ref, String salonId) {
  return ref.watch(catalogRepositoryProvider).listCutters(salonId);
});
