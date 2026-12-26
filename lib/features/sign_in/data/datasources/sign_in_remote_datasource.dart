import 'package:dio/dio.dart';
import 'package:dio_practice_project/core/constants/api_constants.dart';
import 'package:dio_practice_project/core/constants/app_constants.dart';
import 'package:dio_practice_project/core/di/injection_container.dart';
import 'package:dio_practice_project/core/errors/exceptions.dart';
import 'package:dio_practice_project/core/utils/logger_util.dart';
import 'package:dio_practice_project/features/sign_in/data/models/sign_in_response_model.dart';

class SignInRemoteDataSource {
  final Dio dio;

  SignInRemoteDataSource(this.dio);

  Future<SignInResponseModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      // Sends: POST http://localhost:8081/api/login
      final response = await dio.post(
        ApiConstants.signIn,
        data: {'email': email, 'password': password},
      );

      // Reads the reply into the models
      final model = SignInResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );

      // Saves the tokens and the user name on the phone
      await appData.write(kKeyAccessToken, model.data.accessToken);
      await appData.write(kKeyRefreshToken, model.data.refreshToken);
      await appData.write(kKeyUserName, model.data.user.name);
      await appData.write(kKeyIsLoggedIn, true);

      return model;
    } on DioException catch (e, stackTrace) {
      final serverReply = e.response?.data;

      LoggerUtils.error('Sign in request failed', e, stackTrace);

      if (serverReply is Map<String, dynamic>) {
        throw ServerException(
          message: serverReply['message'] as String? ?? 'Something went wrong',
          statusCode: e.response?.statusCode,
        );
      } else {
        throw ServerException(message: "Couldn't reach the server!");
      }
    }
  }
}
