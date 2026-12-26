import 'package:dio/dio.dart';
import 'package:dio_practice_project/core/di/injection_container.dart';
import 'package:dio_practice_project/features/sign_in/data/datasources/sign_in_remote_datasource.dart';
import 'package:dio_practice_project/features/sign_in/data/repositories/auth_repository_impl.dart';
import 'package:dio_practice_project/features/sign_in/domain/usecases/sign_in_usecase.dart';
import 'package:dio_practice_project/features/sign_in/presentation/controllers/sign_in_controller.dart';
import 'package:get/get.dart';

class SignInBinding extends Bindings {
  @override
  void dependencies() {
    // 1. The datasource gets the Dio tool (registered at app start)
    final remoteDataSource = SignInRemoteDataSource(locator<Dio>());

    // 2. The repository gets the datasource
    final repository = AuthRepositoryImpl(remoteDataSource);

    // 3. The usecase gets the repository
    final signInUseCase = SignInUseCase(repository: repository);

    // 4. The controller gets the usecase
    Get.lazyPut(() => SignInController(signInUseCase));
  }
}
