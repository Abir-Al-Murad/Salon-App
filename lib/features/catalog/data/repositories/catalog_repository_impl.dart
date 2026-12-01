import '../../domain/entities/cutter_entity.dart';
import '../../domain/entities/salon_entity.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_remote_datasource.dart';
import '../models/cutter_model.dart';
import '../models/salon_model.dart';
import '../models/service_model.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this._remote);
  final CatalogRemoteDatasource _remote;

  @override
  Future<List<SalonEntity>> listSalons() async =>
      (await _remote.listSalons()).map(SalonModel.fromJson).toList();

  @override
  Future<SalonEntity> createSalon(String name) async =>
      SalonModel.fromJson(await _remote.createSalon(name));

  @override
  Future<SalonEntity> updateSalon(
    String id,
    Map<String, dynamic> changes,
  ) async => SalonModel.fromJson(await _remote.updateSalon(id, changes));

  @override
  Future<List<CutterEntity>> listCutters(String salonId) async =>
      (await _remote.listCutters(salonId)).map(CutterModel.fromJson).toList();

  @override
  Future<List<ServiceEntity>> listServices(String salonId) async =>
      (await _remote.listServices(salonId)).map(ServiceModel.fromJson).toList();

  @override
  Future<ServiceEntity> createService(
    String salonId,
    Map<String, dynamic> service,
  ) async =>
      ServiceModel.fromJson(await _remote.createService(salonId, service));

  @override
  Future<ServiceEntity> updateService(
    String serviceId,
    Map<String, dynamic> changes,
  ) async =>
      ServiceModel.fromJson(await _remote.updateService(serviceId, changes));

  @override
  Future<void> archiveService(String serviceId) =>
      _remote.archiveService(serviceId);
}
