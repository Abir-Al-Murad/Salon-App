import 'package:smartsalon/app/app_routes_path.dart';
import 'package:smartsalon/core/network/api_client.dart';
import 'package:smartsalon/features/auth/data/models/sign_in_model.dart';
import 'package:smartsalon/features/auth/data/models/user_model.dart';
import 'package:smartsalon/core/services/auth_storage.dart';

class AuthRemoteDatasource {
  final ApiClient _apiClient;
  const AuthRemoteDatasource(this._apiClient);

  Future<SignInModel> signIn(String userId, String password) async {
    final response = await _apiClient.post(
      AppRoutesPath.loginPath,
      data: {'userId': userId, 'password': password},
    );
    if (response.isSuccess) {
      final data = Map<String, dynamic>.from(response.body['data'] as Map);
      await AuthStorage.instance.saveApiSession(data);
      return SignInModel.fromJson(data);
    } else {
      throw response.failure ?? Exception('Failed to sign in');
    }
  }

  Future<String> logout() async {
    final response = await _apiClient.post(AppRoutesPath.logoutPath);
    if (response.isSuccess) {
      await AuthStorage.instance.clearSession();
      return response.body?['message'] ?? 'Logged out successfully';
    } else {
      throw response.failure ?? Exception('Failed to logout');
    }
  }

  Future<UserModel> getUserProfile() async {
    final response = await _apiClient.get(AppRoutesPath.userProfilePath);
    if (response.isSuccess) {
      return UserModel.fromJson(response.body['data']);
    } else {
      throw response.failure ?? Exception('Failed to fetch user profile');
    }
  }

  Future<UserModel> updateUserProfile({
    String? name,
    String? phone,
    required String password,
  }) async {
    final response = await _apiClient.patch(
      AppRoutesPath.userProfilePath,
      data: {'name': ?name, 'phone': ?phone, 'password': password},
    );
    if (response.isSuccess) {
      return UserModel.fromJson(response.body['data']);
    } else {
      throw response.failure ?? Exception('Failed to update user profile');
    }
  }

  Future<String> startPasswordRecovery(String phone) async {
    final response = await _apiClient.post(
      AppRoutesPath.forgotPassword,
      data: {'phone': phone},
    );
    if (response.isSuccess) {
      return response.body['message'] ?? 'Password recovery initiated';
    } else {
      throw response.failure ?? Exception('Failed to start password recovery');
    }
  }

  Future<String> resetPasswordUsingSMSCode(
    String phone,
    String code,
    String password,
  ) async {
    final response = await _apiClient.post(
      AppRoutesPath.resetPassword,
      data: {'phone': phone, 'code': code, 'password': password},
    );
    if (response.isSuccess) {
      return response.body['message'] ?? 'Password reset successfully';
    } else {
      throw response.failure ?? Exception('Failed to reset password');
    }
  }

  Future<String> changePassword(String oldPassword, String newPassword) async {
    final response = await _apiClient.post(
      AppRoutesPath.changePassword,
      data: {'oldPassword': oldPassword, 'password': newPassword},
    );
    if (response.isSuccess) {
      return response.body?['message'] ?? 'Password changed successfully';
    } else {
      throw response.failure ?? Exception('Failed to change password');
    }
  }
}
