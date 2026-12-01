import '../../domain/entities/staff_entity.dart';

class StaffModel extends StaffEntity {
  const StaffModel({
    required super.id,
    required super.userId,
    required super.name,
    required super.phone,
    required super.role,
    super.salonId,
    required super.active,
    required super.available,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) => StaffModel(
    id: json['id'] as String,
    userId: json['userId'] as String,
    name: json['name'] as String,
    phone: json['phone'] as String,
    role: json['role'] as String,
    salonId: json['salonId'] as String?,
    active: json['active'] as bool? ?? true,
    available: json['available'] as bool? ?? false,
  );
}
