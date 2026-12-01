import 'package:smartsalon/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUsingSmsCodeUseCase {
  final AuthRepository repository;

  const ResetPasswordUsingSmsCodeUseCase(this.repository);

  Future<String> call(String phone, String code, String password) {
    return repository.resetPasswordUsingSMSCode(phone, code, password);
  }
}
