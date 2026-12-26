import 'package:dio_practice_project/features/sign_in/data/datasources/sign_in_remote_datasource.dart';
import 'package:dio_practice_project/features/sign_in/domain/entities/user_entity.dart';
import 'package:dio_practice_project/features/sign_in/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SignInRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    // 1. Ask the datasource for the data (a model comes back)
    final response = await remoteDataSource.signIn(
      email: email,
      password: password,
    );

    // 2. Turn the model into the clean entity the app uses
    return UserEntity(
      name: response.data.user.name,
      email: response.data.user.email,
    );
  }
}
