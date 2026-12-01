import 'package:equatable/equatable.dart';

class ServiceEntity extends Equatable {
  const ServiceEntity({
    required this.id,
    required this.salonId,
    required this.name,
    required this.price,
    required this.minutes,
    required this.active,
  });

  final String id;
  final String salonId;
  final String name;
  final String price;
  final int minutes;
  final bool active;

  @override
  List<Object?> get props => [id, salonId, name, price, minutes, active];
}
