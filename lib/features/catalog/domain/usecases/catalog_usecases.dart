import '../entities/cutter_entity.dart';
import '../entities/salon_entity.dart';
import '../entities/service_entity.dart';
import '../repositories/catalog_repository.dart';

class ListSalonsUseCase {
  const ListSalonsUseCase(this._repository);
  final CatalogRepository _repository;
  Future<List<SalonEntity>> call() => _repository.listSalons();
}

class CreateSalonUseCase {
  const CreateSalonUseCase(this._repository);
  final CatalogRepository _repository;
  Future<SalonEntity> call(String name) => _repository.createSalon(name);
}

class UpdateSalonUseCase {
  const UpdateSalonUseCase(this._repository);
  final CatalogRepository _repository;
  Future<SalonEntity> call(String id, Map<String, dynamic> changes) =>
      _repository.updateSalon(id, changes);
}

class ListSalonCuttersUseCase {
  const ListSalonCuttersUseCase(this._repository);
  final CatalogRepository _repository;
  Future<List<CutterEntity>> call(String salonId) =>
      _repository.listCutters(salonId);
}

class ListSalonServicesUseCase {
  const ListSalonServicesUseCase(this._repository);
  final CatalogRepository _repository;
  Future<List<ServiceEntity>> call(String salonId) =>
      _repository.listServices(salonId);
}

class CreateServiceUseCase {
  const CreateServiceUseCase(this._repository);
  final CatalogRepository _repository;
  Future<ServiceEntity> call(String salonId, Map<String, dynamic> service) =>
      _repository.createService(salonId, service);
}

class UpdateServiceUseCase {
  const UpdateServiceUseCase(this._repository);
  final CatalogRepository _repository;
  Future<ServiceEntity> call(String serviceId, Map<String, dynamic> changes) =>
      _repository.updateService(serviceId, changes);
}

class ArchiveServiceUseCase {
  const ArchiveServiceUseCase(this._repository);
  final CatalogRepository _repository;
  Future<void> call(String serviceId) => _repository.archiveService(serviceId);
}
