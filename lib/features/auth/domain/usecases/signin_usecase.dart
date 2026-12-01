import 'package:smartsalon/features/auth/domain/entities/sign_in_entity.dart';
import 'package:smartsalon/features/auth/domain/repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository repository;

  const SignInUseCase(this.repository);

  Future<SignInEntity> call(String userId, String password) {
    return repository.signIn(userId, password);
  }
}
