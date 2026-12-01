import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/catalog_repository.dart';
import '../providers/catalog_dependencies.dart';
import '../states/catalog_state.dart';

class CatalogNotifier extends Notifier<CatalogState> {
  CatalogRepository get _repository => ref.read(catalogRepositoryProvider);

  @override
  CatalogState build() => const CatalogState();

  Future<void> createSalon(String name) => _action(
    () async => _repository.createSalon(name),
    'Salon created.',
    refreshSalons: true,
  );

  Future<void> updateSalon(String id, Map<String, dynamic> changes) => _action(
    () async => _repository.updateSalon(id, changes),
    'Salon updated.',
    refreshSalons: true,
  );

  Future<void> createService(String salonId, Map<String, dynamic> service) =>
      _action(
        () async => _repository.createService(salonId, service),
        'Service created.',
        refreshSalonId: salonId,
      );

  Future<void> updateService(
    String salonId,
    String serviceId,
    Map<String, dynamic> changes,
  ) => _action(
    () async => _repository.updateService(serviceId, changes),
    'Service updated.',
    refreshSalonId: salonId,
  );

  Future<void> archiveService(String salonId, String serviceId) => _action(
    () async => _repository.archiveService(serviceId),
    'Service archived.',
    refreshSalonId: salonId,
  );

  Future<void> _action(
    Future<Object?> Function() operation,
    String message, {
    bool refreshSalons = false,
    String? refreshSalonId,
  }) async {
    state = const CatalogState(isLoading: true);
    try {
      final value = await operation();
      state = CatalogState(success: message, value: value);
      if (refreshSalons) ref.invalidate(salonsProvider);
      if (refreshSalonId != null) {
        ref.invalidate(salonServicesProvider(refreshSalonId));
      }
    } catch (error) {
      state = CatalogState(error: error.toString());
    }
  }
}
