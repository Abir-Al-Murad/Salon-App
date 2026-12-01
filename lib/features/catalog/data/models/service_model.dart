import '../../domain/entities/service_entity.dart';

class ServiceModel extends ServiceEntity {
  const ServiceModel({
    required super.id,
    required super.salonId,
    required super.name,
    required super.price,
    required super.minutes,
    required super.active,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
    id: json['id'] as String,
    salonId: json['salonId'] as String? ?? '',
    name: json['name'] as String,
    price: json['price'].toString(),
    minutes: (json['minutes'] as num).toInt(),
    active: json['active'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'salonId': salonId,
    'name': name,
    'price': price,
    'minutes': minutes,
    'active': active,
  };
}
