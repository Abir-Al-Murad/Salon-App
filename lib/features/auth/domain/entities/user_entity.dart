import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String userId;
  final String phone;
  final String salonId;
  final String name;
  final String role;
  final bool available;

  const UserEntity({
    required this.id,
    required this.userId,
    required this.phone,
    required this.salonId,
    required this.name,
    required this.role,
    required this.available,
  });

  @override
  List<Object> get props => [id, userId, phone, salonId, name, role, available];
}
