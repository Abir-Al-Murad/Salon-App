import 'package:smartsalon/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;

  const LogoutUseCase(this.repository);

  Future<String> call() {
    return repository.logout();
  }
}
