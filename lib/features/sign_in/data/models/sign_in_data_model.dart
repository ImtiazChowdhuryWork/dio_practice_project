import 'package:dio_practice_project/features/sign_in/data/models/sign_in_user_model.dart';

class SignInDataModel {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;
  final SignInUserModel user;

  SignInDataModel({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    required this.user,
  });

  factory SignInDataModel.fromJson(Map<String, dynamic> json) {
    return SignInDataModel(
      accessToken: json['access_token'] as String? ?? '',
      refreshToken: json['refresh_token'] as String? ?? '',
      tokenType: json['token_type'] as String? ?? '',
      expiresIn: json['expires_in'] as int? ?? 0,
      user: SignInUserModel.fromJson(
        json['user'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
}
