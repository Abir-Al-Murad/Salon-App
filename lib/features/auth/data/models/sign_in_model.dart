import 'package:smartsalon/features/auth/domain/entities/sign_in_entity.dart';

class SignInModel {
  final String token;
  final String role;

  const SignInModel({required this.token, required this.role});

  factory SignInModel.fromJson(Map<String, dynamic> json) {
    return SignInModel(
      token: json['token'] as String,
      role: json['role'] as String,
    );
  }

  SignInEntity toEntity() {
    return SignInEntity(token: token, role: role);
  }
}
