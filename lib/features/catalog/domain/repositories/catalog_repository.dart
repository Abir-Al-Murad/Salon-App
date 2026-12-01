import '../entities/cutter_entity.dart';
import '../entities/salon_entity.dart';
import '../entities/service_entity.dart';

abstract interface class CatalogRepository {
  Future<List<SalonEntity>> listSalons();
  Future<SalonEntity> createSalon(String name);
  Future<SalonEntity> updateSalon(String id, Map<String, dynamic> changes);
  Future<List<CutterEntity>> listCutters(String salonId);
  Future<List<ServiceEntity>> listServices(String salonId);
  Future<ServiceEntity> createService(
    String salonId,
    Map<String, dynamic> service,
  );
  Future<ServiceEntity> updateService(
    String serviceId,
    Map<String, dynamic> changes,
  );
  Future<void> archiveService(String serviceId);
}
