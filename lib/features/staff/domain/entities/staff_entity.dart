import 'package:equatable/equatable.dart';

class StaffEntity extends Equatable {
  const StaffEntity({
    required this.id,
    required this.userId,
    required this.name,
    required this.phone,
    required this.role,
    required this.salonId,
    required this.active,
    required this.available,
  });

  final String id;
  final String userId;
  final String name;
  final String phone;
  final String role;
  final String? salonId;
  final bool active;
  final bool available;

  @override
  List<Object?> get props => [
    id,
    userId,
    name,
    phone,
    role,
    salonId,
    active,
    available,
  ];
}
