import 'package:smartsalon/features/auth/domain/entities/user_entity.dart';
import 'package:smartsalon/features/auth/domain/repositories/auth_repository.dart';

class UpdateUserProfileUseCase {
  final AuthRepository repository;

  const UpdateUserProfileUseCase(this.repository);

  Future<UserEntity> call({
    String? name,
    String? phone,
    required String password,
  }) {
    return repository.updateUserProfile(
      name: name,
      phone: phone,
      password: password,
    );
  }
}
