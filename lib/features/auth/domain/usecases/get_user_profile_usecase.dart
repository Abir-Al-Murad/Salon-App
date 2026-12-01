import 'package:smartsalon/features/auth/domain/entities/user_entity.dart';
import 'package:smartsalon/features/auth/domain/repositories/auth_repository.dart';

class GetUserProfileUseCase {
  final AuthRepository repository;

  const GetUserProfileUseCase(this.repository);

  Future<UserEntity> call() {
    return repository.getUserProfile();
  }
}
