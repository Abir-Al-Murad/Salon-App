import 'package:smartsalon/features/auth/domain/entities/sign_in_entity.dart';
import 'package:smartsalon/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<SignInEntity> signIn(String userId, String password);

  Future<String> logout();

  Future<UserEntity> getUserProfile();

  Future<UserEntity> updateUserProfile({
    String? name,
    String? phone,
    required String password,
  });

  Future<String> startPasswordRecovery(String phone);

  Future<String> resetPasswordUsingSMSCode(
    String phone,
    String code,
    String password,
  );

  Future<String> changePassword(String oldPassword, String newPassword);
}
