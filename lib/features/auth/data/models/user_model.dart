import 'package:smartsalon/features/auth/domain/entities/user_entity.dart';

class UserModel {
  final String id;
  final String userId;
  final String phone;
  final String salonId;
  final String name;
  final String role;
  final bool available;

  const UserModel({
    required this.id,
    required this.userId,
    required this.phone,
    required this.salonId,
    required this.name,
    required this.role,
    required this.available,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      phone: json['phone'] as String,
      salonId: json['salonId'] as String? ?? '',
      name: json['name'] as String,
      role: json['role'] as String,
      available: json['available'] as bool? ?? false,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      userId: userId,
      phone: phone,
      salonId: salonId,
      name: name,
      role: role,
      available: available,
    );
  }

  UserModel fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      userId: entity.userId,
      phone: entity.phone,
      salonId: entity.salonId,
      name: entity.name,
      role: entity.role,
      available: entity.available,
    );
  }
}
