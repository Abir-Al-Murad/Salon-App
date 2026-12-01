
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartsalon/core/failures/failure.dart';

import '../../domain/repositories/auth_repository.dart';
import '../providers/auth_dependencies.dart';
import '../states/auth_state.dart';

class AuthNotifier extends Notifier<AuthState> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  AuthState build() => const AuthState();

  // ==================== SIGN IN ====================

  Future<void> signIn(String userId, String password) async {
    state = state.copyWith(
      isSigningIn: true,
      signInError: null,
      signInSuccess: null,
    );

    try {
      final session = await _repository.signIn(userId, password);

      state = state.copyWith(
        isSigningIn: false,
        session: session,
        signInSuccess: 'Signed in successfully.',
      );
    } catch (error) {
      state = state.copyWith(
        isSigningIn: false,
        signInError: _message(error),
      );
    }
  }

  // ==================== SIGN UP ====================

  Future<void> signUp() async {
    // Add your repository signUp parameters and implementation here.
  }

  // ==================== LOGOUT ====================

  Future<void> logout() async {
    state = state.copyWith(
      isLoggingOut: true,
      logoutError: null,
      logoutSuccess: null,
    );

    try {
      final message = await _repository.logout();

      state = const AuthState(
        logoutSuccess: 'Signed out successfully.',
      );
    } catch (error) {
      state = state.copyWith(
        isLoggingOut: false,
        logoutError: _message(error),
      );
    }
  }

  // ==================== FETCH PROFILE ====================

  Future<void> loadProfile() async {
    state = state.copyWith(
      isFetchingProfile: true,
      fetchProfileError: null,
      fetchProfileSuccess: null,
    );

    try {
      final profile = await _repository.getUserProfile();

      state = state.copyWith(
        isFetchingProfile: false,
        profile: profile,
        fetchProfileSuccess: 'Profile fetched successfully.',
      );
    } catch (error) {
      state = state.copyWith(
        isFetchingProfile: false,
        fetchProfileError: _message(error),
      );
    }
  }

  // ==================== UPDATE PROFILE ====================

  Future<void> updateProfile({
    String? name,
    String? phone,
    required String password,
  }) async {
    state = state.copyWith(
      isUpdatingProfile: true,
      updateProfileError: null,
      updateProfileSuccess: null,
    );

    try {
      final profile = await _repository.updateUserProfile(
        name: name,
        phone: phone,
        password: password,
      );

      state = state.copyWith(
        isUpdatingProfile: false,
        profile: profile,
        updateProfileSuccess: 'Profile updated successfully.',
      );
    } catch (error) {
      state = state.copyWith(
        isUpdatingProfile: false,
        updateProfileError: _message(error),
      );
    }
  }

  // ==================== START PASSWORD RECOVERY ====================

  Future<void> startRecovery(String phone) async {
    state = state.copyWith(
      isRecoveringPassword: true,
      recoverPasswordError: null,
      recoverPasswordSuccess: null,
    );

    try {
      final message = await _repository.startPasswordRecovery(phone);

      state = state.copyWith(
        isRecoveringPassword: false,
        recoverPasswordSuccess: message.isEmpty
            ? 'If the account is eligible, a code will be sent.'
            : message,
      );
    } catch (error) {
      state = state.copyWith(
        isRecoveringPassword: false,
        recoverPasswordError: _message(error),
      );
    }
  }

  // ==================== RESET PASSWORD ====================

  Future<void> resetPassword(
      String phone,
      String code,
      String password,
      ) async {
    state = state.copyWith(
      isResettingPassword: true,
      resetPasswordError: null,
      resetPasswordSuccess: null,
    );

    try {
      final message = await _repository.resetPasswordUsingSMSCode(
        phone,
        code,
        password,
      );

      state = state.copyWith(
        isResettingPassword: false,
        resetPasswordSuccess: message.isEmpty
            ? 'Password reset successfully.'
            : message,
      );
    } catch (error) {
      state = state.copyWith(
        isResettingPassword: false,
        resetPasswordError: _message(error),
      );
    }
  }

  // ==================== CHANGE PASSWORD ====================

  Future<void> changePassword(
      String oldPassword,
      String newPassword,
      ) async {
    state = state.copyWith(
      isChangingPassword: true,
      changePasswordError: null,
      changePasswordSuccess: null,
    );

    try {
      final message = await _repository.changePassword(
        oldPassword,
        newPassword,
      );

      state = state.copyWith(
        isChangingPassword: false,
        changePasswordSuccess: message.isEmpty
            ? 'Password changed successfully.'
            : message,
      );
    } catch (error) {
      state = state.copyWith(
        isChangingPassword: false,
        changePasswordError: _message(error),
      );
    }
  }

  // ==================== ERROR HANDLING ====================

  String _message(Object error) {
    if (error is Failure) {
      return error.message;
    }

    return error
        .toString()
        .replaceFirst('Exception: ', '')
        .replaceFirst('ServerFailure: ', '');
  }
}
