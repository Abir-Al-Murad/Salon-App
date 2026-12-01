import 'package:smartsalon/features/auth/domain/repositories/auth_repository.dart';

class StartPasswordRecoveryUseCase {
  final AuthRepository repository;

  const StartPasswordRecoveryUseCase(this.repository);

  Future<String> call(String phone) {
    return repository.startPasswordRecovery(phone);
  }
}
