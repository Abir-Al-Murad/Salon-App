import '../../domain/entities/sign_in_entity.dart';
import '../../domain/entities/user_entity.dart';

class AuthState {
  const AuthState({
    this.session,
    this.profile,

    // Loading states
    this.isSigningIn = false,
    this.isSigningUp = false,
    this.isLoggingOut = false,
    this.isFetchingProfile = false,
    this.isUpdatingProfile = false,
    this.isChangingPassword = false,
    this.isRecoveringPassword = false,
    this.isResettingPassword = false,

    // Error messages
    this.signInError,
    this.signUpError,
    this.logoutError,
    this.fetchProfileError,
    this.updateProfileError,
    this.changePasswordError,
    this.recoverPasswordError,
    this.resetPasswordError,

    // Success messages
    this.signInSuccess,
    this.signUpSuccess,
    this.logoutSuccess,
    this.fetchProfileSuccess,
    this.updateProfileSuccess,
    this.changePasswordSuccess,
    this.recoverPasswordSuccess,
    this.resetPasswordSuccess,
  });

  // Entities
  final SignInEntity? session;
  final UserEntity? profile;

  // Loading states
  final bool isSigningIn;
  final bool isSigningUp;
  final bool isLoggingOut;
  final bool isFetchingProfile;
  final bool isUpdatingProfile;
  final bool isChangingPassword;
  final bool isRecoveringPassword;
  final bool isResettingPassword;

  // Error messages
  final String? signInError;
  final String? signUpError;
  final String? logoutError;
  final String? fetchProfileError;
  final String? updateProfileError;
  final String? changePasswordError;
  final String? recoverPasswordError;
  final String? resetPasswordError;

  // Success messages
  final String? signInSuccess;
  final String? signUpSuccess;
  final String? logoutSuccess;
  final String? fetchProfileSuccess;
  final String? updateProfileSuccess;
  final String? changePasswordSuccess;
  final String? recoverPasswordSuccess;
  final String? resetPasswordSuccess;




  AuthState copyWith({
    SignInEntity? session,
    UserEntity? profile,

    // Loading states
    bool? isSigningIn,
    bool? isSigningUp,
    bool? isLoggingOut,
    bool? isFetchingProfile,
    bool? isUpdatingProfile,
    bool? isChangingPassword,
    bool? isRecoveringPassword,
    bool? isResettingPassword,

    // Error messages
    String? signInError,
    String? signUpError,
    String? logoutError,
    String? fetchProfileError,
    String? updateProfileError,
    String? changePasswordError,
    String? recoverPasswordError,
    String? resetPasswordError,

    // Success messages
    String? signInSuccess,
    String? signUpSuccess,
    String? logoutSuccess,
    String? fetchProfileSuccess,
    String? updateProfileSuccess,
    String? changePasswordSuccess,
    String? recoverPasswordSuccess,
    String? resetPasswordSuccess,
  }) {
    return AuthState(
      session: session ?? this.session,
      profile: profile ?? this.profile,

      // Loading states
      isSigningIn: isSigningIn ?? this.isSigningIn,
      isSigningUp: isSigningUp ?? this.isSigningUp,
      isLoggingOut: isLoggingOut ?? this.isLoggingOut,
      isFetchingProfile: isFetchingProfile ?? this.isFetchingProfile,
      isUpdatingProfile: isUpdatingProfile ?? this.isUpdatingProfile,
      isChangingPassword: isChangingPassword ?? this.isChangingPassword,
      isRecoveringPassword: isRecoveringPassword ?? this.isRecoveringPassword,
      isResettingPassword: isResettingPassword ?? this.isResettingPassword,

      // Error messages
      signInError: signInError ?? this.signInError,
      signUpError: signUpError ?? this.signUpError,
      logoutError: logoutError ?? this.logoutError,
      fetchProfileError: fetchProfileError ?? this.fetchProfileError,
      updateProfileError: updateProfileError ?? this.updateProfileError,
      changePasswordError: changePasswordError ?? this.changePasswordError,
      recoverPasswordError: recoverPasswordError ?? this.recoverPasswordError,
      resetPasswordError: resetPasswordError ?? this.resetPasswordError,

      // Success messages
      signInSuccess: signInSuccess ?? this.signInSuccess,
      signUpSuccess: signUpSuccess ?? this.signUpSuccess,
      logoutSuccess: logoutSuccess ?? this.logoutSuccess,
      fetchProfileSuccess: fetchProfileSuccess ?? this.fetchProfileSuccess,
      updateProfileSuccess: updateProfileSuccess ?? this.updateProfileSuccess,
      changePasswordSuccess: changePasswordSuccess ?? this.changePasswordSuccess,
      recoverPasswordSuccess: recoverPasswordSuccess ?? this.recoverPasswordSuccess,
      resetPasswordSuccess: resetPasswordSuccess ?? this.resetPasswordSuccess,
    );
  }
}
