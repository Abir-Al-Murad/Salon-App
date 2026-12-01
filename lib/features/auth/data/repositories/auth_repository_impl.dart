import 'package:smartsalon/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smartsalon/features/auth/domain/entities/sign_in_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;

  const AuthRepositoryImpl(this._remoteDatasource);

  @override
  Future<SignInEntity> signIn(String userId, String password) async {
    return await _remoteDatasource
        .signIn(userId, password)
        .then((e) => e.toEntity());
  }

  @override
  Future<String> logout() async {
    return await _remoteDatasource.logout();
  }

  @override
  Future<UserEntity> getUserProfile() async {
    return await _remoteDatasource.getUserProfile().then((e) => e.toEntity());
  }

  @override
  Future<UserEntity> updateUserProfile({
    String? name,
    String? phone,
    required String password,
  }) async {
    return await _remoteDatasource
        .updateUserProfile(name: name, phone: phone, password: password)
        .then((e) => e.toEntity());
  }

  @override
  Future<String> startPasswordRecovery(String phone) async {
    return await _remoteDatasource.startPasswordRecovery(phone);
  }

  @override
  Future<String> resetPasswordUsingSMSCode(
    String phone,
    String code,
    String password,
  ) async {
    return await _remoteDatasource.resetPasswordUsingSMSCode(
      phone,
      code,
      password,
    );
  }

  @override
  Future<String> changePassword(String oldPassword, String newPassword) async {
    return await _remoteDatasource.changePassword(oldPassword, newPassword);
  }
}
