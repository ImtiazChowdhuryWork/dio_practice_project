import 'package:dio_practice_project/features/sign_in/domain/entities/user_entity.dart';
import 'package:dio_practice_project/features/sign_in/domain/repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase({required this.repository});

  Future<UserEntity> call({
    required String email,
    required String password,
  }) {
    return repository.signIn(email: email, password: password);
  }
}
